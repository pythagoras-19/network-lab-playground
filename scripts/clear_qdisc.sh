#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage: clear_qdisc.sh <interface>

Placeholder qdisc cleanup helper for the scaffold.
EOF
}

main() {
  if [[ $# -lt 1 ]]; then
    usage
    exit 1
  fi

  local interface_name="$1"
  if [[ -z "$interface_name" ]]; then
    usage
    exit 1
  fi

  # TODO: connect this to tc qdisc del later.
  echo "Placeholder: would clear qdisc on ${interface_name}"
}

main "$@"