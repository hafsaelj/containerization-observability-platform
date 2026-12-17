# RT10 — MySQL Backup and Restore Validation

## 1. Environment

- Node: Manager1
- Application: Real Estate
- Database: real_estate_bdia
- MySQL version: 8.4.13
- Backup date: 2026-12-16
- Restore date: 2026-12-17

## 2. Objective

Validate that the MySQL logical backup can be restored
into an isolated environment without modifying the
original application database.

## 3. Backup validation

- Backup format: compressed SQL dump (gzip)
- Backup size: 5194 bytes
- Uncompressed size: 38189 bytes
- SHA256 verification: PASS
- Gzip integrity verification: PASS
- Backup file permissions: 600

## 4. Restore environment

- Container: bdia-mysql-restore-test
- Volume: bdia-mysql-restore-data
- Network mode: none
- Memory limit: 512 MiB
- CPU limit: 0.75
- MySQL image: identical to the original container
- Initial database table count: 0

The restore environment used an independent Docker
volume and had no external network connectivity.

## 5. Restoration results

| Metric | Result |
|---|---|
| SQL import duration | 5569 ms |
| Restored tables | 22/22 |
| Total row count | 55 |
| Table comparison | PASS |
| Column comparison | PASS |
| Index comparison | PASS |
| Constraint comparison | PASS |
| Foreign key column comparison | PASS |
| Exact row counts | 22/22 matching |
| MySQL table checksums | 22/22 matching |
| Detected differences | 0 |
| OOM termination | None observed |

## 6. Restored data counts

| Table | Original | Restored |
|---|---:|---:|
| agents | 2 | 2 |
| notifications | 10 | 10 |
| properties | 10 | 10 |
| property_images | 30 | 30 |
| users | 3 | 3 |
| Other 17 tables | 0 | 0 |
| Total | 55 | 55 |

## 7. Application availability

| Check | Before import | After import | After cleanup |
|---|---:|---:|---:|
| Frontend HTTP status | 200 | 200 | 200 |
| Properties API status | 200 | 200 | 200 |
| Frontend latency (ms) | 4.972 | 6.563 | 3.630 |
| API latency (ms) | 7.507 | 6.572 | 7.322 |

No application interruption was observed during
the sampled health checks.

## 8. Resource measurements

- Restore container memory after comparison: 196.1 MiB
- Available host memory before cleanup: 794 MiB
- Available host memory after cleanup: 986 MiB
- Increase in available memory: 192 MiB
- Swap usage after cleanup: 0 bytes

## 9. Issues encountered

### MySQL initialization delay

The first connection attempt occurred before MySQL
was ready and returned ERROR 2002.

Resolution: inspect startup logs, confirm initialization
completion and verify authenticated SQL connectivity.

### SHA256 relative path

The checksum manifest contained a relative filename.
Verification failed when executed from another directory.

Resolution: execute sha256sum from the backup directory.

## 10. Cleanup

- Temporary MySQL container stopped with exit code 0.
- Temporary container removed successfully.
- Temporary volume removed successfully.
- Temporary credential file removal command executed.
- Original backup preserved.
- SHA256 and gzip verified again after cleanup.
- Comparison evidence retained in private storage.
- Original application health checks passed.

## 11. Limitations

- The measured import duration is not a complete RTO.
- The test used a small demonstration database.
- MySQL checksums are not cryptographic guarantees.
- The original database remained live during comparison.
- Availability was sampled, not continuously monitored.
- Backup storage is local and not encrypted.
- Off-host backup and automated scheduling are pending.
- Uploaded application files were not restored.
- Distributed Swarm database recovery remains untested.

## 12. Conclusion

RT10 isolated MySQL backup and restore test: PASS.

All 22 tables were restored successfully.
All checked schema attributes, exact row counts
and table checksums matched the original database.

The original application passed health checks
before and after restoration and cleanup.
