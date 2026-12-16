#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")/.."

umask 077

if [ -e .env.compose-final ] || [ -e .env.demo-bdia ]; then
    echo "Environment files already exist."
    echo "Aborting to protect existing credentials."
    exit 1
fi

cat > .env.compose-final <<EOF
MYSQL_DATABASE=real_estate_bdia
MYSQL_USER=realestate_bdia
MYSQL_PASSWORD=$(openssl rand -hex 24)
MYSQL_ROOT_PASSWORD=$(openssl rand -hex 24)
JWT_SECRET=$(openssl rand -hex 48)
EOF

printf 'DEMO_PASSWORD=Demo_%s!9\n' \
    "$(openssl rand -hex 12)" > .env.demo-bdia

echo "Environment files generated successfully."
