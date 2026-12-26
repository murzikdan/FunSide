using System.Linq;
using Content.Server.DoAfter;
using Content.Server.Popups;
using Content.Shared._FunSide.Cybernetics;
using Content.Shared.Actions;
using Content.Shared.Body.Components;
using Content.Shared.Body.Part;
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
        SubscribeLocalEvent<BodyComponent, BodyPartAddedEvent>(OnBodyPartAdded);
        SubscribeLocalEvent<FunSideGrabberComponent, ComponentShutdown>(OnShutdown);
        SubscribeLocalEvent<FunSideGrabberComponent, FunSideGrabActionEvent>(OnGrab);
        SubscribeLocalEvent<FunSideGrabberComponent, FunSideGrabDoAfterEvent>(OnGrabAfter);
    }

    private void OnStartup(EntityUid uid, FunSideGrabberComponent component, ComponentStartup args)
    {
        var owner = Transform(uid).ParentUid;
        component.ActionOwner = owner is { } parent && HasComp<HandsComponent>(parent) ? parent : uid;
        _actions.AddAction(component.ActionOwner.Value, ref component.Action, "ActionFunSideGrabber");
    }

    // BodyPart onAdd effects are applied to the body entity. Re-check after the part is attached
    // so the action is granted even if the effect component was added before the body finished initializing.
    private void OnBodyPartAdded(EntityUid uid, BodyComponent component, ref BodyPartAddedEvent args)
    {
        if (!HasComp<FunSideGrabberComponent>(uid)
            || !TryComp<FunSideGrabberComponent>(uid, out var grabber))
            return;

        grabber.ActionOwner = uid;
        _actions.AddAction(uid, ref grabber.Action, "ActionFunSideGrabber");
    }

    private void OnShutdown(EntityUid uid, FunSideGrabberComponent component, ComponentShutdown args)
    {
        if (component.ActionOwner is { } owner && !Deleted(owner))
            _actions.RemoveAction(owner, component.Action);
        else if (!Deleted(uid))
            _actions.RemoveAction(uid, component.Action);

        component.ActionOwner = null;
        component.Busy = false;
    }

    private void OnGrab(EntityUid uid, FunSideGrabberComponent component, EntityTargetActionEvent args)
    {
        var owner = component.ActionOwner is { } actionOwner && !Deleted(actionOwner) ? actionOwner : uid;
        var now = _timing.CurTime;
        if (component.Busy || now < component.NextUse || args.Target == owner)
            return;

        if (!CanGrab(owner, args.Target, component))
        {
            _popup.PopupEntity(Loc.GetString("grabber-invalid-target"), owner, owner);
            return;
        }

        if (!TryGetFreeOppositeHand(owner, component, out _))
        {
            _popup.PopupEntity(Loc.GetString("grabber-no-free-hand"), owner, owner);
            return;
        }

        component.Busy = true;
        component.NextUse = now + component.Cooldown;
        args.Handled = true;

        var doAfter = new DoAfterArgs(EntityManager, owner, component.ExtensionTime,
            new FunSideGrabDoAfterEvent(), owner, target: args.Target)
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
        var owner = component.ActionOwner is { } actionOwner && !Deleted(actionOwner) ? actionOwner : uid;
        if (args.Cancelled || args.Target is not { } target || Deleted(target))
        {
            _popup.PopupEntity(Loc.GetString("grabber-interrupted"), owner, owner);
            return;
        }

        if (!CanGrab(owner, target, component))
        {
            _popup.PopupEntity(Loc.GetString("grabber-target-lost"), owner, owner);
            return;
        }

        if (!TryGetFreeOppositeHand(owner, component, out var hand))
        {
            _popup.PopupEntity(Loc.GetString("grabber-no-free-hand"), owner, owner);
            return;
        }

        if (!_hands.TryPickup(owner, target, hand))
            _popup.PopupEntity(Loc.GetString("grabber-pickup-failed"), owner, owner);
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

        return _interaction.InRangeUnobstructed(user, target, range: component.Range)
               && _interaction.InRangeAndAccessible(user, target, range: component.Range);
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
