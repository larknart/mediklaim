#!/bin/sh
# Run pending Prisma migrations against DATABASE_URL.
set -e
cd /app/migrate
exec node node_modules/prisma/build/index.js migrate deploy "$@"
