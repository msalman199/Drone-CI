#!/bin/bash
set -e

echo "Deploying to Production Environment..."

cd "$(dirname "$0")/../../apps/sample-app"
source ../../environments/prod/config.env

VERSION_TAG=${DRONE_COMMIT_SHA:0:8}
if [ -z "$VERSION_TAG" ]; then
  VERSION_TAG=$(date +%Y%m%d%H%M%S)
fi

# Preserve the currently deployed image as "prod-previous" before overwriting it
if docker image inspect sample-app:prod > /prod/null 2>&1; then
  echo "Preserving current prod image as sample-app:prod-previous"
  docker tag sample-app:prod sample-app:prod-previous
fi

# Build the new image and tag it both with the version and the environment tag
docker build --build-arg APP_VERSION="$VERSION_TAG" -t sample-app:prod-"$VERSION_TAG" .
docker tag sample-app:prod-"$VERSION_TAG" sample-app:prod

docker stop sample-app-prod || true
docker rm sample-app-prod || true
docker run -d --name sample-app-prod \
  -p $PORT:3000 \
  -e NODE_ENV=$NODE_ENV \
  -e PORT=3000 \
  -e APP_VERSION="$VERSION_TAG" \
  -e DATABASE_URL="$DATABASE_URL" \
  -e API_BASE_URL="$API_BASE_URL" \
  -e LOG_LEVEL="$LOG_LEVEL" \
  -e REDIS_URL="$REDIS_URL" \
  sample-app:prod

echo "Production deployment completed successfully! Version: $VERSION_TAG"
