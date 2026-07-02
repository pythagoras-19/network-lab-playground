#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage: show_neighbors.sh <container>

Placeholder neighbor inspection helper for the scaffold.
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

  # TODO: wire up neighbor inspection later.
  echo "Placeholder: would show neighbors for ${container_name}"
}

main "$@"