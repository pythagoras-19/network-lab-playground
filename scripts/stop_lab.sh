#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage: stop_lab.sh <lab-name>

Placeholder lab stop script for the scaffold.
EOF
}

main() {
  if [[ $# -lt 1 ]]; then
    usage
    exit 1
  fi

  local lab_name="$1"
  if [[ -z "$lab_name" ]]; then
    usage
    exit 1
  fi

  # TODO: wire this up to docker compose when needed.
  echo "Placeholder: would stop ${lab_name}"
}

main "$@"