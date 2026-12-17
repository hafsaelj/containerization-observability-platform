# BDIA - Final Project Handover

## 1. Current infrastructure

| Node | Member | Tailscale IP | Role |
|---|---|---|---|
| manager1 | Safa | 100.100.167.40 | Swarm manager |
| manager2 | Hafsa | 100.99.192.23 | Swarm manager |
| worker1 | Ilham | 100.114.74.6 | Worker |
| worker2 | Tasnim | 100.114.242.8 | Worker |

Both managers must remain online to maintain Swarm quorum.

## 2. Completed work

- Four-node Docker Swarm cluster.
- Tailscale private networking.
- Harbor registries.
- GlusterFS replicated storage with arbiter.
- Persistent storage mounts on both workers.
- Real Estate application deployment.
- MySQL data migration.
- Shared application uploads.
- MySQL backup and restore validation.
- Docker Secrets created.
- Application and monitoring firewall configuration.
- Prometheus, Grafana and Coroot monitoring.
- Final secure stack prepared.

## 3. Final architecture

- Primary Harbor: 100.114.74.6 (Ilham).
- Secondary Harbor: 100.99.192.23 (Hafsa).
- Real Estate: TCP 8080.
- Coroot: TCP 8090.
- Frontend: 2 replicas, maximum one per worker.
- Backend: 1 replica, eligible GlusterFS-ready workers.
- MySQL: 1 replica, restricted to worker2.
- MySQL volume: realestate_mysql-data.
- Uploads: /mnt/bdia-volume/realestate/uploads.
- Both workers already have gluster_ready=true.

## 4. Final image digests

Frontend:
sha256:0dd8cf992813275b34ca162e3152a3caef538fd3c932f17cb72ae1da712bd757

Backend:
sha256:fa76238f00a0a5541dbd6b63110cf5521863cf1d331eb78d3ea7219d0a185e4a

MySQL:
sha256:539c92df902f18a8128404ed8f13ed30a5fb12ae6b0849187aafaa0e278cf7c0

Verify destination registry digests before deployment.
Do not silently replace these digests.

## 5. Existing Docker Secrets

- realestate_db_password
- realestate_db_root_password
- realestate_jwt_secret

Existing Docker Config:
- realestate_mysql-schema

These resources already exist in the Swarm cluster.
Do not recreate or delete them unnecessarily.

## 6. Important repository files

- swarm/realestate-stack.yml
- swarm/realestate-deployment.md
- swarm/security/realestate-firewall.nft
- swarm/security/bdia-realestate-firewall.service
- storage/scripts/check-realestate-storage.sh
- storage/scripts/mount-volume.sh
- resilience/README.md
- resilience/scripts/backup-mysql.sh
- resilience/results/

Safa's branch: safae

## 7. Remaining tasks

### Ilham

- Receive the three final images.
- Verify their exact digests.
- Complete Trivy scans.
- Report Critical, High and fixable vulnerabilities.
- Provide a valid Pull-only robot account securely.
- Confirm final firewall configuration.

### Hafsa

- Coordinate the image transfer.
- Rotate the previously exposed robot secret.
- Confirm code owner authorization.
- Confirm CA trust on required nodes.
- Retrieve the final stack from Safa's branch.
- Adapt registry and repository references.
- Review Trivy findings before deployment.
- Coordinate a fresh MySQL backup with Tasnim.
- Deploy the final stack from manager2.
- Coordinate final Git integration.

### Tasnim

- Create a fresh backup of deployed MySQL.
- Validate application after deployment.
- Verify frontend replica distribution.
- Verify backend access to shared uploads.
- Perform controlled frontend recovery test.
- Perform controlled backend migration test.
- Validate monitoring and collect screenshots.
- Document the temporary GlusterFS quorum incident.

## 8. Deployment precautions

- Keep both Swarm managers online.
- Keep worker2 online because MySQL is local.
- Preserve the stack name realestate.
- Preserve the existing MySQL volume.
- Do not use docker compose down -v.
- Do not delete existing Docker Secrets.
- Do not drain worker2.
- Do not initialize a new Swarm.
- Do not restart GlusterFS unnecessarily.
- Do not publish credentials in GitHub.
- Do not deploy until registry access, image
  digests, security review and authorization
  have been confirmed.

## 9. Known limitations

- Two managers require both managers for quorum.
- MySQL is persistent but not highly available.
- Secondary Harbor is not automatic failover.
- Backend migration depends on MySQL availability.
- Temporary GlusterFS quorum loss was observed.
- Persistent mounts are configured, but complete
  reboot validation remains to be demonstrated.
- Final firewall isolation must still be verified.

## 10. Final acceptance

- Frontend: 2/2 replicas.
- Backend: 1/1 replica.
- MySQL: 1/1 replica on worker2.
- Existing database records preserved.
- Existing uploads accessible.
- Application and API operational.
- Docker Secrets used by final services.
- MySQL isolated on internal network.
- Monitoring operational.
- Controlled resilience tests documented.
- Final repository branches integrated.

