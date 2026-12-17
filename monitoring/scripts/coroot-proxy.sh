#!/bin/bash
set -euo pipefail

COROOT_IP=$(docker inspect bdia-coroot --format '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}')
TAILSCALE_IP=$(tailscale ip -4)

test -n "$COROOT_IP"
test -n "$TAILSCALE_IP"

exec /usr/bin/socat \
  TCP-LISTEN:8090,bind="$TAILSCALE_IP",reuseaddr,fork \
  TCP:"$COROOT_IP":8080
