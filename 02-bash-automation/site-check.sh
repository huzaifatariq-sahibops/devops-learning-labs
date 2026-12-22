#!/usr/bin/env bash
# Check that websites answer with HTTP 2xx or 3xx; exit 1 if any fails (usable from cron or CI).
# Usage: ./site-check.sh https://example.com https://another.example
set -uo pipefail

failed=0
for url in "${@:-https://example.com}"; do
  code=$(curl -s -o /dev/null -m 10 -w '%{http_code}' "$url")
  if [[ "$code" =~ ^[23] ]]; then
    echo "SUCCESS $url ($code)"
  else
    echo "FAILURE $url (${code:-no answer})"
    failed=1
  fi
done
exit "$failed"
