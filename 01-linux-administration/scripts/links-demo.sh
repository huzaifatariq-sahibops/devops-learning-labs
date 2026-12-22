#!/usr/bin/env bash
# Soft link vs hard link: delete the original and see which one survives.
set -euo pipefail

dir="$(mktemp -d)"
mkdir -p "$dir"/{configs,dev-env,monitoring}
echo "worker_processes 2;" > "$dir/configs/nginx.conf"

ln -s "$dir/configs/nginx.conf" "$dir/dev-env/nginx.conf"   # soft link: points to the path
ln    "$dir/configs/nginx.conf" "$dir/monitoring/nginx.conf" # hard link: same inode

ls -li "$dir/configs/nginx.conf" "$dir/monitoring/nginx.conf"
rm "$dir/configs/nginx.conf"

if cat "$dir/dev-env/nginx.conf" 2>/dev/null; then
  echo "soft link still works"
else
  echo "soft link is broken (its target is gone)"
fi
echo "hard link still has: $(cat "$dir/monitoring/nginx.conf")"
