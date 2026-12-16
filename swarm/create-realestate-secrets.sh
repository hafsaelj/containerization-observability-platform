#!/usr/bin/env bash

set -euo pipefail

echo "===== REALESTATE SWARM SECRETS ====="

if ! docker node ls >/dev/null 2>&1; then
    echo "FAIL: Swarm quorum unavailable"
    exit 1
fi

command -v openssl >/dev/null

create_secret() {
    local name="$1"
    local size="$2"

    if docker secret inspect "$name" >/dev/null 2>&1; then
        echo "SKIP: $name already exists"
    else
        openssl rand -hex "$size" | tr -d '\n' |
            docker secret create "$name" - >/dev/null

        echo "PASS: $name created"
    fi
}

create_secret realestate_db_password 24
create_secret realestate_db_root_password 32
create_secret realestate_jwt_secret 48

echo "SUCCESS: Required secrets available"
