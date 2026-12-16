# Resilience and Recovery

## Objective

Validate the ability of the BDIA platform to
detect failures, recover services and preserve data.

## Scope

- Docker Swarm service recovery.
- Worker availability.
- Manager quorum.
- Harbor registry availability.
- GlusterFS storage resilience.
- MySQL backup and recovery.
- Application availability.
- Monitoring and alerting.

## Organization

- test-plan.md: test scenarios and acceptance criteria.
- scripts/: validation and recovery utilities.
- results/: sanitized experimental evidence.

## Safety

All disruptive tests require team approval.

Only one failure scenario may be tested at a time.

The infrastructure must return to a stable state
before starting another test.

Never delete existing application volumes.

Never commit database backups, passwords,
tokens or private application data.

## Status

Test preparation in progress.

Distributed application resilience has not
yet been validated.
