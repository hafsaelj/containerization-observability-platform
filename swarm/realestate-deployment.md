# Real Estate Distributed Deployment

## 1. Current status

- Local application deployment validated.
- Swarm stack prepared and syntax validated.
- Harbor HTTPS connectivity validated.
- Application images built and tagged locally.
- Distributed deployment not yet performed.
- GlusterFS distributed volume not yet created.

## 2. Target architecture

| Component | Configuration |
|---|---|
| Frontend | 2 replicas across worker nodes |
| Backend | 1 replica on a verified storage node |
| MySQL | 1 instance pinned to worker2 |
| Application port | TCP 8080, Swarm ingress |
| Registry | Private Harbor project bdia |
| Shared uploads | GlusterFS |
| Database persistence | Local Docker volume |

## 3. Network isolation

The existing bdia-network overlay connects
the frontend and backend.

A dedicated internal overlay network,
realestate-db-network, connects the backend
and MySQL.

MySQL has no published host port.

Network isolation must be validated after deployment.

## 4. Resource allocation

| Service | Replicas | RAM limit | CPU limit |
|---|---:|---:|---:|
| Frontend | 2 | 128 MiB each | 0.25 each |
| Backend | 1 | 256 MiB | 0.50 |
| MySQL | 1 | 768 MiB | 0.75 |

Total application memory limit: 1280 MiB.
Total application CPU limit: 1.75 CPUs.

These limits remain subject to load testing.

## 5. Harbor registry

Application images:

- 100.99.192.23/bdia/realestate-backend:v6
- 100.99.192.23/bdia/realestate-frontend:v1

Registry security:

- HTTPS with a trusted CA certificate.
- Private bdia project.
- Publisher robot: Push and Pull.
- Deployer robot: Pull only.

The publication script is located at:

harbor/scripts/publish-realestate.sh

Application redistribution permission must be
confirmed before publishing images or SQL schema.

Never publish credentials or personal uploads.

## 6. Docker Secrets and Configs

Required external secrets:

- realestate_db_password
- realestate_db_root_password
- realestate_jwt_secret

Secret creation script:

swarm/create-realestate-secrets.sh

Required external Docker Config:

- realestate_db_schema_v1

The database schema is initialized when MySQL
starts with an empty database volume.

Secrets and database config must be created
before deployment. Existing database credentials
must remain consistent with existing volumes.

## 7. Distributed storage

GlusterFS stores application uploads only.

Host upload directory:

/mnt/bdia-volume/realestate/uploads

Container upload directory:

/app/uploads

Backend placement requires:

- Worker node.
- Node label gluster_ready=true.
- Verified GlusterFS mount.
- Writable upload directory for UID 1000.

The storage validation script is:

storage/scripts/check-realestate-storage.sh

It checks mount type, permissions and actual
write, read and delete operations.

The backend startup checks verify:

- GlusterFS filesystem in mountinfo.
- Presence of the storage readiness marker.
- Correct marker content.
- Upload directory write permissions.

Required marker:

.bdia-storage-ready

Required content:

BDIA_REALESTATE_STORAGE_V1

Create this marker only on a verified
GlusterFS mount.

Never create application upload directories
on an unmounted storage path.

## 8. Health checks

MySQL:

- Authenticated SQL SELECT 1.

Backend:

- Storage marker verification.
- Upload directory accessibility.
- HTTP request to /api/properties.

Frontend:

- HTTP request to the local Nginx server.

Runtime health checks remain to be validated
on the distributed deployment.

## 9. Application firewall

Configuration files:

- swarm/security/realestate-firewall.nft
- swarm/security/bdia-realestate-firewall.service

The nftables rule blocks incoming TCP 8080 and 8090
traffic addressed to the local host from
interfaces other than Tailscale and loopback.

The rule operates before Docker destination NAT.

Current status:

- Installed on Manager1.
- Syntax validated.
- Dedicated systemd service enabled.
- Existing services remained operational.

Remaining requirements:

- Install protection on every Swarm node.
- Validate authorized Tailscale access.
- Validate rejection of non-Tailscale access.
- Verify persistence after restart.
- Verify firewall behavior with Swarm ingress.

The current systemd service checks table
existence but does not verify exact rule content.

It does not guarantee fail-closed behavior
if firewall initialization fails.

Never flush the complete nftables ruleset.

## 10. Deployment checklist

- [ ] Confirm application redistribution permission.
- [ ] Verify Swarm quorum and all node states.
- [ ] Validate available resources.
- [ ] Finalize GlusterFS server configuration.
- [ ] Create and validate the distributed volume.
- [ ] Mount storage on eligible backend nodes.
- [ ] Validate storage replication and permissions.
- [ ] Create the storage readiness marker.
- [ ] Configure backend placement labels.
- [ ] Validate firewall protection on all nodes.
- [ ] Publish authorized application images.
- [ ] Verify image digests and registry access.
- [ ] Create dedicated Docker Secrets.
- [ ] Create the authorized database schema config.
- [ ] Deploy the Swarm stack.
- [ ] Validate application functionality.
- [ ] Integrate application monitoring.
- [ ] Perform controlled resilience tests.
- [ ] Validate database backup and recovery.

## 11. Known limitations

- Two Swarm managers require both managers
  to maintain quorum.
- MySQL is a single instance pinned to worker2.
- MySQL data is not replicated by GlusterFS.
- Database backup and recovery remain untested.
- Backend replication requires additional
  Socket.IO compatibility work.
- Node labels do not guarantee continuous
  storage availability.
- Runtime storage failure behavior remains
  to be validated.
- Frontend replicas are limited to one per worker.
- Firewall persistence and failure behavior
  require additional validation.
- Application HTTPS is not yet configured.
- Stack syntax validation does not prove
  successful distributed execution.

## 12. Safety requirements

Do not deploy before storage, security,
registry access and quorum are validated.

Do not store MySQL internal database files
directly on GlusterFS.

Do not reuse local demonstration credentials.

Do not delete existing volumes without
an approved backup and recovery plan.

Do not expose secrets in logs or GitHub.

Keep the local application available until
distributed deployment is successfully validated.

### Final port allocation

- TCP 8080: Real Estate application (Swarm ingress).
- TCP 8090: Coroot monitoring.
- Both ports are restricted to Tailscale and loopback
  traffic by the dedicated nftables firewall.
