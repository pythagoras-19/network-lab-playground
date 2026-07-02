#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage: show_listeners.sh <container>

Placeholder listener inspection helper for the scaffold.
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

  # TODO: wire up ss or netstat style inspection later.
  echo "Placeholder: would show listeners for ${container_name}"
}

main "$@"