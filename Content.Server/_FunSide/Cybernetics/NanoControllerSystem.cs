using System.Linq;
using System.Numerics;
using Content.Shared._FunSide.Cybernetics;
using Content.Shared.Damage;
using Content.Shared.Destructible;
using Content.Shared.Examine;
using Content.Shared.Mobs;
using Content.Shared.Mobs.Components;
using Robust.Server.GameObjects;
using Robust.Shared.Map;

namespace Content.Server._FunSide.Cybernetics;

/// <summary>
/// Regenerates the nano-controller's reserve and handles fabricated colony items.
/// </summary>
public sealed class NanoControllerSystem : EntitySystem
{
    private const float ReturnRadius = 6f;
    private const float ReturnLifetime = 8f;
    private const float ReturnSpeed = 5f;
    private const float RecoveryRatio = 0.65f;
    private const float ArrivalDistance = 0.25f;

    [Dependency] private readonly TransformSystem _transform = default!;

    public override void Initialize()
    {
        base.Initialize();
        SubscribeLocalEvent<NanoControllerComponent, ExaminedEvent>(OnExamined);
        SubscribeLocalEvent<NanoControllerComponent, DamageModifyEvent>(OnDamageModify);
        SubscribeLocalEvent<NanoFabricatedComponent, ExaminedEvent>(OnFabricatedExamined);
        SubscribeLocalEvent<NanoFabricatedComponent, BreakageEventArgs>(OnFabricatedBreakage);
        SubscribeLocalEvent<NanoFabricatedComponent, DestructionEventArgs>(OnFabricatedDestruction);
    }

    private void OnExamined(EntityUid uid, NanoControllerComponent component, ExaminedEvent args)
    {
        args.PushMarkup(Loc.GetString(
            "nanocontroller-examine-reserve",
            ("current", MathF.Round(component.Nanomatter)),
            ("max", MathF.Round(component.MaxNanomatter))));
    }

    private void OnDamageModify(EntityUid uid, NanoControllerComponent component, DamageModifyEvent args)
    {
        if (component.Nanomatter < 1f)
            return;

        var changed = false;
        foreach (var type in args.Damage.DamageDict.Keys.ToArray())
        {
            var value = args.Damage.DamageDict[type];
            if (value <= 0)
                continue;

            args.Damage.DamageDict[type] = value * 0.9f;
            changed = true;
        }

        if (changed)
            component.Nanomatter = Math.Max(0f, component.Nanomatter - 1f);
    }

    private void OnFabricatedExamined(EntityUid uid, NanoFabricatedComponent component, ExaminedEvent args)
    {
        args.PushMarkup(Loc.GetString(
            component.Returning
                ? "nanocontroller-fabricated-returning"
                : "nanocontroller-fabricated-examine"));
    }

    private void OnFabricatedBreakage(EntityUid uid, NanoFabricatedComponent component, BreakageEventArgs args)
    {
        ReleaseSwarm(uid, component);
    }

    private void OnFabricatedDestruction(EntityUid uid, NanoFabricatedComponent component, DestructionEventArgs args)
    {
        ReleaseSwarm(uid, component);
    }

    private void ReleaseSwarm(EntityUid item, NanoFabricatedComponent colony)
    {
        if (colony.Returning || colony.Recovered || Deleted(item))
            return;

        colony.Returning = true;
        var swarm = EntityManager.SpawnEntity("EffectNanoSwarm", _transform.GetMoverCoordinates(item));
        var swarmComponent = EnsureComp<NanoSwarmComponent>(swarm);
        swarmComponent.Owner = colony.Owner;
        swarmComponent.NanomatterValue = colony.NanomatterValue;
        swarmComponent.Lifetime = ReturnLifetime;

        // The original object has broken apart; only its animated nanobot cloud remains.
        QueueDel(item);
    }

