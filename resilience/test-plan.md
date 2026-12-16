# BDIA Resilience Test Plan

## 1. Preconditions

- All four Swarm nodes are Ready.
- Both managers are available.
- Tailscale connectivity is operational.
- Harbor HTTPS access is validated.
- Application deployment is healthy.
- GlusterFS replication is validated.
- Database backup and recovery are validated.
- Monitoring is operational.
- Team approval is obtained.

## 2. Previously validated tests

- Tailscale connectivity.
- Overlay network communication.
- Swarm routing mesh.
- Nginx container automatic replacement.
- Manager1 configuration persistence.
- Short-term network stability.
- Centralized Swarm metrics collection.

References:

- swarm/tests.md
- monitoring/tests.md
- docs/network-validation.md

## 3. Planned test scenarios

### RT01 - Frontend container failure

Objective:
Validate automatic container replacement.

Expected:
Swarm recreates the failed task and returns
to the desired replica count.

Evidence:
Task history, replica count, HTTP availability
and recovery duration.

### RT02 - Backend container failure

Objective:
Validate backend recovery.

Expected:
The backend restarts on an eligible worker
with verified GlusterFS storage.

Evidence:
Task history, API response and storage integrity.

### RT03 - Worker1 failure

Objective:
Observe service availability after worker loss.

Expected:
Services recover where placement constraints
and available resources permit.

The frontend may remain degraded because
only one replica per worker is permitted.

### RT04 - Worker2 failure

Objective:
Measure the impact of losing Worker2.

Expected:
MySQL becomes unavailable because it is
pinned to Worker2 and is not replicated.

Monitoring hosted on Worker2 may also
become unavailable.

This scenario demonstrates architecture limits.

### RT05 - GlusterFS brick failure

Objective:
Validate shared storage resilience.

Expected:
Behavior depends on the final volume topology
and available storage quorum.

Evidence:
File checksums, read/write results and heal status.

### RT06 - GlusterFS brick recovery

Objective:
Validate synchronization after brick recovery.

Expected:
The volume returns to a healthy state
and test file checksums remain identical.

### RT07 - Manager failure

Objective:
Observe Swarm quorum behavior.

Expected:
With two managers, losing one manager
prevents normal cluster management.

Existing tasks may continue running.

Recovery requires restoring manager connectivity.

Never force a new cluster during this test.

### RT08 - Harbor unavailability

Objective:
Observe registry dependency.

Expected:
Existing containers may continue running.

New tasks requiring unavailable images
may fail until registry access is restored.

### RT09 - Monitoring and alerting

Objective:
Validate incident detection and recovery.

Expected:
Relevant configured alerts transition through
pending, firing and inactive states.

Notification delivery must be tested separately.

### RT10 - MySQL backup and recovery

Objective:
Validate database recoverability.

Expected:
A consistent backup can be restored into
an isolated database instance.

Schema and selected data checks must match.

Never restore over the active application database.

### RT11 - Application access controls

Objective:
Validate TCP 8090 access restrictions.

Expected:
Authorized Tailscale requests succeed.

Non-Tailscale inbound requests are rejected.

Protection remains effective after restart.

### RT12 - Storage failure protection

Objective:
Prevent accidental writes to local storage
when GlusterFS is unavailable.

Expected:
Backend startup fails when the mount,
marker or permissions are invalid.

Runtime mount failure behavior must also
be evaluated separately.

## 4. Evidence collection

For every test record:

- Test identifier.
- Date and responsible team member.
- Initial infrastructure state.
- Failure introduced.
- Expected behavior.
- Observed behavior.
- Recovery duration.
- Data integrity checks.
- Monitoring evidence.
- Final infrastructure state.
- PASS, FAIL or BLOCKED.

## 5. Execution rules

Execute one scenario at a time.

Stop testing if unexpected data loss,
quorum loss or uncontrolled failures occur.

Restore the initial healthy state
before starting another scenario.

Database restoration must use an isolated
instance and a separate volume.

Worker2 failure testing requires evidence
collection from outside Worker2.

## 6. Current status

All RT01-RT12 scenarios are planned.

The earlier Nginx recovery test is validated,
but Real Estate recovery remains untested.

No distributed failure has been introduced
during preparation of this plan.
