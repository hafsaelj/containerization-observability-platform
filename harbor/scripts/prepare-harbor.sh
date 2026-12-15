#!/usr/bin/env bash

set -euo pipefail
umask 077

HARBOR_VERSION="${1:-v2.15.5}"
INSTALL_DIR="/opt/harbor/installer"
CERT_DIR="/opt/harbor/certs"
DATA_DIR="/data/harbor"

if [[ "$EUID" -ne 0 ]]; then
    echo "ERROR: Run this script with sudo."
    exit 1
fi

echo "=== Checking prerequisites ==="

for cmd in docker curl tar openssl; do
    command -v "$cmd" >/dev/null
done

docker compose version

echo "=== Checking certificates ==="

for file in ca.crt harbor.crt harbor.key; do
    test -s "$CERT_DIR/$file"
done

openssl verify \
    -CAfile "$CERT_DIR/ca.crt" \
    -purpose sslserver \
    -verify_ip 100.99.192.23 \
    "$CERT_DIR/harbor.crt"

echo "=== Creating directories ==="

mkdir -p "$INSTALL_DIR" "$DATA_DIR"

if [[ -e "$INSTALL_DIR/harbor" ]]; then
    echo "ERROR: Harbor installer already exists."
    exit 1
fi

cd "$INSTALL_DIR"

ARCHIVE="harbor-online-installer-${HARBOR_VERSION}.tgz"
URL="https://github.com/goharbor/harbor/releases/download/${HARBOR_VERSION}/${ARCHIVE}"

echo "=== Downloading Harbor ==="

curl --fail --location --retry 3 \
    "$URL" -o "$ARCHIVE"

echo "=== Download completed ==="
echo "Archive: $INSTALL_DIR/$ARCHIVE"
echo "Verify the official release signature before extraction."
echo "Harbor has not been installed or started."
