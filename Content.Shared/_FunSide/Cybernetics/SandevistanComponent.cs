using Content.Shared.Actions;

namespace Content.Shared._FunSide.Cybernetics;

/// <summary>
/// Runtime state for a Sandevistan installed through the existing cerebral-organ surgery.
/// This component is added to the patient's body while the cybernetic organ is enabled.
/// </summary>
[RegisterComponent]
public sealed partial class SandevistanComponent : Component
{
    /// <summary>Movement multiplier while the implant is active.</summary>
    [DataField]
    public float SpeedMultiplier = 1.8f;

    [DataField]
    public TimeSpan Duration = TimeSpan.FromSeconds(8);

    [DataField]
    public TimeSpan Cooldown = TimeSpan.FromSeconds(5);

    [DataField]
    public float LoadPerActivation = 25f;

    [DataField]
    public float LoadDecayPerSecond = 1.5f;

    [DataField]
    public TimeSpan LoadRecoveryDelay = TimeSpan.FromSeconds(10);

    [DataField]
    public float Load;

    [DataField]
    public float WarningLoad = 50f;

    [DataField]
    public float DamageLoad = 65f;

    [DataField]
    public float CriticalLoad = 90f;

    [DataField]
    public TimeSpan ActiveUntil;

    [DataField]
    public TimeSpan NextActivation;

    [DataField]
    public TimeSpan LastActivation;

    [DataField]
    public TimeSpan NextOverloadDamage;

    [DataField]
    public bool Active;

    public EntityUid? Action;

    /// <summary>The mob that owns the organ and receives its action.</summary>
    public EntityUid? ActionOwner;
}

/// <summary>Raised when the implant's owner activates the Sandevistan.</summary>
public sealed partial class SandevistanActivateEvent : InstantActionEvent
{
}
