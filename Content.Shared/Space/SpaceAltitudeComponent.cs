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

    /// <summary>Target height while a grappling hook is pulling the entity.</summary>
    [DataField, AutoNetworkedField]
    public int GrappleTargetLevel;

    /// <summary>Time accumulated toward the next gradual height step.</summary>
    [DataField, AutoNetworkedField]
    public float GrappleAltitudeAccumulator;

    /// <summary>Whether this entity is currently changing height due to a grappling hook.</summary>
    [DataField, AutoNetworkedField]
    public bool GrappleAltitudeActive;
}

/// <summary>Move one altitude level upward.</summary>
public sealed partial class SpaceAltitudeUpActionEvent : InstantActionEvent { }

/// <summary>Move one altitude level downward.</summary>
public sealed partial class SpaceAltitudeDownActionEvent : InstantActionEvent { }

/// <summary>Launch a tether at an entity in another altitude band and pull toward it.</summary>
public sealed partial class SpaceGrapplingHookActionEvent : EntityTargetActionEvent { }
