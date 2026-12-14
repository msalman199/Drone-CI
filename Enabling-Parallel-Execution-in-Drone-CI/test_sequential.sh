#!/bin/bash
set -uo pipefail

CONTAINERS=()

cleanup() {
    echo ""
    echo "Cleaning up any running containers..."
    for c in "${CONTAINERS[@]}"; do
        docker rm -f "$c" >/dev/null 2>&1 || true
    done
}
trap cleanup EXIT INT TERM

run_step() {
    local name=$1
    shift
    local cid="step-${name}-$$"
    CONTAINERS+=("$cid")
    echo "Step: $name"
    if ! docker run --rm --name "$cid" -v "$(pwd)":/app -w /app "$@"; then
        echo "ERROR: step '$name' failed" >&2
        exit 1
    fi
}

start_time=$(date +%s)

run_step "install" python:3.9 sh -c "pip install -r requirements.txt"
run_step "lint" python:3.9 sh -c "pip install flake8 && flake8 app.py test_app.py --max-line-length=88"
run_step "test" python:3.9 sh -c "pip install pytest && python -m pytest test_app.py -v"

echo "Step: build-docker-image"
if ! docker build -t sample-app:sequential .; then
    echo "ERROR: docker build failed" >&2
    exit 1
fi

total_time=$(( $(date +%s) - start_time ))
echo ""
echo "=== Sequential Execution Total Time: ${total_time}s ==="
