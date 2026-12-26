using Content.Shared._FunSide.Cybernetics;
using Content.Shared.Hands;
using Content.Shared.Interaction.Events;
using Content.Shared.Item;
using Content.Shared.Movement.Events;

namespace Content.Server._FunSide.Cybernetics;

/// <summary>
/// Enforces the consequences of losing bone marrow. A functional marrow or a replacement
/// implant suppresses the restriction; otherwise the patient cannot move or manipulate items.
/// </summary>
public sealed class BoneMarrowSystem : EntitySystem
{
    public override void Initialize()
    {
        base.Initialize();

        SubscribeLocalEvent<BoneMarrowMissingComponent, UpdateCanMoveEvent>(OnUpdateCanMove);
        SubscribeLocalEvent<BoneMarrowMissingComponent, PickupAttemptEvent>(OnPickupAttempt);
        SubscribeLocalEvent<BoneMarrowMissingComponent, InteractionAttemptEvent>(OnInteractionAttempt);
        SubscribeLocalEvent<BoneMarrowMissingComponent, UseAttemptEvent>(OnUseAttempt);
        SubscribeLocalEvent<BoneMarrowMissingComponent, DropAttemptEvent>(OnDropAttempt);
    }

    private bool IsFunctional(EntityUid uid)
    {
        return HasComp<BoneMarrowFunctionalComponent>(uid);
    }

    private void OnUpdateCanMove(EntityUid uid, BoneMarrowMissingComponent component, UpdateCanMoveEvent args)
    {
        if (!IsFunctional(uid))
            args.Cancelled = true;
    }

    private void OnPickupAttempt(EntityUid uid, BoneMarrowMissingComponent component, PickupAttemptEvent args)
    {
        if (!IsFunctional(uid))
            args.Cancelled = true;
    }

    private void OnInteractionAttempt(EntityUid uid, BoneMarrowMissingComponent component, ref InteractionAttemptEvent args)
    {
        if (!IsFunctional(uid))
            args.Cancelled = true;
    }

    private void OnUseAttempt(EntityUid uid, BoneMarrowMissingComponent component, UseAttemptEvent args)
    {
        if (!IsFunctional(uid))
            args.Cancelled = true;
    }

    private void OnDropAttempt(EntityUid uid, BoneMarrowMissingComponent component, DropAttemptEvent args)
    {
        if (!IsFunctional(uid))
            args.Cancelled = true;
    }
}
