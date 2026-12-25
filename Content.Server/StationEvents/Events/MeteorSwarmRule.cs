using System.Numerics;
using Content.Server.GameTicking.Rules.Components;
using Content.Server.StationEvents.Components;
using Content.Shared.GameTicking.Components;
using Content.Shared.Space;
using Robust.Shared.Map;
using Robust.Shared.Map.Components;
using Robust.Shared.Physics.Components;
using Robust.Shared.Physics.Systems;
using Robust.Shared.Spawners;

namespace Content.Server.StationEvents.Events
{
    public sealed class MeteorSwarmRule : StationEventSystem<MeteorSwarmRuleComponent>
    {
        [Dependency] private readonly SharedPhysicsSystem _physics = default!;

        protected override void Started(EntityUid uid, MeteorSwarmRuleComponent component, GameRuleComponent gameRule, GameRuleStartedEvent args)
        {
            base.Started(uid, component, gameRule, args);

            component.WaveCounter = RobustRandom.Next(component.MinimumWaves, component.MaximumWaves);
        }

        protected override void ActiveTick(EntityUid uid, MeteorSwarmRuleComponent component, GameRuleComponent gameRule, float frameTime)
        {
            if (component.WaveCounter <= 0)
            {
                ForceEndSelf(uid, gameRule);
                return;
            }

            component.Cooldown -= frameTime;

            if (component.Cooldown > 0f)
                return;

            component.WaveCounter--;

            component.Cooldown += (component.MaximumCooldown - component.MinimumCooldown) * RobustRandom.NextFloat() + component.MinimumCooldown;

            Box2? playableArea = null;
            var mapId = GameTicker.DefaultMap;

            var query = AllEntityQuery<MapGridComponent, TransformComponent>();
            while (query.MoveNext(out var gridId, out _, out var xform))
            {
                if (xform.MapID != mapId)
                    continue;

                var aabb = _physics.GetWorldAABB(gridId);
                playableArea = playableArea?.Union(aabb) ?? aabb;
            }

            if (playableArea == null)
            {
                ForceEndSelf(uid, gameRule);
                return;
            }

            var minimumDistance = (playableArea.Value.TopRight - playableArea.Value.Center).Length() + 50f;
            var maximumDistance = minimumDistance + 100f;

            var center = playableArea.Value.Center;

            // Keep meteors in a wave apart so they do not spawn on top of each other.
            const float minimumMeteorSpacing = 4f;
            const int maximumPositionAttempts = 32;
            var spawnedPositions = new Vector2[component.MeteorsPerWave];
            var spawnedCount = 0;

            for (var i = 0; i < component.MeteorsPerWave; i++)
            {
                Vector2 offset = default;
                Vector2 position = default;
                var foundPosition = false;

                for (var attempt = 0; attempt < maximumPositionAttempts; attempt++)
                {
                    var angle = new Angle(RobustRandom.NextFloat() * MathF.Tau);
                    offset = angle.RotateVec(new Vector2((maximumDistance - minimumDistance) * RobustRandom.NextFloat() + minimumDistance, 0));
                    position = center + offset;

                    var overlapsAnotherMeteor = false;
                    for (var j = 0; j < spawnedCount; j++)
                    {
                        if (Vector2.DistanceSquared(position, spawnedPositions[j]) < minimumMeteorSpacing * minimumMeteorSpacing)
                        {
                            overlapsAnotherMeteor = true;
                            break;
                        }
                    }

                    if (overlapsAnotherMeteor)
                        continue;

                    foundPosition = true;
                    break;
                }

                // Do not force a meteor into an occupied position if the area is unusually crowded.
                if (!foundPosition)
                    continue;

                spawnedPositions[spawnedCount++] = position;

                var spawnPosition = new MapCoordinates(position, mapId);
                var meteor = Spawn("MeteorLarge", spawnPosition);

                // Natural meteor waves use several height bands instead of all sharing the station plane.
                // Keep zero reserved for the normal gameplay plane.
                var minimumAltitude = Math.Min(component.MinimumMeteorAltitude, component.MaximumMeteorAltitude);
                var maximumAltitude = Math.Max(component.MinimumMeteorAltitude, component.MaximumMeteorAltitude);
                var altitude = RobustRandom.Next(minimumAltitude, maximumAltitude + 1);
                if (altitude == 0)
                    altitude = maximumAltitude > 0 ? 1 : -1;

                EnsureComp<SpaceAltitudeComponent>(meteor).Level = altitude;

                var physics = EntityManager.GetComponent<PhysicsComponent>(meteor);
                _physics.SetBodyStatus(meteor, physics, BodyStatus.InAir);
                _physics.SetLinearDamping(meteor, physics, 0f);
                _physics.SetAngularDamping(meteor, physics, 0f);
                _physics.ApplyLinearImpulse(meteor, -offset.Normalized() * component.MeteorVelocity * physics.Mass, body: physics);
                _physics.ApplyAngularImpulse(
                    meteor,
                    physics.Mass * ((component.MaxAngularVelocity - component.MinAngularVelocity) * RobustRandom.NextFloat() + component.MinAngularVelocity),
                    body: physics);

                EnsureComp<TimedDespawnComponent>(meteor).Lifetime = 120f;
            }
        }
    }
}
