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
