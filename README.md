KodNest Careers Monorepo (Scaffold)
===================================

This repository is a local-first, modular monolith + worker architecture for KodNest Careers.

Getting Started (Local, WIP)
----------------------------

1. Install core tooling:
   - pnpm
   - Docker and Docker Compose

2. Install dependencies (once packages are defined):
   - `pnpm install`

3. Start local infrastructure (Postgres, Redis, Mailpit):
   - `docker compose -f docker-compose.local.yml up -d`

4. Run apps (after implementation is added):
   - `pnpm dev`

Structure Overview
------------------

- `apps/web` – Next.js web app (auth, dashboard, APIs).
- `apps/worker` – Background worker for queues, jobs, schedulers.
- `packages/db` – Database client, schema, repositories.
- `packages/modules` – Domain modules (auth-profile, job-tracker, readiness, resume, notifications, analytics).
- `packages/ai-gateway` – AI provider routing and prompt handling.
- `packages/events` – Event types, outbox, publishers.
- `packages/shared` – Shared types, errors, logger, utils, validators.
- `packages/config` – Environment, feature flags, security helpers.
- `infra` – Docker and local infra scripts.
- `docs` – PRDs, architecture, runbooks, testing.

This is scaffold only; business logic will be implemented later.

