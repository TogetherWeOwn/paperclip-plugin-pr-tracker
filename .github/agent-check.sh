#!/usr/bin/env bash
# One offline named pre-PR check, the same locally (t3-route) and in .github/workflows/agent-check.yml.
# Zero-dependency ESM plugin; runs node --test and pack build with no npm ci.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
case "${#}:${1:-}" in
  1:check)
    npm test
    npm run build
    ;;
  *)
    echo "usage: agent-check.sh check" >&2
    exit 64
    ;;
esac
