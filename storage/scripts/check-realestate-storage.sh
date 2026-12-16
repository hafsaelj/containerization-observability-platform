#!/usr/bin/env bash

set -euo pipefail

MOUNT="/mnt/bdia-volume"
UPLOADS="$MOUNT/realestate/uploads"

echo "===== REALESTATE STORAGE CHECK ====="

if ! mountpoint -q "$MOUNT"; then
    echo "FAIL: GlusterFS is not mounted"
    exit 1
fi

FS_TYPE=$(findmnt -n -o FSTYPE --mountpoint "$MOUNT")

if [ "$FS_TYPE" != "fuse.glusterfs" ]; then
    echo "FAIL: Unexpected filesystem: $FS_TYPE"
    exit 1
fi

echo "PASS: GlusterFS filesystem detected"

if [ ! -d "$UPLOADS" ]; then
    echo "FAIL: Upload directory does not exist"
    exit 1
fi

echo "PASS: Upload directory exists"

stat -c 'Owner UID=%u GID=%g Permissions=%a' "$UPLOADS"

if [ "$EUID" -ne 0 ]; then
    echo "FAIL: Run with sudo to verify UID 1000"
    exit 1
fi

if ! timeout 10 setpriv \
    --reuid=1000 \
    --regid=1000 \
    --clear-groups \
    test -w "$UPLOADS"; then

    echo "FAIL: Upload directory is not writable by UID 1000"
    exit 1
fi

echo "PASS: Backend user has write permission"

echo "SUCCESS: Real Estate storage preflight passed"
