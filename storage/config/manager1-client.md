# Manager1 — GlusterFS Client

## Configuration

- Hostname: manager1
- Tailscale IP: 100.100.167.40
- Role: GlusterFS client
- GlusterFS version: 11.1
- Mount point: /mnt/bdia-volume
- Planned volume: bdia-volume

## Installation

```bash
sudo apt update
sudo apt install -y glusterfs-client
sudo mkdir -p /mnt/bdia-volume
```

## Validation

| Test | Result |
|---|---|
| GlusterFS client installation | SUCCESS |
| FUSE support | SUCCESS |
| Mount point creation | SUCCESS |
| Docker Swarm availability | SUCCESS |
| Nginx application | HTTP 200 |
| Apache application | HTTP 200 |
| Node Exporter | Running |
| TCP 24007 to worker2 | SUCCESS |
| TCP 24007 to manager2 | Restricted by firewall |

## Pending tasks

- Authorize manager1 in the GlusterFS firewall rules.
- Create and start the replicated volume on manager2 and worker2.
- Mount the distributed volume.
- Validate read and write operations.
- Validate replication and persistence.

No GlusterFS volume has been mounted yet.
