using System.Linq;
using Content.Shared._FunSide.Cybernetics;
using Content.Shared.Damage;
using Content.Shared.Examine;

namespace Content.Server._FunSide.Cybernetics;

/// <summary>
/// Regenerates the nano-controller's reserve and charges material costs for fabrication.
/// </summary>
public sealed class NanoControllerSystem : EntitySystem
{
    public override void Initialize()
    {
        base.Initialize();
        SubscribeLocalEvent<NanoControllerComponent, ExaminedEvent>(OnExamined);
        SubscribeLocalEvent<NanoControllerComponent, DamageModifyEvent>(OnDamageModify);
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
        // The colony spends a small amount of nanomatter to reinforce the body at the moment of impact.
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

    public override void Update(float frameTime)
    {
        base.Update(frameTime);

        var query = EntityQueryEnumerator<NanoControllerComponent>();
        while (query.MoveNext(out var uid, out var component))
        {
            component.Nanomatter = Math.Min(
                component.MaxNanomatter,
                component.Nanomatter + component.RegenerationPerSecond * frameTime);
        }
    }

    /// <summary>
    /// Charges nanomatter for a fabrication. Returns false when the controller cannot afford it.
    /// Entities without a nano-controller are unaffected (e.g. existing borg fabricators).
    /// </summary>
    public bool TryConsume(EntityUid uid, string fabrication)
    {
        if (!TryComp<NanoControllerComponent>(uid, out var component))
            return true;

        var cost = fabrication switch
        {
            "Stool" => 25f,
            "FunSideNanoHammer" => 45f,
            "Screwdriver" => 12f,
            "Crowbar" => 15f,
            _ => 0f,
        };

        if (cost <= 0f || component.Nanomatter < cost)
            return false;

        component.Nanomatter -= cost;
        return true;
    }
}
