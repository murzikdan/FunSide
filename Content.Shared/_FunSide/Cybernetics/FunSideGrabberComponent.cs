using Content.Shared.Actions;
using Content.Shared.DoAfter;
using Content.Shared.Hands.Components;
using Robust.Shared.Serialization;

namespace Content.Shared._FunSide.Cybernetics;

[RegisterComponent]
public sealed partial class FunSideGrabberComponent : Component
{
    [DataField] public HandLocation ArmSide = HandLocation.Left;
    [DataField] public float Range = 6f;
    [DataField] public TimeSpan ExtensionTime = TimeSpan.FromSeconds(0.7);
    [DataField] public TimeSpan Cooldown = TimeSpan.FromSeconds(1.5);
    [DataField] public TimeSpan NextUse;
    [DataField] public bool Busy;
    public EntityUid? Action;
    public EntityUid? ActionOwner;
}

[Serializable, NetSerializable]
public sealed partial class FunSideGrabActionEvent : EntityTargetActionEvent
{
}

[Serializable, NetSerializable]
public sealed partial class FunSideGrabDoAfterEvent : SimpleDoAfterEvent
{
}
