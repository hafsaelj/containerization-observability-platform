#!/bin/bash
set -euo pipefail

for name in realestate coroot; do
    if ! /usr/sbin/nft list table inet "bdia_${name}" >/dev/null 2>&1; then
        /usr/sbin/nft -f "/etc/bdia/${name}-firewall.nft"
    fi
done

echo "SUCCESS: Real Estate and Coroot firewalls loaded"
