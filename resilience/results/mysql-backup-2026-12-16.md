# MySQL Backup Validation

Date: 2026-12-16
Responsible: Safa
Node: manager1

## Database

- MySQL version: 8.4.13.
- Database: real_estate_bdia.
- Storage engine: InnoDB.
- Tables: 22.
- Data directory size: 213 MiB.

## Backup results

- Execution time: 18:27:05 UTC.
- Logical backup: PASS.
- Compressed backup size: 5194 bytes.
- Gzip integrity: PASS.
- SHA256 verification: PASS.
- Directory permissions: 700.
- File permissions: 600.
- Backup location: ~/bdia-backups/mysql/
- Backup stored outside Git.

## Application validation

- Frontend: HTTP 200.
- Properties API: HTTP 200.
- All three application containers healthy.
- Application remained running during backup.

## Final resources

- Available RAM: 932 MiB.
- Available disk: 12 GiB.
- Swap usage: 56 MiB.

## Remaining work

- Isolated MySQL restoration.
- Schema and data integrity comparison.
- Off-host encrypted backup storage.
- Distributed MySQL backup adaptation.
- Separate backup of application uploads.

Local backup validated.
Database recoverability not yet validated.
