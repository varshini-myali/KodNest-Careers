#!/usr/bin/env bash
# Reset local Docker stack (down + remove volumes + up)
cd "$(dirname "$0")/../.." && docker-compose -f docker-compose.local.yml down -v && docker-compose -f docker-compose.local.yml up -d
