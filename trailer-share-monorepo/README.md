# Trailer Share Monorepo (MVP)

This repository contains a **mobile app (Flutter)**, a **backend API (NestJS + Prisma + PostgreSQL)**,
and a **web admin (Next.js)** for a car-trailer sharing platform with AR preview and e-sign.

## Structure
```
apps/
  mobile/        # Flutter iOS/Android client with AR (ARKit/ARCore via ar_flutter_plugin)
  admin/         # Next.js admin panel
services/
  api/           # NestJS API + Prisma + PostgreSQL + Redis
openapi/         # OpenAPI spec shared between clients
docs/            # Architecture and product docs
scripts/         # Setup scripts and helpers
```

## Quick start (dev)
1) Install **Flutter**, **Node 20+**, **Docker**.
2) Backend: `cd services/api && cp .env.example .env && docker compose up -d && npm i && npm run prisma:migrate && npm run start:dev`
3) Mobile: `cd apps/mobile && flutter pub get && flutter run`
4) Admin: `cd apps/admin && npm i && npm run dev`

> AR requires real device support (ARKit on iOS, ARCore on Android). Use release build on a device.
