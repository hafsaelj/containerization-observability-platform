# MySQL Backup and Recovery Strategy

## 1. Database architecture

- MySQL version: 8.4.13.
- Database: real_estate_bdia.
- Storage engine: InnoDB.
- Number of tables: 22.
- Local database storage: Docker named volume.
- Distributed target: MySQL pinned to Worker2.
- Database replication: not configured.

## 2. Backup strategy

Logical backups are generated using mysqldump.

The backup includes database schema, data,
routines, triggers and events.

The single-transaction option provides a
consistent snapshot of InnoDB tables,
provided no concurrent schema changes occur.

Backups are compressed using gzip and
verified using SHA256 checksums.

## 3. Backup security

- Backups are stored outside the Git repository.
- Backup directories use permissions 700.
- Backup files use permissions 600.
- Database passwords are not printed.
- Database backups must never be committed.
- Backups are not encrypted at this stage.

## 4. Backup execution

Run:

    bash resilience/scripts/backup-mysql.sh

Current backup location:

    ~/bdia-backups/mysql/

The current script targets the local
Real Estate MySQL container on Manager1.

The script must be adapted to the distributed
MySQL service and Docker Secrets before
production-style use on Worker2.

## 5. Recovery strategy

Restore the backup into an isolated MySQL
container using a separate Docker volume.

Verify the database schema, table counts
and selected application data.

Never restore over the active database.

## 6. Limitations

- MySQL remains a single point of failure.
- Backups are currently stored on one machine.
- Off-host backup storage is not configured.
- Automated backup scheduling is not configured.
- Backup retention policy is not implemented.
- Database restoration is not yet validated.
- Application uploads require a separate backup.
- Recovery time and recovery point objectives
  have not yet been measured.

## 7. Status

Local logical backup: validated.

Isolated database recovery: pending.

Distributed database backup: pending.
