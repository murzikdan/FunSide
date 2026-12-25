using Robust.Shared.GameObjects;
using Robust.Shared.Maths;

namespace Content.Client.Space;

/// <summary>
/// Client-side bookkeeping for the original sprite tint while an entity is rendered
/// as a silhouette from another altitude.
/// </summary>
[RegisterComponent, Access(typeof(SpaceAltitudeVisualSystem))]
public sealed partial class SpaceAltitudeVisualComponent : Component
{
    [ViewVariables]
    public Color OriginalColor;
}
