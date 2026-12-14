#!/bin/bash

echo "=== Drone CI Health Check ==="
echo

echo "1. Checking Docker containers:"
docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"
echo

echo "2. Checking Drone server health:"
curl -s http://localhost:8080/healthz || echo "Server health check failed"
echo

echo "3. Checking server logs (last 10 lines):"
docker logs drone-server --tail 10
echo

echo "4. Checking agent logs (last 10 lines):"
docker logs drone-agent --tail 10
echo

echo "5. Checking disk usage:"
df -h ~/drone-ci/
echo

echo "6. Checking network connectivity:"
docker network inspect drone-ci_drone-network --format '{{.Name}}: {{len .Containers}} containers'
echo

echo "=== Health Check Complete ==="
