#!/bin/bash

echo "Drone CI Pipeline Troubleshooting Guide"
echo "======================================="

echo "1. Validating .drone.yml syntax..."
if command -v drone &> /dev/null; then
    drone lint .drone.yml
else
    echo "Drone CLI not available, checking YAML syntax manually..."
    python3 -c "import yaml; yaml.safe_load(open('.drone.yml'))" 2>/dev/null && echo "OK YAML syntax is valid" || echo "FAIL YAML syntax error"
fi

echo ""
echo "2. Checking required files..."
required_files=(".drone.yml" "package.json" "app.js" "test.js")
for file in "${required_files[@]}"; do
    if [ -f "$file" ]; then
        echo "OK $file exists"
    else
        echo "FAIL $file missing"
    fi
done

echo ""
echo "3. Testing Docker connectivity..."
if docker info > /dev/null 2>&1; then
    echo "OK Docker is accessible"
else
    echo "FAIL Docker is not accessible (try: sudo systemctl start docker)"
fi

echo ""
echo "4. Checking port availability..."
if netstat -tuln 2>/dev/null | grep -q ":8080"; then
    echo "OK Port 8080 is in use (Drone server)"
else
    echo "FAIL Port 8080 is not in use"
fi

echo ""
echo "5. Testing application components..."
node --version > /dev/null 2>&1 && echo "OK Node.js is available" || echo "FAIL Node.js not found"
npm --version > /dev/null 2>&1 && echo "OK npm is available" || echo "FAIL npm not found"

echo ""
echo "Troubleshooting completed!"
