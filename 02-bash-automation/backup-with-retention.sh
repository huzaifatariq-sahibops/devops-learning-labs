#!/usr/bin/env bash
# Nightly backup for cron: tar.gz a folder, keep 7 days, log every run.
# crontab -e:
#   0 2 * * * /opt/scripts/backup-with-retention.sh /etc /var/backups/etc >> /var/log/backup.log 2>&1
set -euo pipefail

src="${1:?source folder}"
dest="${2:?backup folder}"
keep_days="${3:-7}"

mkdir -p "$dest"
name="$(basename "$src")-$(date +%F_%H%M).tar.gz"
tar -czf "$dest/$name" -C "$(dirname "$src")" "$(basename "$src")"
find "$dest" -type f -name '*.tar.gz' -mtime +"$keep_days" -delete
echo "$(date '+%F %T') backup ok: $dest/$name ($(du -h "$dest/$name" | cut -f1))"
