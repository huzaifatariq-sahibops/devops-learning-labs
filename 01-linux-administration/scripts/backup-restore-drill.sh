#!/usr/bin/env bash
# Backup and restore drill with gzip, bzip2, zip and tar.
# Creates sample logs and configs, archives them three ways, restores each,
# and checks that the restored files match the originals.
set -euo pipefail

work="${1:-$(mktemp -d)}"
mkdir -p "$work"/{app-logs,configs,restore-tar,restore-gz,restore-bz2}

echo "ERROR: disk space low" > "$work/app-logs/log1.txt"
echo "INFO: backup completed" > "$work/app-logs/log2.txt"
echo "APP_PORT=8080" > "$work/configs/app.conf"

# Single-file compression
gzip -k "$work/app-logs/log1.txt" && gzip -t "$work/app-logs/log1.txt.gz"
bzip2 -k "$work/configs/app.conf" && bzip2 -t "$work/configs/app.conf.bz2"

# Archives: plain tar, tar.gz, tar.bz2
tar -cf  "$work/backup.tar"     -C "$work" app-logs configs
tar -czf "$work/backup.tar.gz"  -C "$work" app-logs configs
tar -cjf "$work/backup.tar.bz2" -C "$work" app-logs configs

tar -xf  "$work/backup.tar"     -C "$work/restore-tar"
tar -xzf "$work/backup.tar.gz"  -C "$work/restore-gz"
tar -xjf "$work/backup.tar.bz2" -C "$work/restore-bz2"

for dir in restore-tar restore-gz restore-bz2; do
  diff -r "$work/app-logs" "$work/$dir/app-logs" >/dev/null
  diff -r "$work/configs"  "$work/$dir/configs"  >/dev/null
  echo "$dir: restored files match the originals"
done

ls -lh "$work"/backup.*
