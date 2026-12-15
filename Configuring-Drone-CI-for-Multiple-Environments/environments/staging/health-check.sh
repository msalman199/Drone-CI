#!/bin/bash
set -e

echo "Performing health checks for Staging environment..."

if curl -f http://localhost:3002/health; then
    echo "OK: staging application is healthy"
else
    echo "FAIL: staging application health check failed"
    exit 1
fi

RESPONSE=$(curl -s http://localhost:3002/)
echo "$RESPONSE"
echo "Staging health checks completed successfully!"
