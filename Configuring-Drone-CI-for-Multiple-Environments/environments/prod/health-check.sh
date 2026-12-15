#!/bin/bash
set -e

echo "Performing health checks for Prod environment..."

if curl -f http://localhost:3003/health; then
    echo "OK: prod application is healthy"
else
    echo "FAIL: prod application health check failed"
    exit 1
fi

RESPONSE=$(curl -s http://localhost:3003/)
echo "$RESPONSE"
echo "Prod health checks completed successfully!"
