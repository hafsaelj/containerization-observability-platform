#!/usr/bin/env bash

set -euo pipefail

SERVER="${1:?Usage: mount-volume.sh SERVER [VOLUME] [MOUNT_POINT]}"
VOLUME="${2:-bdia-volume}"
MOUNT_POINT="${3:-/mnt/bdia-volume}"

if [ "$EUID" -ne 0 ]; then
    echo "ERROR: Run this script with sudo"
    exit 1
fi

if ! command -v mount.glusterfs >/dev/null; then
    echo "ERROR: GlusterFS client is not installed"
    exit 1
fi

echo "===== GLUSTERFS MOUNT ====="
echo "Server: $SERVER"
echo "Volume: $VOLUME"
echo "Mount point: $MOUNT_POINT"

mkdir -p "$MOUNT_POINT"

if mountpoint -q "$MOUNT_POINT"; then
    FS_TYPE=$(findmnt -n -o FSTYPE --mountpoint "$MOUNT_POINT")
    SOURCE=$(findmnt -n -o SOURCE --mountpoint "$MOUNT_POINT")

    if [ "$FS_TYPE" = "fuse.glusterfs" ] &&
       [ "$SOURCE" = "$SERVER:/$VOLUME" ]; then
        echo "SUCCESS: Requested volume already mounted"
        exit 0
    fi

    echo "ERROR: Mount point is already occupied"
    exit 1
fi

if [ -n "$(ls -A "$MOUNT_POINT")" ]; then
    echo "ERROR: Mount directory is not empty"
    exit 1
fi

echo "Checking server connectivity..."

if ! timeout 5 bash -c 'echo > /dev/tcp/$1/24007' _ "$SERVER"; then
    echo "ERROR: GlusterFS server is unreachable"
    exit 1
fi

mount -t glusterfs "$SERVER:/$VOLUME" "$MOUNT_POINT"

FS_TYPE=$(findmnt -n -o FSTYPE --mountpoint "$MOUNT_POINT")

if [ "$FS_TYPE" != "fuse.glusterfs" ]; then
    echo "ERROR: Unexpected filesystem"
    exit 1
fi

findmnt --mountpoint "$MOUNT_POINT"
df -hT "$MOUNT_POINT"

echo "SUCCESS: GlusterFS volume mounted"
