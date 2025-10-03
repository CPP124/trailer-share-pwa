#!/usr/bin/env bash
set -e
echo "Setting up backend containers (Postgres, MinIO, Redis)..."
cd services/api && docker compose up -d
echo "Done. Now run: npm i && npm run prisma:migrate && npm run start:dev"
