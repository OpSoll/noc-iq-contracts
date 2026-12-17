#!/usr/bin/env bash
set -euo pipefail

trim() {
  local value="${1:-}"
  value="${value#"${value%%[![:space:]]*}"}"
  value="${value%"${value##*[![:space:]]}"}"
  printf '%s' "$value"
}

lower() {
  printf '%s' "${1:-}" | tr '[:upper:]' '[:lower:]'
}
