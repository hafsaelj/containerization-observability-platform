#!/usr/bin/env bash

set -euo pipefail

echo "========================================"
echo "       BDIA - CLUSTER HEALTH CHECK"
echo "========================================"

echo
echo "=== DATE ==="
date

echo
echo "=== HOSTNAME ==="
hostname

echo
echo "=== DOCKER STATUS ==="
systemctl is-active docker

echo
echo "=== TAILSCALE STATUS ==="
systemctl is-active tailscaled

echo
echo "=== TAILSCALE IP ==="
tailscale ip -4

echo
echo "=== SWARM STATUS ==="
docker info --format \
  'State: {{.Swarm.LocalNodeState}}'

echo
echo "=== SWARM NODES ==="
if ! timeout 15s docker node ls; then
    echo "WARNING: Check manager quorum."
    exit 1
fi

echo
echo "=== DOCKER NETWORKS ==="
docker network ls

echo
echo "=== OVERLAY NETWORK ==="
docker network inspect bdia-network \
  --format 'Driver={{.Driver}} Scope={{.Scope}} Attachable={{.Attachable}}'

echo
echo "=== SWARM SERVICES ==="
docker service ls

echo
echo "=== AVAILABLE MEMORY ==="
free -h

echo
echo "=== DISK SPACE ==="
df -h /

echo
echo "========================================"
echo "       VERIFICATION COMPLETED"
echo "========================================"
