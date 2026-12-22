#!/usr/bin/env bash
# Error handling: functions that check their input, skip work already done,
# stop on failure, and clean up on exit.
# Usage: ./setup-workspace.sh <folder> [git_repo_url]
set -Eeuo pipefail
trap 'echo "Error on line $LINENO (exit $?)" >&2' ERR

create_folder_if_not_exists() {
  local folder="${1:-}"
  if [[ -z "$folder" ]]; then
    echo "Error: no folder name given." >&2; return 1
  fi
  if [[ -d "$folder" ]]; then
    echo "Folder '$folder' already exists, skipping."
  else
    mkdir -p "$folder" && echo "Folder '$folder' created."
  fi
}

clone_if_not_exists() {
  local url="${1:-}" target
  [[ -n "$url" ]] || { echo "No repository URL given, skipping clone."; return 0; }
  target="$(basename "$url" .git)"
  if [[ -d "$target/.git" ]]; then
    echo "Repository '$target' already cloned, skipping."
    return 0
  fi
  git clone --depth 1 "$url" || { echo "Failed to clone $url" >&2; return 1; }
  echo "Cloned $url"
}

create_folder_if_not_exists "${1:-}"
cd "$1"
clone_if_not_exists "${2:-}"
