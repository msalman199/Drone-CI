#!/bin/bash
set -e

echo "Rolling back Development environment..."

cd "$(dirname "$0")/../../apps/sample-app"
source ../../environments/dev/config.env

if ! docker image inspect sample-app:dev-previous > /dev/null 2>&1; then
  echo "No previous version available for rollback. Deploy at least twice before rolling back."
  exit 1
fi

docker stop sample-app-dev || true
docker rm sample-app-dev || true

# Restore the previous image as the active one
docker tag sample-app:dev-previous sample-app:dev

ROLLBACK_VERSION=$(docker inspect --format='{{ index .Config.Env }}' sample-app:dev-previous 2>/dev/null | grep -oE 'APP_VERSION=[^ ]*' | cut -d'=' -f2)
if [ -z "$ROLLBACK_VERSION" ]; then
  ROLLBACK_VERSION="previous"
fi

docker run -d --name sample-app-dev \
  -p $PORT:3000 \
  -e NODE_ENV=$NODE_ENV \
  -e PORT=3000 \
  -e APP_VERSION="$ROLLBACK_VERSION" \
  -e DATABASE_URL="$DATABASE_URL" \
  -e API_BASE_URL="$API_BASE_URL" \
  -e LOG_LEVEL="$LOG_LEVEL" \
  -e REDIS_URL="$REDIS_URL" \
  sample-app:dev

echo "Development rollback completed successfully! Restored version: $ROLLBACK_VERSION"
