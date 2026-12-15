#!/usr/bin/env bash

set -euo pipefail
umask 077

HARBOR_IP="${1:?Usage: $0 HARBOR_IP}"
CERT_DIR="${2:-/opt/harbor/certs}"

mkdir -p "$CERT_DIR"
cd "$CERT_DIR"

# Prevent accidental certificate replacement
for file in ca.key ca.crt harbor.key harbor.crt; do
    if [[ -e "$file" ]]; then
        echo "ERROR: $file already exists."
        exit 1
    fi
done

echo "=== Generating Certificate Authority ==="

openssl genrsa -out ca.key 4096

openssl req -x509 -new -sha256 \
    -days 3650 \
    -key ca.key \
    -out ca.crt \
    -subj "/CN=BDIA Harbor CA" \
    -addext "basicConstraints=critical,CA:TRUE" \
    -addext "keyUsage=critical,keyCertSign,cRLSign"

echo "=== Generating Harbor private key ==="

openssl genrsa -out harbor.key 2048

echo "=== Generating certificate request ==="

openssl req -new \
    -key harbor.key \
    -out harbor.csr \
    -subj "/CN=${HARBOR_IP}"

echo "=== Configuring certificate extensions ==="

cat > harbor.ext <<EXT
basicConstraints=critical,CA:FALSE
keyUsage=critical,digitalSignature,keyEncipherment
extendedKeyUsage=serverAuth
subjectAltName=IP:${HARBOR_IP}
EXT

echo "=== Signing Harbor certificate ==="

openssl x509 -req \
    -in harbor.csr \
    -CA ca.crt \
    -CAkey ca.key \
    -CAcreateserial \
    -out harbor.crt \
    -days 365 \
    -sha256 \
    -extfile harbor.ext

chmod 600 ca.key harbor.key
chmod 644 ca.crt harbor.crt

echo "=== Verifying certificate ==="

openssl verify \
    -CAfile ca.crt \
    -purpose sslserver \
    -verify_ip "$HARBOR_IP" \
    harbor.crt

echo "=== Certificate generation completed ==="
echo "Certificate directory: $CERT_DIR"
