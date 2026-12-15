#!/bin/bash
set -e

ENVIRONMENT_NAME=$1
FORCE_FAILURE=${2:-false}

echo "=== Simulating Drone CI Pipeline: $ENVIRONMENT_NAME ==="

echo "Stage 1: Build and Test"
cd apps/sample-app
npm install > /dev/null 2>&1
npm test
echo "Build and test stage completed"
cd ../..
echo ""

echo "Stage 2: Security Scan"
sleep 1
echo "Security scan completed"
echo ""

echo "Stage 3: Deploy to $ENVIRONMENT_NAME"
./environments/$ENVIRONMENT_NAME/deploy.sh
sleep 8
echo ""

echo "Stage 4: Post-deployment Tests"
if [ "$FORCE_FAILURE" = "true" ]; then
  echo "Simulating a failed health check for this run..."
  DEPLOY_OK=false
else
  if ./environments/$ENVIRONMENT_NAME/health-check.sh; then
    DEPLOY_OK=true
  else
    DEPLOY_OK=false
  fi
fi
echo ""

echo "Stage 5: Rollback on Failure"
if [ "$DEPLOY_OK" = "false" ]; then
  echo "Post-deployment tests failed. Triggering automatic rollback..."
  ./environments/$ENVIRONMENT_NAME/rollback.sh
else
  echo "Deployment healthy, rollback stage skipped"
fi

echo ""
echo "=== Pipeline Simulation for $ENVIRONMENT_NAME Completed ==="
