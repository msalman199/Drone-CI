#!/bin/bash
set -e
APP_NAME="sample-rollback-app"
VERSION=${1:-"latest"}

echo "Deploying ${APP_NAME} version ${VERSION}..."
docker build -t ${APP_NAME}:${VERSION} .

docker stop ${APP_NAME}-current 2>/dev/null || true
docker rm ${APP_NAME}-current 2>/dev/null || true

docker run -d \
  --name ${APP_NAME}-current \
  -p 8081:3000 \
  -e APP_VERSION=${VERSION} \
  ${APP_NAME}:${VERSION}

sleep 5

if curl -f http://localhost:8081/health > /dev/null 2>&1; then
  echo "Deployment successful!"
  docker tag ${APP_NAME}:${VERSION} ${APP_NAME}:stable
  exit 0
else
  echo "Deployment failed - health check failed"
  exit 1
fi
