#!/bin/bash
set -e

echo "Deploying to Development Environment..."

cd "$(dirname "$0")/../../apps/sample-app"
source ../../environments/dev/config.env

VERSION_TAG=${DRONE_COMMIT_SHA:0:8}
if [ -z "$VERSION_TAG" ]; then
  VERSION_TAG=$(date +%Y%m%d%H%M%S)
fi

# Preserve the currently deployed image as "dev-previous" before overwriting it
if docker image inspect sample-app:dev > /dev/null 2>&1; then
  echo "Preserving current dev image as sample-app:dev-previous"
  docker tag sample-app:dev sample-app:dev-previous
fi

# Build the new image and tag it both with the version and the environment tag
docker build --build-arg APP_VERSION="$VERSION_TAG" -t sample-app:dev-"$VERSION_TAG" .
docker tag sample-app:dev-"$VERSION_TAG" sample-app:dev

docker stop sample-app-dev || true
docker rm sample-app-dev || true
docker run -d --name sample-app-dev \
  -p $PORT:3000 \
  -e NODE_ENV=$NODE_ENV \
  -e PORT=3000 \
  -e APP_VERSION="$VERSION_TAG" \
  -e DATABASE_URL="$DATABASE_URL" \
  -e API_BASE_URL="$API_BASE_URL" \
  -e LOG_LEVEL="$LOG_LEVEL" \
  -e REDIS_URL="$REDIS_URL" \
  sample-app:dev

echo "Development deployment completed successfully! Version: $VERSION_TAG"
