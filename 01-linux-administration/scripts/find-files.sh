#!/usr/bin/env bash
# Common find patterns used during audits and clean-ups.
# Usage: ./find-files.sh <dir>
set -euo pipefail
dir="${1:-.}"

echo "== .conf and .txt files changed in the last 7 days"
find "$dir" -type f \( -name '*.conf' -o -name '*.txt' \) -mtime -7

echo "== Files larger than 100 MB"
find "$dir" -type f -size +100M 2>/dev/null

echo "== World-writable files (should be rare)"
find "$dir" -type f -perm -o+w 2>/dev/null

echo "== Empty directories"
find "$dir" -type d -empty
