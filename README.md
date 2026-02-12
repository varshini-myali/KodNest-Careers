# KodNest Careers

Modular monolith + worker architecture for the KodNest Careers platform.

## Quick Local Setup

### Prerequisites

- Node.js >= 20
- pnpm 9+
- Docker & Docker Compose

### Steps

1. Clone and install dependencies:
   ```bash
   pnpm install
   ```

2. Start local infrastructure (Postgres, Redis, Mailpit):
   ```bash
   pnpm docker:up
   ```

3. Copy environment:
   ```bash
   cp .env.example .env
   ```

4. Run database migrations:
   ```bash
   pnpm db:migrate
   ```

5. Start development:
   ```bash
   pnpm dev
   ```

### Infra Scripts

- `./infra/scripts/up-local.sh` - Start local Docker stack
- `./infra/scripts/down-local.sh` - Stop local Docker stack
- `./infra/scripts/reset-local.sh` - Reset local data

## Project Structure

- `apps/web` - Next.js web app
- `apps/worker` - Background job worker
- `packages/db` - Prisma schema and client
- `packages/modules/*` - Domain modules
- `packages/ai-gateway` - AI provider abstraction
- `packages/events` - Event outbox and publishers
- `packages/shared` - Shared types, utils, validators
- `packages/config` - Env, feature flags, security
