#!/bin/sh
set -eu

export PGPASSWORD="$POSTGRES_PASSWORD"

if ! psql -h postgres -U "$POSTGRES_USER" -d "$POSTGRES_DB" -tAc \
  "SELECT 1 FROM pg_database WHERE datname = 'keycloak'" | grep -q 1; then
  psql -h postgres -U "$POSTGRES_USER" -d "$POSTGRES_DB" \
    -v kc_db=keycloak \
    -v pg_user="$POSTGRES_USER" <<'EOSQL'
CREATE DATABASE :"kc_db" OWNER :"pg_user";
EOSQL
fi
