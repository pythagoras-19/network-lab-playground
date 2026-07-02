#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage: apply_loss.sh <interface> [loss-percent]

Placeholder loss helper for the scaffold.
EOF
}

main() {
  if [[ $# -lt 1 ]]; then
    usage
    exit 1
  fi

  local interface_name="$1"
  local loss_percent="${2:-1}"
  if [[ -z "$interface_name" ]]; then
    usage
    exit 1
  fi

  if [[ ! "$loss_percent" =~ ^[0-9]+([.][0-9]+)?$ ]]; then
    echo "Loss percent must be numeric." >&2
    exit 1
  fi

  # TODO: connect this to tc netem later.
  echo "Placeholder: would apply ${loss_percent}% loss on ${interface_name}"
}

main "$@"