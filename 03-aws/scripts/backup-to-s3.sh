#!/usr/bin/env bash
# Archive a folder and sync the backup folder to S3 (sync only uploads new or changed files).
# Usage: ./backup-to-s3.sh <source_dir> <s3://bucket/prefix>
set -euo pipefail
src="${1:?source folder}"; target="${2:?s3 target}"
local_dir="${BACKUP_DIR:-$HOME/backups}"

mkdir -p "$local_dir"
tar -czf "$local_dir/$(basename "$src")-$(date +%F_%H%M).tar.gz" -C "$(dirname "$src")" "$(basename "$src")"
aws s3 sync "$local_dir" "$target" --only-show-errors
aws s3 ls "$target/" --human-readable | tail -n 5
