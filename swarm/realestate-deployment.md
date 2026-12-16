# Real Estate Distributed Deployment

## Status

Stack configuration prepared and syntax validated.
Distributed deployment has not been performed.

## Target architecture

- Frontend: 2 replicas across worker nodes
- Backend: 1 replica on a verified storage node
- MySQL: 1 instance pinned to worker2
- Application port: 8090
- Network: bdia-network
- Registry: Harbor private project bdia
- Shared uploads: GlusterFS
- Database persistence: local Docker volume

## Resource limits

- Frontend: 128 MiB per replica
- Backend: 256 MiB
- MySQL: 768 MiB
- Total application limit: 1280 MiB

## Deployment prerequisites

1. Restore Swarm manager quorum.
2. Verify all node states and resources.
3. Verify the existing overlay network.
4. Confirm application redistribution permission.
5. Publish authorized images to Harbor.
6. Validate registry access on eligible nodes.
7. Create and validate the GlusterFS volume.
8. Mount GlusterFS on eligible backend nodes.
9. Validate upload directory permissions.
10. Configure mount failure protection.
11. Configure Swarm node placement labels.
12. Create dedicated Docker Secrets.
13. Create the authorized database schema config.
14. Verify port 8090 and network access controls.
15. Deploy the stack.
16. Validate application and persistence.
17. Integrate monitoring.
18. Perform controlled resilience tests.

## Safety

Do not deploy while manager quorum is unavailable.

Do not place MySQL internal database files
directly on GlusterFS.

Do not create upload directories on an
unmounted GlusterFS mount point.

Do not reuse local demonstration credentials
for the distributed deployment.

Do not publish original application data,
personal uploads or credentials.

## Limitations

MySQL is a single instance and remains
a single point of failure.

Backend replication requires additional
Socket.IO compatibility tests.

Node labels do not guarantee that a GlusterFS
mount remains available during execution.

The ingress port requires access controls
before deployment.

Stack syntax validation does not prove
successful distributed execution.
