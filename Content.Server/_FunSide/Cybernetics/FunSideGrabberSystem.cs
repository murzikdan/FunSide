using System.Linq;
using Content.Server.DoAfter;
using Content.Server.Popups;
using Content.Shared._FunSide.Cybernetics;
using Content.Shared.Actions;
using Content.Shared.DoAfter;
using Content.Shared.Hands.Components;
using Content.Shared.Hands.EntitySystems;
using Content.Shared.Interaction;
using Content.Shared.Item;
using Robust.Shared.Physics;
using Robust.Shared.Physics.Components;
using Robust.Shared.Timing;

namespace Content.Server._FunSide.Cybernetics;

public sealed class FunSideGrabberSystem : EntitySystem
{
    [Dependency] private readonly SharedActionsSystem _actions = default!;
    [Dependency] private readonly SharedDoAfterSystem _doAfter = default!;
    [Dependency] private readonly SharedHandsSystem _hands = default!;
    [Dependency] private readonly SharedInteractionSystem _interaction = default!;
    [Dependency] private readonly PopupSystem _popup = default!;
    [Dependency] private readonly IGameTiming _timing = default!;

    public override void Initialize()
    {
        base.Initialize();
        SubscribeLocalEvent<FunSideGrabberComponent, ComponentStartup>(OnStartup);
        SubscribeLocalEvent<FunSideGrabberComponent, ComponentShutdown>(OnShutdown);
        SubscribeLocalEvent<FunSideGrabberComponent, FunSideGrabActionEvent>(OnGrab);
        SubscribeLocalEvent<FunSideGrabberComponent, FunSideGrabDoAfterEvent>(OnGrabAfter);
    }

    private void OnStartup(EntityUid uid, FunSideGrabberComponent component, ComponentStartup args)
    {
        _actions.AddAction(uid, ref component.Action, "ActionFunSideGrabber");
    }

    private void OnShutdown(EntityUid uid, FunSideGrabberComponent component, ComponentShutdown args)
    {
        _actions.RemoveAction(uid, component.Action);
        component.Busy = false;
    }

    private void OnGrab(EntityUid uid, FunSideGrabberComponent component, EntityTargetActionEvent args)
    {
        var now = _timing.CurTime;
        if (component.Busy || now < component.NextUse || args.Target == uid)
            return;

        if (!CanGrab(uid, args.Target, component))
        {
            _popup.PopupEntity(Loc.GetString("grabber-invalid-target"), uid, uid);
            return;
        }

        if (!TryGetFreeOppositeHand(uid, component, out _))
        {
            _popup.PopupEntity(Loc.GetString("grabber-no-free-hand"), uid, uid);
            return;
        }

        component.Busy = true;
        component.NextUse = now + component.Cooldown;
        args.Handled = true;

        var doAfter = new DoAfterArgs(EntityManager, uid, component.ExtensionTime,
            new FunSideGrabDoAfterEvent(), uid, target: args.Target)
        {
            BreakOnMove = true,
            BreakOnDamage = true,
            DistanceThreshold = component.Range,
            NeedHand = false,
            RequireCanInteract = true,
        };

        if (!_doAfter.TryStartDoAfter(doAfter, out _))
            component.Busy = false;
    }

    private void OnGrabAfter(EntityUid uid, FunSideGrabberComponent component, FunSideGrabDoAfterEvent args)
    {
        component.Busy = false;
        if (args.Cancelled || args.Target is not { } target || Deleted(target))
        {
            _popup.PopupEntity(Loc.GetString("grabber-interrupted"), uid, uid);
            return;
        }

        if (!CanGrab(uid, target, component))
        {
            _popup.PopupEntity(Loc.GetString("grabber-target-lost"), uid, uid);
            return;
        }

        if (!TryGetFreeOppositeHand(uid, component, out var hand))
        {
            _popup.PopupEntity(Loc.GetString("grabber-no-free-hand"), uid, uid);
            return;
        }

        if (!_hands.TryPickup(uid, target, hand))
            _popup.PopupEntity(Loc.GetString("grabber-pickup-failed"), uid, uid);
    }

    private bool CanGrab(EntityUid user, EntityUid target, FunSideGrabberComponent component)
    {
        if (Deleted(user) || Deleted(target) || !TryComp<ItemComponent>(target, out var item))
            return false;

        if (item.Size.Id is "Large" or "Huge" or "Ginormous")
            return false;

        if (Transform(target).Anchored)
            return false;

        if (TryComp<PhysicsComponent>(target, out var physics) && physics.BodyType == BodyType.Static)
            return false;

        return _interaction.InRangeAndAccessible(user, target, range: component.Range);
    }

    private bool TryGetFreeOppositeHand(EntityUid uid, FunSideGrabberComponent component, out Hand hand)
    {
        hand = default!;
        if (!TryComp<HandsComponent>(uid, out var hands))
            return false;

        var destination = hands.Hands.Values.FirstOrDefault(candidate =>
            candidate.Location != component.ArmSide && candidate.IsEmpty);

        if (destination == null)
            return false;

        hand = destination;
        return true;
    }
}
