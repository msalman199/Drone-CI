#!/bin/bash
set -e

echo "Performing health checks for Dev environment..."

if curl -f http://localhost:3001/health; then
    echo "OK: dev application is healthy"
else
    echo "FAIL: dev application health check failed"
    exit 1
fi

RESPONSE=$(curl -s http://localhost:3001/)
echo "$RESPONSE"
echo "Dev health checks completed successfully!"
