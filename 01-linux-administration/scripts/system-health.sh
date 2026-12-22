#!/usr/bin/env bash
# Quick server health snapshot: memory, disk, load, top processes,
# listening ports and the state of a few services.
set -uo pipefail

if [[ $# -eq 0 ]]; then set -- ssh nginx docker; fi

echo "== Host: $(hostname)  Uptime:$(uptime -p 2>/dev/null || uptime)"
echo "== Memory";        free -h
echo "== Disk";          df -h -x tmpfs -x devtmpfs
echo "== Load";          cat /proc/loadavg
echo "== Top 5 by CPU";  ps aux --sort=-%cpu | head -n 6
echo "== Listening ports"
if command -v ss >/dev/null; then ss -tuln; else netstat -tuln; fi
echo "== Services"
for s in "$@"; do
  if command -v systemctl >/dev/null; then
    printf '%-10s %s\n' "$s" "$(systemctl is-active "$s" 2>/dev/null || true)"
  fi
done
