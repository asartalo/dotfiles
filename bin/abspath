#!/usr/bin/env bash

abspath() {
  local relative_path="$1"

  # BASH_SOURCE[1] captures the directory of the script that CALLED this function
  local caller_dir
  caller_dir="$(cd "$(dirname "${BASH_SOURCE[1]}")" && pwd)"

  local target_script="$caller_dir/$relative_path"

  if [ -f "$target_script" ]; then
    echo "$target_script"
  else
    echo "Error: Script not found at '$target_script'" >&2
    return 1
  fi
}
