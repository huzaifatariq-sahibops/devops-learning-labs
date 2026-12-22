#!/usr/bin/env bash
# Copy selected files into a dated backup folder.
# Usage: ./backup-files.sh <dest_dir> <file> [file...]
set -euo pipefail

[[ $# -ge 2 ]] || { echo "Usage: $0 <dest_dir> <file> [file...]" >&2; exit 1; }
dest="$1/$(date +%F_%H%M%S)"; shift
mkdir -p "$dest"

for file in "$@"; do
  if [[ -f "$file" ]]; then
    cp -p "$file" "$dest/"
    echo "Backed up $file"
  else
    echo "Skipped $file (not a regular file)" >&2
  fi
done
echo "Backup folder: $dest"
