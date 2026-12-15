#!/bin/bash
set -e

echo "Deploying to Staging Environment..."

cd "$(dirname "$0")/../../apps/sample-app"
source ../../environments/staging/config.env

VERSION_TAG=${DRONE_COMMIT_SHA:0:8}
if [ -z "$VERSION_TAG" ]; then
  VERSION_TAG=$(date +%Y%m%d%H%M%S)
fi

# Preserve the currently deployed image as "staging-previous" before overwriting it
if docker image inspect sample-app:staging > /staging/null 2>&1; then
  echo "Preserving current staging image as sample-app:staging-previous"
  docker tag sample-app:staging sample-app:staging-previous
fi

# Build the new image and tag it both with the version and the environment tag
docker build --build-arg APP_VERSION="$VERSION_TAG" -t sample-app:staging-"$VERSION_TAG" .
docker tag sample-app:staging-"$VERSION_TAG" sample-app:staging

docker stop sample-app-staging || true
docker rm sample-app-staging || true
docker run -d --name sample-app-staging \
  -p $PORT:3000 \
  -e NODE_ENV=$NODE_ENV \
  -e PORT=3000 \
  -e APP_VERSION="$VERSION_TAG" \
  -e DATABASE_URL="$DATABASE_URL" \
  -e API_BASE_URL="$API_BASE_URL" \
  -e LOG_LEVEL="$LOG_LEVEL" \
  -e REDIS_URL="$REDIS_URL" \
  sample-app:staging

echo "Staging deployment completed successfully! Version: $VERSION_TAG"
