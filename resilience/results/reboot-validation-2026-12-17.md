# Manager1 Post-Reboot Validation

Date: 2026-12-17
Responsible: Safa
Node: manager1

## Cluster recovery

Validation time: 11:54:28 UTC.

- manager1: Ready, Drain, Reachable.
- manager2: Ready, Drain, Leader.
- worker1: Ready, Active.
- worker2: Ready, Active.

Swarm quorum is available.
All four nodes are Ready.

## Infrastructure health

| Check | Result |
|---|---|
| Docker | PASS |
| Tailscale | PASS |
| Swarm node availability | PASS |
| Swarm service listing | PASS |
| Overlay network | PASS |
| Harbor HTTPS | PASS |
| Nginx test service | PASS |
| Apache test service | PASS |
| Prometheus health | PASS |
| Prometheus readiness | PASS |

Overall result: PASS (10/10).

Both Harbor test services have 1/1 replicas.

## Local application

- Frontend: HTTP 200.
- Properties API: HTTP 200.
- All three application containers healthy.

## Firewall persistence

- bdia-realestate-firewall.service: enabled.
- Service active after reboot.
- nftables table bdia_realestate present.
- TCP 8090 filtering rule present.
- Successful systemd startup recorded.

Configuration persistence: PASS.

Actual traffic filtering remains untested.

## MySQL backup persistence

- Backup file preserved after reboot.
- SHA256 verification: PASS.
- Gzip integrity: PASS.
- Isolated restoration: pending.

## Resources

- Available RAM: approximately 1 GiB.
- Swap usage: 0 bytes.
- Available disk space: 12 GiB.
- Root filesystem usage: 47%.

## Network observations

Tailscale connections to the other three
Swarm nodes currently use the Madrid DERP relay.

Distributed storage performance remains untested.

## Limitations

Prometheus endpoint availability does not
guarantee that all targets are UP.

GlusterFS replication is not yet validated.

Distributed Real Estate deployment is pending.

This validation does not constitute a controlled
manager failure or application failover test.

## Conclusion

Manager1 configuration and local application
successfully recovered after reboot.

The infrastructure health-check script
returned PASS for all ten checks.
