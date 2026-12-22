#!/usr/bin/env bash
# Check services with a function; start any that are down and wait until they are up.
# Usage: sudo ./service-check.sh nginx ssh
set -uo pipefail

check_service() {
  systemctl is-active --quiet "$1"
}

ensure_running() {
  local svc="$1" tries=0
  if check_service "$svc"; then
    echo "$svc is running."
    return 0
  fi
  echo "$svc is not running. Starting it..."
  systemctl start "$svc" || return 1
  until check_service "$svc"; do
    (( tries++ >= 10 )) && { echo "$svc did not start." >&2; return 1; }
    sleep 1
  done
  echo "$svc is now running."
}

status=0
for svc in "${@:-nginx}"; do
  ensure_running "$svc" || status=1
done
exit "$status"
