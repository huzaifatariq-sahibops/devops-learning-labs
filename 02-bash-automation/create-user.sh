#!/usr/bin/env bash
# Create a user with a home folder after checking the name is valid and free.
set -euo pipefail

read -rp "New username: " username
if [[ ! "$username" =~ ^[a-z_][a-z0-9_-]{0,31}$ ]]; then
  echo "Invalid username." >&2; exit 1
fi
if id "$username" >/dev/null 2>&1; then
  echo "User $username already exists." >&2; exit 1
fi
sudo useradd -m -s /bin/bash "$username"
echo "Created $username with home $(getent passwd "$username" | cut -d: -f6)"
