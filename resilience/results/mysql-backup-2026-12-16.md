# MySQL Backup Validation

Date: 2026-12-16
Responsible: Safa
Node: manager1

## Initial state

- MySQL 8.4.13.
- Database: real_estate_bdia.
- 22 InnoDB tables.
- MySQL container healthy.
- MySQL data directory: 213 MiB.
- Available RAM: 951 MiB.
- Available disk: 12 GiB.

## Backup results

Execution started: 18:27:05 UTC.

| Check | Result |
|---|---|
| Logical SQL export | PASS |
| Gzip compression | PASS |
| Gzip integrity | PASS |
| SHA256 verification | PASS |
| Private directory permissions | PASS |
| Private file permissions | PASS |

Compressed backup size: 5194 bytes.

Checksum file size: 107 bytes.

Backup files are stored outside Git.

## Application after backup

Verification time: 18:27:20 UTC.

| Endpoint | HTTP | Response time |
|---|---|---|
| Frontend | 200 | 5.215 ms |
| Properties API | 200 | 5.377 ms |

All three application containers remained healthy.

These response times are individual measurements,
not performance benchmark results.

## Final resources

- Available RAM: 932 MiB.
- Swap usage: 56 MiB.
- Available disk: 12 GiB.
- Root filesystem usage: 47%.

## Conclusion

Local MySQL logical backup completed successfully
without stopping the application.

Backup integrity checks passed.

Database recoverability remains unverified
until an isolated restoration is completed.

No active database volume was modified or deleted.
