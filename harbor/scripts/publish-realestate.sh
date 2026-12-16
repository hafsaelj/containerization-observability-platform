#!/usr/bin/env bash

set -euo pipefail

REGISTRY="100.99.192.23"
PROJECT="bdia"

if [ "${1:-}" != "--authorized" ]; then
    echo "Publication requires confirmed redistribution permission."
    exit 1
fi

echo "===== REALESTATE HARBOR PUBLICATION ====="

docker image inspect realestate-backend:v6 >/dev/null
docker image inspect realestate-frontend:v1 >/dev/null

echo "PASS: Local images available"

curl --silent --show-error \
    --connect-timeout 5 \
    --max-time 10 \
    "https://$REGISTRY/v2/" \
    -o /dev/null

echo "PASS: Registry reachable over HTTPS"

docker login "$REGISTRY"

docker tag realestate-backend:v6 \
    "$REGISTRY/$PROJECT/realestate-backend:v6"

docker tag realestate-frontend:v1 \
    "$REGISTRY/$PROJECT/realestate-frontend:v1"

docker push "$REGISTRY/$PROJECT/realestate-backend:v6"

docker push "$REGISTRY/$PROJECT/realestate-frontend:v1"

echo "SUCCESS: Real Estate images published"
