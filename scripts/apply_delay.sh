#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage: apply_delay.sh <interface> [delay-ms]

Placeholder delay helper for the scaffold.
EOF
}

main() {
  if [[ $# -lt 1 ]]; then
    usage
    exit 1
  fi

  local interface_name="$1"
  local delay_ms="${2:-50}"
  if [[ -z "$interface_name" ]]; then
    usage
    exit 1
  fi

  if [[ ! "$delay_ms" =~ ^[0-9]+$ ]]; then
    echo "Delay must be an integer number of milliseconds." >&2
    exit 1
  fi

  # TODO: connect this to tc netem later.
  echo "Placeholder: would apply ${delay_ms} ms delay on ${interface_name}"
}

main "$@"