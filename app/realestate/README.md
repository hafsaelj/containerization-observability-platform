# Real Estate — BDIA Application

## Overview

Real Estate is the demonstration application used
to validate our containerization and observability
platform.

The original application is available at:
https://github.com/SoulaymaneBoulaich/PLATFORM

Our contribution focuses on containerization,
deployment, persistence, security improvements
and infrastructure integration.

## Architecture

- Frontend: React, Vite and Nginx
- Backend: Node.js and Express
- Database: MySQL 8.4
- Authentication: JWT
- Persistent storage: Docker volumes
- Distributed storage target: GlusterFS
- Private registry target: Harbor
- Orchestration target: Docker Swarm

## Validated local environment

- Frontend image: realestate-frontend:v1
- Backend image: realestate-backend:v6
- Database image: mysql:8.4
- Application port: 8081

## Local validation results

- 22 database tables
- 42 foreign keys
- 3 synthetic users
- 2 agent profiles
- 10 synthetic properties
- 30 property-image associations
- 3 physical demonstration images

Authentication, authorization, image uploads,
API access and frontend rendering were tested.

## Repository structure

- compose/: Docker Compose configurations
- docker/: Dockerfiles and Nginx configuration
- scripts/: environment and resource preparation
- tests/: authentication and demonstration data
- db/: locally supplied database schema

## Prerequisites

- Docker Engine
- Docker Compose plugin
- Python 3
- OpenSSL
- curl
- Authorized access to the original application
- Compatible application images
- Local database schema

## Fresh installation procedure

Run these commands from app/realestate.

Only use a fresh environment with unused volumes
and an available application port.

1. Generate environment files:

   bash scripts/generate-env.sh

2. Supply the authorized database schema at:

   db/schema-bdia-final.sql

3. Make the required application images available.

4. Validate the Compose configuration:

   docker compose --env-file .env.compose-final \
     -f compose/docker-compose.final.yml config --quiet

5. Start the application:

   docker compose --env-file .env.compose-final \
     -p realestate-final \
     -f compose/docker-compose.final.yml up -d --wait

6. Verify the API:

   curl http://127.0.0.1:8081/api/properties

## Local fallback

If automatic resource creation is blocked,
the local Compose variant can use pre-created
bridge networks and Docker volumes.

On a fresh environment:

   bash scripts/prepare-local.sh

   docker compose --env-file .env.compose-final \
     -p realestate-final-local \
     -f compose/docker-compose.local.yml create --pull never

   docker compose --env-file .env.compose-final \
     -p realestate-final-local \
     -f compose/docker-compose.local.yml start --wait

Do not reuse existing database volumes with
newly generated credentials.

## Demonstration data

Run only against an empty demonstration database:

   python3 tests/test-auth-final.py
   bash tests/upload-demo-images.sh
   python3 tests/seed-properties-final.py

Check each result before continuing.
Do not repeat the scripts after a partial failure
without checking the existing data.

All demonstration accounts and images are synthetic.

## Security

- Environment files are excluded from Git.
- Credentials are generated locally.
- The backend runs as a non-root user.
- Uploads are stored outside application images.
- Upload authentication and size limits are enabled.
- Original user data must not be redistributed.

This is an academic demonstration environment,
not a production security-certified application.

## Current limitations

The original application source and derived SQL
schema are not redistributed in this repository
pending permission from the original owner.

Dockerfiles are reference configurations requiring
the corresponding authorized source build contexts.

The local application has been validated.
Harbor publication, distributed storage, Swarm
deployment and distributed resilience tests
remain pending.

MySQL currently uses a single instance.
Database high availability is not implemented.
