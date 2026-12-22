#!/usr/bin/env bash
# Log analysis with grep, awk, cut, sort and uniq.
# Usage: ./log-report.sh <access.log> <auth.log>
set -euo pipefail
access="${1:-sample-logs/access.log}"
auth="${2:-sample-logs/auth.log}"

echo "== Requests per status code"
awk 'NF >= 10 {print $9}' "$access" | sort | uniq -c | sort -rn

echo "== Top 3 client IPs"
cut -d' ' -f1 "$access" | sort | uniq -c | sort -rn | head -n 3

echo "== Server errors (5xx)"
awk '$9 ~ /^5/ {print $1, $7, $9}' "$access"

echo "== Malformed lines (fewer than 10 fields)"
awk 'NF < 10 {print NR": "$0}' "$access"

echo "== Failed SSH logins per IP"
grep "Failed password" "$auth" | grep -oE '([0-9]{1,3}\.){3}[0-9]{1,3}' | sort | uniq -c | sort -rn

echo "== Accepted SSH logins"
grep -c "Accepted" "$auth"
