#!/bin/sh
# BILIM AI - save the current database and uploaded files into ./data (run before git push).
# On a fresh machine, start.sh / start.bat imports this data once.
set -e
cd "$(dirname "$0")"

rm -rf data && mkdir -p data
docker compose exec -T db pg_dump -U bilimai --clean --if-exists bilimai > data/backup.sql
docker compose cp api:/app/media data/media >/dev/null 2>&1
# this machine already has this data: never re-import it here
touch data/.restored
echo "Exported: $(wc -l < data/backup.sql | tr -d ' ') SQL lines, $(find data/media -type f | wc -l | tr -d ' ') files in ./data"
