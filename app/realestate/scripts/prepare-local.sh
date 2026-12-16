#!/usr/bin/env bash

set -euo pipefail

if ! docker network inspect \
    realestate-final-local-network >/dev/null 2>&1; then

    docker network create \
        --driver bridge \
        realestate-final-local-network
fi

docker volume create realestate-final-local-mysql
docker volume create realestate-final-local-uploads

echo "Local Docker resources ready."
