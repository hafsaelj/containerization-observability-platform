# Worker2 - Final Integration and Validation

Author: Tasnim Touil
Node: worker2
Date: 2026-12-17
Tailscale IP: 100.114.242.8

## 1. Infrastructure

- Docker Swarm: active.
- Four cluster nodes verified as Ready.
- Worker2 availability: Active.

## 2. Real Estate Application

- Frontend: healthy.
- Backend: healthy.
- MySQL: healthy.
- API returns 10 properties.
- Application exposed on port 8080.

MySQL intentionally remains on Worker2 using a persistent
local Docker volume. Backup and restoration were validated
by the team. Automatic MySQL failover is not implemented.

## 3. Distributed Storage

- GlusterFS volume: bdia-volume.
- Architecture: two data bricks and one arbiter.
- Mount point: /mnt/bdia-volume.
- Shared backend uploads directory validated.
- Persistent mount configured in /etc/fstab.
- Three bricks online during diagnostic.
- Zero pending self-heal entries during diagnostic.

## 4. Storage Performance

The official storage preflight has a 20-second timeout.
Intermittent failures were observed.

Extended diagnostic with a 90-second timeout succeeded:

| Operation | Duration |
|-----------|----------|
| Creation  | 12.133 s |
| Write     | 8.920 s  |
| Read      | 13.007 s |
| Delete    | 0.629 s  |

Measured subtotal: 34.689 seconds.

Data integrity was validated with exit code 0.
The official preflight remains intermittently unsuccessful.

## 5. Network Diagnostics

Tailscale connections used DERP Madrid.

Average measured latency:

- Worker2 to Manager2: 464.8 ms.
- Worker2 to Worker1: 155.8 ms.

UDP 41641 is accepted by the Linux firewall.
Direct connections were not established during testing.

NAT and campus network restrictions are possible
contributors. The exact root cause remains unconfirmed.

## 6. Security

Persistent nftables configuration:

- Real Estate TCP 8080.
- Coroot TCP 8090.
- Access restricted to authorized cluster peers
  and local access according to firewall rules.

Systemd service:
bdia-app-firewall.service

Firewall configuration files:
security/worker2/

Unauthorized access testing and reboot persistence
validation remain pending.

## 7. Observability

- Prometheus healthy.
- Grafana dashboards operational.
- Four node-exporter targets monitored.
- cAdvisor monitors Real Estate containers.
- CPU and memory monitoring validated.
- Historical InstanceDown alert firing confirmed.
- Coroot accessible on TCP 8090 with HTTP 200.

Coroot application discovery for Real Estate
remains unresolved.

## 8. Persistent Configuration

- bdia-app-firewall.service enabled.
- bdia-coroot-proxy.service enabled.
- GlusterFS persistent mount configured.

Actual reboot validation is pending.

## 9. Pending Collective Tests

- Final secure stack deployment.
- Frontend recovery.
- Backend migration to Worker1.
- Shared storage resilience.
- Network latency optimization.
- Stable official storage preflight.
- Final persistence validation.

No failure test was initiated without team approval.

## 10. Conclusion

Worker2 infrastructure and application services are
operational. Security and monitoring configurations
have been implemented and documented.

Storage performance, Coroot application discovery,
and collective resilience testing remain open.
