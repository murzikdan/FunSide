using System.Linq;
using Content.Shared._FunSide.Cybernetics;
using Content.Shared.Damage;
using Content.Shared.Destructible;
using Content.Shared.Examine;

namespace Content.Server._FunSide.Cybernetics;

/// <summary>
/// Regenerates the nano-controller's reserve and handles fabricated colony items.
/// </summary>
public sealed class NanoControllerSystem : EntitySystem
{
    private const float ReturnRadius = 6f;
    private const float ReturnLifetime = 8f;
    private const float RecoveryRatio = 0.65f;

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
        // A broken object becomes a returning nanobot colony instead of ordinary scrap.
        component.Returning = true;
        component.ReturnTimer = 0f;
        TryRecover(uid, component);
    }

    private void OnFabricatedDestruction(EntityUid uid, NanoFabricatedComponent component, DestructionEventArgs args)
    {
        // Destruction is the last chance to recover the colony before the entity is deleted.
        TryRecover(uid, component);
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

        var returning = EntityQueryEnumerator<NanoFabricatedComponent>();
        while (returning.MoveNext(out var item, out var colony))
        {
            if (!colony.Returning || colony.Recovered)
                continue;

            colony.ReturnTimer += frameTime;
            if (TryRecover(item, colony))
                continue;

            // Without a nearby owner the loose colony loses cohesion and dissipates.
            if (colony.ReturnTimer >= ReturnLifetime || !EntityExists(colony.Owner))
                QueueDel(item);
        }
    }

    private bool TryRecover(EntityUid item, NanoFabricatedComponent colony)
    {
        if (colony.Recovered || !EntityExists(colony.Owner) ||
            !TryComp<NanoControllerComponent>(colony.Owner, out var controller))
            return false;

        var itemCoordinates = Transform(item).Coordinates;
        var ownerCoordinates = Transform(colony.Owner).Coordinates;
        if (!itemCoordinates.TryDistance(EntityManager, ownerCoordinates, out var distance) ||
            distance > ReturnRadius)
            return false;

        var recovered = Math.Min(
            colony.NanomatterValue * RecoveryRatio,
            Math.Max(0f, controller.MaxNanomatter - controller.Nanomatter));

        controller.Nanomatter += recovered;
        colony.Recovered = true;
        QueueDel(item);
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
            "Screwdriver" => 12f,
            "Crowbar" => 15f,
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
