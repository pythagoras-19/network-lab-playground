#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage: capture.sh <container> <interface>

Placeholder packet-capture helper for the scaffold.
EOF
}

main() {
  if [[ $# -lt 2 ]]; then
    usage
    exit 1
  fi

  local container_name="$1"
  local interface_name="$2"
  if [[ -z "$container_name" || -z "$interface_name" ]]; then
    usage
    exit 1
  fi

  # TODO: replace with a tcpdump wrapper once the labs are implemented.
  echo "Placeholder: would capture on ${container_name} ${interface_name}"
}

main "$@"