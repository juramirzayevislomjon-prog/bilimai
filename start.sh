#!/bin/sh
# BILIM AI - bir buyruq bilan ishga tushirish (macOS / Linux)
set -e
cd "$(dirname "$0")"

if ! docker info >/dev/null 2>&1; then
  echo "XATO: Docker ishlamayapti. Docker Desktop'ni oching va qayta urinib ko'ring."
  exit 1
fi

[ -f .env ] || { cp .env.example .env; echo ".env yaratildi (.env.example dan)."; }

docker compose up -d --build

echo "API tayyor bo'lishini kutyapman..."
i=0
until curl -fsS http://localhost:${API_PORT:-8000}/api/health/ >/dev/null 2>&1; do
  i=$((i+1)); [ $i -gt 90 ] && { echo "API 3 daqiqada javob bermadi. Tekshiring: docker compose logs api"; exit 1; }
  sleep 2
done

# Data from the repository (data/backup.sql): import once
if [ -f data/backup.sql ] && [ ! -f data/.restored ]; then
  echo "Importing project data (database + files)..."
  docker compose exec -T db psql -q -v ON_ERROR_STOP=1 -U bilimai bilimai < data/backup.sql >/dev/null
  if [ -d data/media ]; then
    docker compose cp data/media/. api:/app/media >/dev/null
    docker compose exec -T -u root api chown -R app:app /app/media
  fi
  touch data/.restored
  echo "Data imported."
fi

echo ""
echo "TAYYOR!  Sayt:  http://localhost:${WEB_PORT:-3000}"
echo "         Login: teacher / student / parent   Parol: Demo12345!"
