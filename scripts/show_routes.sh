#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage: show_routes.sh <container>

Placeholder route inspection helper for the scaffold.
EOF
}

main() {
  if [[ $# -lt 1 ]]; then
    usage
    exit 1
  fi

  local container_name="$1"
  if [[ -z "$container_name" ]]; then
    usage
    exit 1
  fi

  # TODO: wire up route inspection later.
  echo "Placeholder: would show routes for ${container_name}"
}

main "$@"