    public override void Update(float frameTime)
    {
        base.Update(frameTime);

        var controllers = EntityQueryEnumerator<NanoControllerComponent>();
        while (controllers.MoveNext(out var uid, out var component))
        {
            component.Nanomatter = Math.Min(
                component.MaxNanomatter,
                component.Nanomatter + component.RegenerationPerSecond * frameTime);
        }

        // Нанопредметы привязаны к владельцу: оставленные далеко предметы распадаются на рой.
        var fabricatedItems = EntityQueryEnumerator<NanoFabricatedComponent>();
        while (fabricatedItems.MoveNext(out var item, out var fabricated))
        {
            if (fabricated.Returning || fabricated.Recovered)
                continue;

            if (!EntityManager.EntityExists(fabricated.Owner))
            {
                ReleaseSwarm(item, fabricated);
                continue;
            }

            var itemPosition = _transform.GetMapCoordinates(item);
            var ownerPosition = _transform.GetMapCoordinates(fabricated.Owner);
            if (itemPosition.MapId != ownerPosition.MapId ||
                Vector2.DistanceSquared(itemPosition.Position, ownerPosition.Position) > ReturnRadius * ReturnRadius)
            {
                ReleaseSwarm(item, fabricated);
            }
        }

        var swarms = EntityQueryEnumerator<NanoSwarmComponent>();
        while (swarms.MoveNext(out var swarm, out var colony))
        {
            if (!EntityManager.EntityExists(colony.Owner) ||
                !TryComp<NanoControllerComponent>(colony.Owner, out var controller) ||
                controller == null ||
                (TryComp<MobStateComponent>(colony.Owner, out var mobState) &&
                 mobState.CurrentState == MobState.Dead))
            {
                QueueDel(swarm);
                continue;
            }

            if (!colony.Returning)
            {
                colony.Lifetime -= frameTime;
                if (!TryStartReturn(swarm, colony))
                {
                    if (colony.Lifetime <= 0f)
                        QueueDel(swarm);

                    continue;
                }
            }

            // Once the owner is close enough, parent the swarm to them and home in smoothly.
            var offset = Transform(swarm).Coordinates.Position;
            var distance = offset.Length();
            var step = ReturnSpeed * frameTime;

            if (distance <= Math.Max(step, ArrivalDistance))
            {
                var recovered = Math.Min(
                    colony.NanomatterValue * RecoveryRatio,
                    Math.Max(0f, controller.MaxNanomatter - controller.Nanomatter));

                controller.Nanomatter += recovered;
                QueueDel(swarm);
                continue;
            }

            var nextOffset = offset * ((distance - step) / distance);
            _transform.SetCoordinates(swarm, new EntityCoordinates(colony.Owner, nextOffset));
        }
    }

    private bool TryStartReturn(EntityUid swarm, NanoSwarmComponent colony)
    {
        var swarmPosition = _transform.GetMapCoordinates(swarm);
        var ownerPosition = _transform.GetMapCoordinates(colony.Owner);

        if (swarmPosition.MapId != ownerPosition.MapId ||
            Vector2.DistanceSquared(swarmPosition.Position, ownerPosition.Position) > ReturnRadius * ReturnRadius)
            return false;

        // Convert the swarm's world position to coordinates local to the owner.
        var localPosition = Vector2.Transform(
            swarmPosition.Position,
            _transform.GetInvWorldMatrix(colony.Owner));

        _transform.SetCoordinates(swarm, new EntityCoordinates(colony.Owner, localPosition));
        colony.Returning = true;
        return true;
    }

    /// <summary>
    /// Returns the fabrication cost, or zero for unsupported prototypes.
    /// </summary>
    public float GetFabricationCost(string fabrication)
    {
        return fabrication switch
        {
            "Stool" => 25f,
            "FunSideNanoHammer" => 45f,
            "FunSideNanoScrewdriver" => 12f,
            "FunSideNanoCrowbar" => 15f,
            _ => 0f,
        };
    }

    /// <summary>
    /// Charges nanomatter for a fabrication. Returns false when the controller cannot afford it.
    /// Entities without a nano-controller are unaffected (e.g. existing borg fabricators).
    /// </summary>
    public bool TryConsume(EntityUid uid, string fabrication)
    {
        if (!TryComp<NanoControllerComponent>(uid, out var component))
            return true;

        var cost = GetFabricationCost(fabrication);
        if (cost <= 0f || component.Nanomatter < cost)
            return false;

        component.Nanomatter -= cost;
        return true;
    }
}
