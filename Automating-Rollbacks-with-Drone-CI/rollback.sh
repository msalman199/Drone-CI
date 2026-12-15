#!/bin/bash
set -e
APP_NAME="sample-rollback-app"

echo "Starting rollback procedure..."
docker stop ${APP_NAME}-current 2>/dev/null || true
docker rm ${APP_NAME}-current 2>/dev/null || true

if docker images ${APP_NAME}:stable -q | grep -q .; then
  echo "Rolling back to stable version..."
  docker run -d \
    --name ${APP_NAME}-current \
    -p 8081:3000 \
    -e APP_VERSION=stable \
    ${APP_NAME}:stable

  sleep 5

  if curl -f http://localhost:8081/health > /dev/null 2>&1; then
    echo "Rollback successful!"
    exit 0
  else
    echo "Rollback failed - health check failed"
    exit 1
  fi
else
  echo "No stable version found for rollback"
  exit 1
fi
