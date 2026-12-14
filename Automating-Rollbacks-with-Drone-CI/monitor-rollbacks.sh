#!/bin/bash
#
# monitor-rollbacks.sh
# Watches the deployed application's health endpoint, detects rollback
# events, and logs everything with timestamps for post-incident review.

LOG_FILE="rollback-monitor.log"
APP_URL="http://localhost:8081"
MAX_ATTEMPTS=30
POLL_INTERVAL=5

log_message() {
  echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOG_FILE"
}

check_health() {
  curl -sf "${APP_URL}/health" > /dev/null 2>&1
  return $?
}

get_current_version() {
  curl -s "${APP_URL}/" 2>/dev/null | grep -o '"version":"[^"]*"' | cut -d'"' -f4
}

# Waits for the app to become healthy after a fresh deployment.
# Returns 0 on success, 1 if it never becomes healthy.
monitor_deployment() {
  local attempt=1
  log_message "Starting deployment monitoring..."

  while [ "$attempt" -le "$MAX_ATTEMPTS" ]; do
    if check_health; then
      local version
      version=$(get_current_version)
      log_message "Health check passed - Version: ${version:-unknown} (Attempt: $attempt)"
      return 0
    fi
    log_message "Health check failed (Attempt: $attempt)"
    sleep "$POLL_INTERVAL"
    attempt=$((attempt + 1))
  done

  log_message "Health check failed after $MAX_ATTEMPTS attempts"
  return 1
}

# Detects a rollback in progress (app currently unhealthy) and confirms
# recovery once the rollback step has redeployed the stable image.
monitor_rollback() {
  log_message "Rollback detected, monitoring recovery..."

  if monitor_deployment; then
    local version
    version=$(get_current_version)
    log_message "Rollback successful - Current version: ${version:-unknown}"
    return 0
  else
    log_message "CRITICAL: Rollback did not restore a healthy application"
    return 1
  fi
}

# Continuously polls the application; if it goes unhealthy it assumes a
# rollback is in progress and hands off to monitor_rollback.
run_watch_loop() {
  local cycles=${1:-6}
  local i=1

  log_message "=== Starting rollback watch loop (${cycles} cycles) ==="

  while [ "$i" -le "$cycles" ]; do
    if check_health; then
      local version
      version=$(get_current_version)
      log_message "Cycle $i: application healthy (version: ${version:-unknown})"
    else
      log_message "Cycle $i: application unhealthy, entering rollback monitor"
      if monitor_rollback; then
        log_message "Cycle $i: recovery confirmed"
      else
        log_message "Cycle $i: recovery FAILED - manual intervention required"
      fi
    fi
    sleep "$POLL_INTERVAL"
    i=$((i + 1))
  done

  log_message "=== Watch loop complete ==="
}

main() {
  : > "$LOG_FILE"
  log_message "Rollback monitor started for ${APP_URL}"

  if ! command -v curl > /dev/null 2>&1; then
    log_message "ERROR: curl is required but not installed"
    exit 1
  fi

  run_watch_loop 6

  log_message "Final status check:"
  if check_health; then
    local version
    version=$(get_current_version)
    log_message "Application is healthy at exit - version: ${version:-unknown}"
    exit 0
  else
    log_message "Application is UNHEALTHY at exit"
    exit 1
  fi
}

main "$@"
