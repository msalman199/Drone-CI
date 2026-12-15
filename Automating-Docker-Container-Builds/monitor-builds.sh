#!/bin/bash

echo "=== Docker Build Monitor ==="
echo "Current Images:"
docker images sample-app --format "table {{.Repository}}\t{{.Tag}}\t{{.CreatedAt}}\t{{.Size}}"
echo ""

echo "Registry Contents:"
curl -s http://localhost:5000/v2/sample-app/tags/list | python3 -m json.tool 2>/dev/null || echo "Registry not accessible"
echo ""

echo "Recent Containers:"
docker ps -a --filter ancestor=sample-app --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"
echo ""

echo "Build History (simulated):"
ls -la ~/sample-app/.git/logs/HEAD 2>/dev/null | tail -5 || echo "No git history found"
