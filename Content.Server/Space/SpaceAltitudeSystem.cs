using System.Numerics;
using Content.Shared.Ghost;
using Content.Shared.Movement.Components;
using Content.Shared.Space;
using Robust.Server.GameObjects;
using Robust.Shared.Physics.Components;
using Robust.Shared.Physics.Systems;

namespace Content.Server.Space;

/// <summary>
/// Server-authoritative altitude controls for ghosts, active jetpack users,
/// and the space grappling hook. Height is gameplay metadata, not engine Z physics.
/// </summary>
public sealed class SpaceAltitudeSystem : EntitySystem
{
    private const int MinimumAltitude = -10;
    private const int MaximumAltitude = 10;
    private const float GrapplePullStrength = 8f;
    private const float GrappleAltitudeStepDelay = 0.25f;

    [Dependency] private readonly TransformSystem _transform = default!;
    [Dependency] private readonly SharedPhysicsSystem _physics = default!;

    public override void Initialize()
    {
        base.Initialize();

        SubscribeLocalEvent<GhostComponent, SpaceAltitudeUpActionEvent>(OnGhostAscend);
        SubscribeLocalEvent<GhostComponent, SpaceAltitudeDownActionEvent>(OnGhostDescend);
        SubscribeLocalEvent<JetpackUserComponent, SpaceAltitudeUpActionEvent>(OnJetpackAscend);
        SubscribeLocalEvent<JetpackUserComponent, SpaceAltitudeDownActionEvent>(OnJetpackDescend);
        SubscribeLocalEvent<SpaceGrapplingHookActionEvent>(OnGrapplingHook);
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

    public override void Update(float frameTime)
    {
        base.Update(frameTime);

        var query = EntityQueryEnumerator<SpaceAltitudeComponent>();
        while (query.MoveNext(out var uid, out var altitude))
        {
            if (!altitude.GrappleAltitudeActive)
                continue;

            altitude.GrappleAltitudeAccumulator += frameTime;
            var changed = false;

            while (altitude.GrappleAltitudeAccumulator >= GrappleAltitudeStepDelay &&
                   altitude.Level != altitude.GrappleTargetLevel)
            {
                altitude.GrappleAltitudeAccumulator -= GrappleAltitudeStepDelay;
                altitude.Level += Math.Sign(altitude.GrappleTargetLevel - altitude.Level);
                changed = true;
            }

            if (altitude.Level == altitude.GrappleTargetLevel)
            {
                altitude.GrappleAltitudeActive = false;
                altitude.GrappleAltitudeAccumulator = 0f;
                changed = true;
            }

            if (changed)
                Dirty(uid, altitude);
        }
    }

    private void OnGrapplingHook(SpaceGrapplingHookActionEvent args)
    {
        if (args.Handled || args.Performer == args.Target ||
            !TryComp<SpaceAltitudeComponent>(args.Target, out var targetAltitude))
            return;

        var targetPosition = _transform.GetWorldPosition(args.Target);
        var userPosition = _transform.GetWorldPosition(args.Performer);
        var offset = targetPosition - userPosition;

        // The target action already validates visibility and range. Keep a second
        // server-side sanity check so stale or invalid targets cannot be pulled to.
        if (offset.LengthSquared() < 0.01f || offset.LengthSquared() > 64f)
            return;

        var userAltitude = EnsureComp<SpaceAltitudeComponent>(args.Performer);
        userAltitude.GrappleTargetLevel = targetAltitude.Level;
        userAltitude.GrappleAltitudeAccumulator = 0f;
        userAltitude.GrappleAltitudeActive = userAltitude.Level != targetAltitude.Level;
        Dirty(args.Performer, userAltitude);

        if (TryComp<PhysicsComponent>(args.Performer, out var physics))
        {
            var direction = Vector2.Normalize(offset);
            _physics.ApplyLinearImpulse(args.Performer, direction * physics.Mass * GrapplePullStrength, body: physics);
        }

        args.Handled = true;
    }

    private int GetAltitude(EntityUid uid)
    {
        return TryComp<SpaceAltitudeComponent>(uid, out var altitude) ? altitude.Level : 0;
    }

    private void ChangeAltitude(EntityUid uid, int delta)
    {
        var altitude = EnsureComp<SpaceAltitudeComponent>(uid);
        altitude.Level = Math.Clamp(altitude.Level + delta, MinimumAltitude, MaximumAltitude);
        Dirty(uid, altitude);
    }
}
