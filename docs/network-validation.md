# Network and Infrastructure Validation

## Date
2026-12-15

## Network incident

Intermittent connectivity caused temporary
Docker Swarm quorum losses.

Observed symptoms:
- Raft communication timeouts.
- Temporary loss of the Swarm leader.
- Intermittent gossip communication failures.
- High latency and packet loss on the local network.

The exact root cause was not definitively established.
The mobile hotspot was identified as a probable
contributing factor.

## Stability validation

- Duration: 5 minutes and 19 seconds.
- Successful checks: 30/30.
- Manager1: Ready and Reachable.
- Manager2: Ready and Leader.
- Worker2: Ready.
- Worker1: Down.
- No quorum loss detected during the test.

## Functional validation

- Nginx service: 1/1, HTTP 200.
- Apache service: 1/1, HTTP 200.
- Harbor HTTPS endpoint: Pong.
- Prometheus: 6 targets UP.
- GlusterFS client: version 11.1.
- Client mount directory: /mnt/bdia-volume.
- GlusterFS volume not yet mounted.

## Limitations

Short-term network stability was validated.
Long-term stability remains to be tested.

The two-manager Swarm configuration cannot
tolerate the loss of one manager.
