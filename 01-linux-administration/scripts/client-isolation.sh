#!/usr/bin/env bash
# One folder per client, one group per client: members of client_a cannot read client_b.
# Then archive every client's reports into one dated backup.
# Usage: sudo ./client-isolation.sh client_alpha client_beta client_gamma
set -euo pipefail

base=/opt/clients
backup_dir=/opt/backups
mkdir -p "$base" "$backup_dir"

for client in "$@"; do
  mkdir -p "$base/$client"/{data,reports}
  getent group "$client" >/dev/null || groupadd "$client"
  chown -R root:"$client" "$base/$client"
  chmod -R 770 "$base/$client"
  ls -ld "$base/$client"
done

# Let users traverse /opt/clients without listing other clients' files
chmod 711 "$base"

archive="$backup_dir/client-reports-$(date +%F).tar.gz"
reports=()
for client in "$@"; do reports+=("$client/reports"); done
tar -czf "$archive" -C "$base" "${reports[@]}"
echo "Reports archived to $archive"
tar -tzf "$archive"
