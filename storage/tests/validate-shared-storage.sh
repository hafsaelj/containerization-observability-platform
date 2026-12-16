#!/usr/bin/env bash

set -euo pipefail

MODE="${1:-}"
MOUNT_POINT="${MOUNT_POINT:-/mnt/bdia-volume}"

if ! mountpoint -q "$MOUNT_POINT"; then
    echo "ERROR: Volume is not mounted"
    exit 1
fi

FS_TYPE=$(findmnt -n -o FSTYPE --mountpoint "$MOUNT_POINT")

if [ "$FS_TYPE" != "fuse.glusterfs" ]; then
    echo "ERROR: Not a GlusterFS filesystem"
    exit 1
fi

case "$MODE" in

    write)
        TEST_FILE=$(mktemp "$MOUNT_POINT/bdia-shared-test.XXXXXX")

        printf 'BDIA shared storage test\nHost: %s\nDate: %s\n' \
            "$(hostname)" "$(date -Iseconds)" > "$TEST_FILE"

        chmod 644 "$TEST_FILE"
        sync -f "$TEST_FILE"

        echo "===== WRITE SUCCESS ====="
        cat "$TEST_FILE"
        echo "Filename: $(basename "$TEST_FILE")"
        sha256sum "$TEST_FILE"
        ;;

    read)
        FILE_NAME="${2:?Provide the test filename}"
        EXPECTED_HASH="${3:?Provide the expected SHA256}"

        if [[ "$FILE_NAME" != bdia-shared-test.* ||
              "$FILE_NAME" == */* ]]; then
            echo "ERROR: Invalid filename"
            exit 1
        fi

        TEST_FILE="$MOUNT_POINT/$FILE_NAME"

        if [ ! -f "$TEST_FILE" ]; then
            echo "ERROR: Shared file not found"
            exit 1
        fi

        cat "$TEST_FILE"

        ACTUAL_HASH=$(sha256sum "$TEST_FILE" | awk '{print $1}')

        echo "Expected: $EXPECTED_HASH"
        echo "Actual:   $ACTUAL_HASH"

        if [ "$ACTUAL_HASH" != "$EXPECTED_HASH" ]; then
            echo "ERROR: Checksum mismatch"
            exit 1
        fi

        echo "SUCCESS: Shared storage integrity verified"
        ;;

    *)
        echo "Usage:"
        echo "$0 write"
        echo "$0 read FILENAME SHA256"
        exit 1
        ;;

esac
