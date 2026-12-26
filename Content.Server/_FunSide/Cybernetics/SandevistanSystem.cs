using Content.Shared._FunSide.Cybernetics;
using Content.Shared.Actions;
using Content.Shared.Damage;
using Content.Shared.FixedPoint;
using Content.Shared.Movement.Components;
using Content.Shared.Hands.Components;
using Content.Shared.Movement.Systems;
using Robust.Shared.Timing;

namespace Content.Server._FunSide.Cybernetics;

/// <summary>
/// Server-authoritative Sandevistan activation, speed boost and overload handling.
/// The implant organ grants/removes SandevistanComponent through its Organ.OnAdd registry,
/// so surgery extraction and EMP organ disabling automatically revoke the ability.
/// </summary>
public sealed class SandevistanSystem : EntitySystem
{
    [Dependency] private readonly SharedActionsSystem _actions = default!;
    [Dependency] private readonly MovementSpeedModifierSystem _movement = default!;
    [Dependency] private readonly DamageableSystem _damageable = default!;
    [Dependency] private readonly IGameTiming _timing = default!;

    public override void Initialize()
    {
        base.Initialize();

        SubscribeLocalEvent<SandevistanComponent, ComponentStartup>(OnStartup);
        SubscribeLocalEvent<SandevistanComponent, ComponentShutdown>(OnShutdown);
        SubscribeLocalEvent<SandevistanComponent, SandevistanActivateEvent>(OnActivate);
        SubscribeLocalEvent<SandevistanComponent, RefreshMovementSpeedModifiersEvent>(OnRefreshMovementSpeed);
    }

    private void OnStartup(EntityUid uid, SandevistanComponent component, ComponentStartup args)
    {
        var owner = Transform(uid).ParentUid;
        component.ActionOwner = owner is { } parent && HasComp<HandsComponent>(parent) ? parent : uid;
        _actions.AddAction(component.ActionOwner.Value, ref component.Action, "ActionSandevistan");
    }

    private void OnShutdown(EntityUid uid, SandevistanComponent component, ComponentShutdown args)
    {
        var owner = component.ActionOwner;
        if (owner is { } actionOwner && !Deleted(actionOwner))
            _actions.RemoveAction(actionOwner, component.Action);
        else if (!Deleted(uid))
            _actions.RemoveAction(uid, component.Action);

        component.ActionOwner = null;
        component.Active = false;
        _movement.RefreshMovementSpeedModifiers(owner is { } body && !Deleted(body) ? body : uid);
    }

    private void OnActivate(EntityUid uid, SandevistanComponent component, SandevistanActivateEvent args)
    {
        var now = _timing.CurTime;
        if (component.Active || now < component.NextActivation)
            return;

        component.Active = true;
        component.ActiveUntil = now + component.Duration;
        component.NextActivation = now + component.Cooldown;
        component.LastActivation = now;
        component.Load = Math.Min(100f, component.Load + component.LoadPerActivation);
        component.NextOverloadDamage = now + TimeSpan.FromSeconds(3);

        args.Handled = true;
        var owner = component.ActionOwner is { } actionOwner && !Deleted(actionOwner) ? actionOwner : uid;
        _movement.RefreshMovementSpeedModifiers(owner);
    }

    private void OnRefreshMovementSpeed(EntityUid uid, SandevistanComponent component, RefreshMovementSpeedModifiersEvent args)
    {
        if (component.Active)
            args.ModifySpeed(component.SpeedMultiplier);
    }

    public override void Update(float frameTime)
    {
        base.Update(frameTime);

        var now = _timing.CurTime;
        var query = EntityQueryEnumerator<SandevistanComponent>();

        while (query.MoveNext(out var uid, out var component))
        {
            if (component.Active && now >= component.ActiveUntil)
            {
                component.Active = false;
                var owner = component.ActionOwner is { } actionOwner && !Deleted(actionOwner) ? actionOwner : uid;
                _movement.RefreshMovementSpeedModifiers(owner);
            }

            if (!component.Active && component.Load > 0
                && now - component.LastActivation >= component.LoadRecoveryDelay)
            {
                component.Load = Math.Max(0f, component.Load - component.LoadDecayPerSecond * frameTime);
            }

            if (component.Load < component.DamageLoad || now < component.NextOverloadDamage)
                continue;

            var damage = new DamageSpecifier();
            var amount = component.Load >= component.CriticalLoad ? 2f : 1f;
            damage.DamageDict["Heat"] = FixedPoint2.New(amount);
            var owner = component.ActionOwner is { } actionOwner && !Deleted(actionOwner) ? actionOwner : uid;
            _damageable.TryChangeDamage(owner, damage, ignoreResistances: true);

            component.NextOverloadDamage = now + (component.Load >= component.CriticalLoad
                ? TimeSpan.FromSeconds(2.5)
                : TimeSpan.FromSeconds(4));
        }
    }
}
