# Architecture (MVP)

- Mobile: Flutter (Navigator 2.0, Riverpod, ar_flutter_plugin), modules: auth, booking, AR, inspections, payments (SBP link/QR), documents (PDF view), push notifications.
- API: NestJS + Prisma (PostgreSQL), Redis (queues), MinIO (S3) for media, OpenAPI (swagger).
- Admin: Next.js, tables for users, trailers, bookings, inspections, documents.
- Security: JWT/refresh, passwordless (SMS/email) optional, signed URLs for S3, role-based access (user/support/tech/finance/admin).
