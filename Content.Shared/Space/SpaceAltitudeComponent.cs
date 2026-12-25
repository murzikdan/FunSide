using Content.Shared.Actions;
using Robust.Shared.GameStates;

namespace Content.Shared.Space;

/// <summary>
/// Stores an entity's height relative to the 2D space plane.
/// Zero is the normal gameplay plane; positive and negative values are above and below it.
/// This is gameplay metadata and does not change RobustToolbox physics or map coordinates by itself.
/// </summary>
[RegisterComponent, NetworkedComponent, AutoGenerateComponentState(true)]
public sealed partial class SpaceAltitudeComponent : Component
{
    /// <summary>
    /// Relative space height. Zero is the default plane.
    /// </summary>
    [DataField, AutoNetworkedField]
    public int Level;
}

/// <summary>Move one altitude level upward.</summary>
public sealed partial class SpaceAltitudeUpActionEvent : InstantActionEvent { }

/// <summary>Move one altitude level downward.</summary>
public sealed partial class SpaceAltitudeDownActionEvent : InstantActionEvent { }

/// <summary>Launch a tether at an entity in another altitude band and pull toward it.</summary>
public sealed partial class SpaceGrapplingHookActionEvent : EntityTargetActionEvent { }
