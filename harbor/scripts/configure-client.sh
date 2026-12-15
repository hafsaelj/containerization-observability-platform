#!/usr/bin/env bash

set -euo pipefail

REGISTRY="${1:?Usage: $0 REGISTRY CA_CERT}"
CA_CERT="${2:?CA certificate required}"

if [[ "$EUID" -ne 0 ]]; then
    echo "ERROR: Run this script with sudo."
    exit 1
fi

if [[ ! -f "$CA_CERT" ]]; then
    echo "ERROR: CA certificate not found."
    exit 1
fi

openssl x509 -in "$CA_CERT" -noout -checkend 0

DEST="/etc/docker/certs.d/${REGISTRY}"

mkdir -p "$DEST"

install -m 644 "$CA_CERT" "$DEST/ca.crt"

echo "=== Docker registry CA installed ==="
echo "Registry: $REGISTRY"
echo "Certificate: $DEST/ca.crt"

echo "Test Docker login before considering a restart."
