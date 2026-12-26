using Content.Shared._FunSide.Cybernetics;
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
    }

    private void OnExamined(EntityUid uid, NanoControllerComponent component, ExaminedEvent args)
    {
        args.PushMarkup(Loc.GetString(
            "nanocontroller-examine-reserve",
            ("current", MathF.Round(component.Nanomatter)),
            ("max", MathF.Round(component.MaxNanomatter))));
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
