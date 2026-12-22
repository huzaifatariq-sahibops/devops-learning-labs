#!/usr/bin/env bash
# Build the three Dockerfiles and compare image size and the user each one runs as.
set -euo pipefail
cd "$(dirname "$0")"
for pair in "Dockerfile:simple" "Dockerfile.multistage:multistage" "Dockerfile.secure:secure"; do
  file="${pair%%:*}"; tag="flask-demo:${pair##*:}"
  docker build -q -f "$file" -t "$tag" . >/dev/null
  size="$(docker image inspect "$tag" --format '{{.Size}}' | numfmt --to=iec)"
  user="$(docker run --rm --entrypoint whoami "$tag")"
  printf '%-22s size=%-6s user=%s\n' "$tag" "$size" "$user"
done
