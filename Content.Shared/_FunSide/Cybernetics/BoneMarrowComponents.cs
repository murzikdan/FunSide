using Robust.Shared.GameObjects;
using Robust.Shared.Serialization;

namespace Content.Shared._FunSide.Cybernetics;

/// <summary>
/// Marks a body that currently has a working bone marrow or a functional replacement.
/// </summary>
[RegisterComponent]
public sealed partial class BoneMarrowFunctionalComponent : Component
{
}

/// <summary>
/// Marks a body whose bone marrow has been removed or disabled.
/// </summary>
[RegisterComponent]
public sealed partial class BoneMarrowMissingComponent : Component
{
}

/// <summary>
/// Identifies the natural bone marrow organ for its dedicated surgery.
/// </summary>
[RegisterComponent]
public sealed partial class BoneMarrowOrganComponent : Component
{
}

/// <summary>
/// Nanomatter reserve owned by a working nano-controller. The component is attached to the
/// patient by the organ's OnAdd registry and removed with the organ.
/// </summary>
[RegisterComponent]
public sealed partial class NanoControllerComponent : Component
{
    [DataField]
    public float Nanomatter = 100f;

    [DataField]
    public float MaxNanomatter = 100f;

    [DataField]
    public float RegenerationPerSecond = 0.5f;
}

/// <summary>
/// Marks a fabricated item as part of a nano-controller's colony.
/// </summary>
[RegisterComponent]
public sealed partial class NanoFabricatedComponent : Component
{
    [DataField]
    public EntityUid Owner;

    [DataField]
    public float NanomatterValue;

    [DataField]
    public bool Returning;

    [DataField]
    public float ReturnTimer;

    [DataField]
    public bool Recovered;
}


/// <summary>
/// A visible swarm released when a nano-fabricated object breaks.
/// </summary>
[RegisterComponent]
public sealed partial class NanoSwarmComponent : Component
{
    [DataField]
    public EntityUid Owner;

    [DataField]
    public float NanomatterValue;

    [DataField]
    public float Lifetime = 8f;

    [DataField]
    public bool Returning;
}
