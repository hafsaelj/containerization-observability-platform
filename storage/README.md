# BDIA Distributed Storage

## Objective

Provide persistent shared storage for Docker Swarm
applications using GlusterFS.

## Current preparation

- Manager2: GlusterFS 11.1, XFS 5 GiB.
- Worker2: GlusterFS 11.2, XFS 5 GiB.
- Manager1: GlusterFS client 11.1.
- Brick path: /bricks/bdia/brick.
- Planned volume: bdia-volume.
- Client mount point: /mnt/bdia-volume.

The final replication topology is not yet decided.

## Available scripts

- scripts/mount-volume.sh
- tests/validate-volume.sh
- tests/validate-shared-storage.sh

## Integration workflow

1. Validate GlusterFS version compatibility.
2. Configure secure peer and brick communication.
3. Create the trusted storage pool.
4. Create and start the replicated volume.
5. Mount the volume on application nodes.
6. Validate local read and write operations.
7. Validate cross-node file visibility and checksums.
8. Validate replication and recovery.
9. Configure Docker bind mounts.
10. Test application persistence.

## Docker Swarm integration

Applications will use a bind mount from
/mnt/bdia-volume to their container data directory.

Only nodes with a verified GlusterFS mount may
receive storage-dependent application tasks.

A node label alone does not guarantee that the
filesystem remains mounted.

Mount availability must be monitored and verified
before application startup and after node restarts.

## Safety

Never write application data to an unmounted
GlusterFS directory.

Do not deploy storage-dependent services until
the collective storage tests are successful.

## Status

Local preparation completed.
Collective deployment and validation pending.
