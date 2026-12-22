#!/usr/bin/env bash
# Create a team group, add users to it, and give the team a shared folder
# that only its members can read and write (770, setgid so new files keep the group).
# Usage: sudo ./onboard-team.sh <group> <shared_dir> <user> [user...]
set -euo pipefail

if [[ $EUID -ne 0 ]]; then
  echo "Run as root (sudo)." >&2
  exit 1
fi
if [[ $# -lt 3 ]]; then
  echo "Usage: $0 <group> <shared_dir> <user> [user...]" >&2
  exit 1
fi

group="$1"; shared_dir="$2"; shift 2

getent group "$group" >/dev/null || groupadd "$group"

for user in "$@"; do
  if ! id "$user" >/dev/null 2>&1; then
    useradd -m -s /bin/bash "$user"
    echo "Created user $user (set a password with: passwd $user)"
  fi
  usermod -aG "$group" "$user"
done

mkdir -p "$shared_dir"
chown root:"$group" "$shared_dir"
chmod 2770 "$shared_dir"

echo "Group $group: $(getent group "$group" | cut -d: -f4)"
ls -ld "$shared_dir"
