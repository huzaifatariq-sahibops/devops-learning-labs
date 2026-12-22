#!/usr/bin/env bash
# Network troubleshooting in a fixed order: interface -> gateway -> DNS -> HTTP.
# Usage: ./network-check.sh [host]
set -uo pipefail
host="${1:-example.com}"

echo "== Interfaces and addresses"; ip -brief address
echo "== Default route";           ip route | grep default || echo "no default route"
echo "== DNS for $host"
getent hosts "$host" || echo "DNS lookup failed"
echo "== Reachability (3 pings)"
ping -c 3 -W 2 "$host" >/dev/null 2>&1 && echo "ping ok" || echo "ping failed or blocked"
echo "== HTTP"
curl -sS -o /dev/null -w 'HTTP %{http_code} in %{time_total}s\n' "https://$host" || echo "HTTP failed"
