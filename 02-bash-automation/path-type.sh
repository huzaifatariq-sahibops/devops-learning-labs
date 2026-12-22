#!/usr/bin/env bash
# Tell whether each argument is a file, a directory or missing.
for path in "$@"; do
  if [[ -f "$path" ]]; then echo "$path is a file."
  elif [[ -d "$path" ]]; then echo "$path is a directory."
  else echo "$path is not a file or directory."
  fi
done
