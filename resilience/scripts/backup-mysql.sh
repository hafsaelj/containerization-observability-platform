#!/usr/bin/env bash

set -euo pipefail
umask 077

CONTAINER="realestate-final-local-mysql-1"
DATABASE="real_estate_bdia"
BACKUP_DIR="$HOME/bdia-backups/mysql"
TIMESTAMP=$(date -u +%Y%m%dT%H%M%SZ)

echo "===== MYSQL BACKUP ====="
date -Iseconds

mkdir -p "$BACKUP_DIR"
chmod 700 "$BACKUP_DIR"

sudo -v

STATUS=$(sudo docker inspect \
    --format '{{.State.Status}}' "$CONTAINER")

if [[ "$STATUS" != "running" ]]; then
    echo "ERROR: MySQL container is not running"
    exit 1
fi

WORK_DIR=$(mktemp -d \
    "$BACKUP_DIR/${DATABASE}-${TIMESTAMP}.XXXXXX")

trap 'rm -rf -- "$WORK_DIR"' EXIT

BACKUP_NAME="${DATABASE}-${TIMESTAMP}.sql.gz"
BACKUP_FILE="$WORK_DIR/$BACKUP_NAME"

echo "Container: $CONTAINER"
echo "Database: $DATABASE"
echo "Starting logical backup..."

sudo docker exec "$CONTAINER" sh -ec '
    test -n "${MYSQL_ROOT_PASSWORD:-}"

    export MYSQL_PWD="$MYSQL_ROOT_PASSWORD"

    exec mysqldump \
        --user=root \
        --single-transaction \
        --quick \
        --no-tablespaces \
        --routines \
        --triggers \
        --events \
        --set-gtid-purged=OFF \
        --hex-blob \
        "$1"
' sh "$DATABASE" | gzip -6 > "$BACKUP_FILE"

test -s "$BACKUP_FILE"

echo "Checking compressed backup..."
gzip -t "$BACKUP_FILE"

echo "Generating SHA256 checksum..."

(
    cd "$WORK_DIR"
    sha256sum "$BACKUP_NAME" > "$BACKUP_NAME.sha256"
    sha256sum -c "$BACKUP_NAME.sha256"
)

chmod 600 "$BACKUP_FILE" "$BACKUP_FILE.sha256"

trap - EXIT

echo "===== BACKUP SUMMARY ====="
echo "Database: $DATABASE"
echo "Backup: $BACKUP_FILE"

du -h "$BACKUP_FILE"

echo "Compression integrity: PASS"
echo "SHA256 verification: PASS"
echo "RESULT: BACKUP SUCCESS"
