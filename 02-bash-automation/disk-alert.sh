#!/usr/bin/env bash
# Warn when any filesystem passes a usage threshold (default 80%). For cron every 30 minutes.
set -euo pipefail
limit="${1:-80}"
alert=0
while read -r use mount; do
  pct="${use%\%}"
  if (( pct >= limit )); then
    echo "WARNING: $mount is at $use"
    alert=1
  fi
done < <(df -P -x tmpfs -x devtmpfs | awk 'NR > 1 {print $5, $6}')
(( alert == 0 )) && echo "All filesystems below ${limit}%."
exit "$alert"
