using Content.Shared.Space;
using Robust.Client.GameObjects;
using Robust.Client.Player;
using Robust.Shared.Maths;

namespace Content.Client.Space;

/// <summary>
/// Applies a lightweight visual distinction to entities that are above or below
/// the local player's current space plane. This is presentation only; it does not
/// change collision, visibility/PVS, or physics.
/// </summary>
public sealed class SpaceAltitudeVisualSystem : EntitySystem
{
    [Dependency] private readonly IPlayerManager _playerManager = default!;

    private const float AboveAlpha = 0.38f;
    private const float BelowAlpha = 0.28f;

    public override void FrameUpdate(float frameTime)
    {
        base.FrameUpdate(frameTime);

        var player = _playerManager.LocalEntity;
        var playerAltitude = player is { } playerUid && TryComp<SpaceAltitudeComponent>(playerUid, out var playerSpace)
            ? playerSpace.Level
            : 0;

        var spriteQuery = GetEntityQuery<SpriteComponent>();
        var seen = new HashSet<EntityUid>();

        var altitudeQuery = AllEntityQuery<SpaceAltitudeComponent>();
        while (altitudeQuery.MoveNext(out var uid, out var altitude))
        {
            if (!spriteQuery.TryGetComponent(uid, out var sprite))
                continue;

            if (altitude.Level == playerAltitude)
                continue;

            seen.Add(uid);

            if (!TryComp<SpaceAltitudeVisualComponent>(uid, out var visual))
            {
                visual = AddComp<SpaceAltitudeVisualComponent>(uid);
                visual.OriginalColor = sprite.Color;
            }

            var distance = Math.Abs(altitude.Level - playerAltitude);
            var alpha = altitude.Level > playerAltitude
                ? Math.Max(0.12f, AboveAlpha / distance)
                : Math.Max(0.10f, BelowAlpha / distance);

            sprite.Color = altitude.Level > playerAltitude
                ? visual.OriginalColor.WithAlpha(visual.OriginalColor.A * alpha)
                : Color.Black.WithAlpha(visual.OriginalColor.A * alpha);
        }

        var visualQuery = AllEntityQuery<SpaceAltitudeVisualComponent>();
        while (visualQuery.MoveNext(out var uid, out var visual))
        {
            if (seen.Contains(uid))
                continue;

            if (spriteQuery.TryGetComponent(uid, out var sprite))
                sprite.Color = visual.OriginalColor;

            RemCompDeferred<SpaceAltitudeVisualComponent>(uid);
        }
    }
}
