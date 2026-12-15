#!/usr/bin/env bash

set -euo pipefail

MOUNT_POINT="/mnt/bdia-volume"

echo "===== GLUSTERFS VALIDATION ====="

echo "1. Checking mount point"

if ! mountpoint -q "$MOUNT_POINT"; then
    echo "ERROR: GlusterFS volume is not mounted"
    exit 1
fi

FS_TYPE=$(findmnt -n -o FSTYPE --mountpoint "$MOUNT_POINT")

if [ "$FS_TYPE" != "fuse.glusterfs" ]; then
    echo "ERROR: Unexpected filesystem: $FS_TYPE"
    exit 1
fi

echo "SUCCESS: GlusterFS volume mounted"

echo "2. Checking storage capacity"
df -hT "$MOUNT_POINT"

echo "3. Testing write and read operations"

TEST_FILE=$(mktemp "$MOUNT_POINT/bdia-test.XXXXXX")
TEST_CONTENT="BDIA GlusterFS test - $(hostname) - $(date -Iseconds)"

printf '%s\n' "$TEST_CONTENT" > "$TEST_FILE"

if [ "$(cat "$TEST_FILE")" != "$TEST_CONTENT" ]; then
    echo "ERROR: Data verification failed"
    exit 1
fi

echo "SUCCESS: Write and read operations"

echo "4. Computing file checksum"
sha256sum "$TEST_FILE"

echo "Test file: $TEST_FILE"
echo "===== LOCAL VALIDATION SUCCESS ====="
