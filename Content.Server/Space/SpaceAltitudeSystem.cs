using Content.Shared.Ghost;
using Content.Shared.Movement.Components;
using Content.Shared.Space;

namespace Content.Server.Space;

/// <summary>
/// Server-authoritative altitude controls for ghosts and active jetpack users.
/// Height remains gameplay metadata; this does not add Z physics to RobustToolbox.
/// </summary>
public sealed class SpaceAltitudeSystem : EntitySystem
{
    private const int MinimumAltitude = -10;
    private const int MaximumAltitude = 10;

    public override void Initialize()
    {
        base.Initialize();

        SubscribeLocalEvent<GhostComponent, SpaceAltitudeUpActionEvent>(OnGhostAscend);
        SubscribeLocalEvent<GhostComponent, SpaceAltitudeDownActionEvent>(OnGhostDescend);
        SubscribeLocalEvent<JetpackUserComponent, SpaceAltitudeUpActionEvent>(OnJetpackAscend);
        SubscribeLocalEvent<JetpackUserComponent, SpaceAltitudeDownActionEvent>(OnJetpackDescend);
    }

    private void OnGhostAscend(EntityUid uid, GhostComponent component, SpaceAltitudeUpActionEvent args)
    {
        if (args.Handled)
            return;

        ChangeAltitude(uid, 1);
        args.Handled = true;
    }

    private void OnGhostDescend(EntityUid uid, GhostComponent component, SpaceAltitudeDownActionEvent args)
    {
        if (args.Handled)
            return;

        ChangeAltitude(uid, -1);
        args.Handled = true;
    }

    private void OnJetpackAscend(EntityUid uid, JetpackUserComponent component, SpaceAltitudeUpActionEvent args)
    {
        if (args.Handled)
            return;

        ChangeAltitude(uid, 1);
        args.Handled = true;
    }

    private void OnJetpackDescend(EntityUid uid, JetpackUserComponent component, SpaceAltitudeDownActionEvent args)
    {
        if (args.Handled)
            return;

        ChangeAltitude(uid, -1);
        args.Handled = true;
    }

    private void ChangeAltitude(EntityUid uid, int delta)
    {
        var altitude = EnsureComp<SpaceAltitudeComponent>(uid);
        altitude.Level = Math.Clamp(altitude.Level + delta, MinimumAltitude, MaximumAltitude);
        Dirty(uid, altitude);
    }
}
