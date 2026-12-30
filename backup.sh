#!/bin/sh
set -eu
umask 077
cd "$(dirname "$0")"
mkdir -p backups

file="backups/simple-kanban-$(date +%F).dump"
docker compose -f compose.prod.yml exec -T postgres \
  pg_dump -U kanban_user -Fc simple-kanban > "$file.tmp"
mv "$file.tmp" "$file"
chown --reference=backups "$file"

find backups -name 'simple-kanban-*.dump' -mtime +14 -delete
