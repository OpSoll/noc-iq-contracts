#!/usr/bin/env bash
set -euo pipefail

count_items() {
  printf '%s\n' "$#"
}

join_by() {
  local sep="$1"; shift
  local first=1
  for item in "$@"; do
    if [ "$first" -eq 1 ]; then
      printf '%s' "$item"
      first=0
    else
      printf '%s%s' "$sep" "$item"
    fi
  done
}
