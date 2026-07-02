#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage: configure_nat.sh <target>

Placeholder NAT configuration script for the lab scaffold.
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

  # TODO: replace with the actual NAT setup when you reach this lab.
  echo "Placeholder: would configure NAT for ${target}"
}

main "$@"