#!/usr/bin/env bash
set -euo pipefail

require_cmd() {
  command -v "$1" >/dev/null 2>&1 || { echo "Missing command: $1" >&2; return 1; }
}

assert_non_empty() {
  [ -n "${1:-}" ] || { echo "Expected non-empty value" >&2; return 1; }
}
