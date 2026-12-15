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

run_step_bg() {
    local name=$1
    shift
    local cid="pstep-${name}-$$"
    CONTAINERS+=("$cid")
    (
        if docker run --rm --name "$cid" -v "$(pwd)":/app -w /app "$@" > "/tmp/${cid}.log" 2>&1; then
            echo "OK: $name"
        else
            echo "FAILED: $name (see /tmp/${cid}.log)"
        fi
    ) &
}

start_time=$(date +%s)

echo "Step: install-dependencies"
docker run --rm --name "install-$$" -v "$(pwd)":/app -w /app python:3.9 \
    sh -c "pip install -r requirements.txt"
if [ $? -ne 0 ]; then
    echo "ERROR: install-dependencies failed" >&2
    exit 1
fi

echo "Running code-quality-check, run-unit-tests, and security-scan in parallel..."
run_step_bg "lint" python:3.9 sh -c "pip install flake8 && flake8 app.py test_app.py --max-line-length=88"
run_step_bg "test" python:3.9 sh -c "pip install pytest && python -m pytest test_app.py -v"
run_step_bg "security" python:3.9 sh -c "pip install safety && (safety check -r requirements.txt --full-report || true)"

wait

echo "Step: build-docker-image"
if ! docker build -t sample-app:parallel .; then
    echo "ERROR: docker build failed" >&2
    exit 1
fi

total_time=$(( $(date +%s) - start_time ))
echo ""
echo "=== Parallel Execution Total Time: ${total_time}s ==="
