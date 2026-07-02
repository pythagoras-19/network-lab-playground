#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage: configure_routes.sh <target>

Placeholder route configuration script for the lab scaffold.
EOF
}

main() {
  if [[ $# -lt 1 ]]; then
    usage
    exit 1
  fi

  local target="$1"
  if [[ -z "$target" ]]; then
    usage
    exit 1
  fi

  # TODO: replace this with the actual route setup for the exercise.
  echo "Placeholder: would configure routes for ${target}"
}

main "$@"