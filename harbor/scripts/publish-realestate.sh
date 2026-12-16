#!/usr/bin/env bash

set -euo pipefail

REGISTRY="100.99.192.23"
PROJECT="bdia"
USERNAME='robot$bdia+publisher'
CA="/etc/docker/certs.d/$REGISTRY/ca.crt"

echo "===== REALESTATE HARBOR PUBLICATION ====="

if [[ "${1:-}" != "--authorized" ]]; then
    echo "FAIL: Explicit publication authorization required"
    exit 1
fi

for image in realestate-backend:v6 realestate-frontend:v1; do
    if ! docker image inspect "$image" >/dev/null 2>&1; then
        echo "FAIL: Missing image $image"
        exit 1
    fi

    echo "PASS: Local image $image available"
done

if [[ ! -r "$CA" ]]; then
    echo "FAIL: Harbor CA certificate unavailable"
    exit 1
fi

HTTP_CODE=$(curl -sS \
    --cacert "$CA" \
    --connect-timeout 5 \
    --max-time 15 \
    -o /dev/null \
    -w '%{http_code}' \
    "https://$REGISTRY/v2/")

case "$HTTP_CODE" in
    200|401)
        echo "PASS: Harbor reachable - HTTP $HTTP_CODE"
        ;;
    *)
        echo "FAIL: Unexpected HTTP status $HTTP_CODE"
        exit 1
        ;;
esac

docker login "$REGISTRY" --username "$USERNAME"

for image in realestate-backend:v6 realestate-frontend:v1; do
    target="$REGISTRY/$PROJECT/$image"

    docker tag "$image" "$target"
    docker push "$target"

    echo "PASS: Published $target"
done

echo "SUCCESS: Real Estate images published"
