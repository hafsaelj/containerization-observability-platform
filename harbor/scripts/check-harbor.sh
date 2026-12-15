#!/usr/bin/env bash

set -euo pipefail

HARBOR_HOST="${1:?Usage: $0 HARBOR_HOST CA_CERT}"
CA_CERT="${2:?CA certificate required}"

echo "=== Checking Harbor HTTPS and API ==="

curl --fail --silent --show-error \
    --connect-timeout 10 \
    --max-time 30 \
    --cacert "$CA_CERT" \
    "https://${HARBOR_HOST}/api/v2.0/ping"

echo
echo "=== Checking Harbor health ==="

curl --fail --silent --show-error \
    --connect-timeout 10 \
    --max-time 30 \
    --cacert "$CA_CERT" \
    "https://${HARBOR_HOST}/api/v2.0/health"

echo
