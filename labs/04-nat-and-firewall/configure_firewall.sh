#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage: configure_firewall.sh <target>

Placeholder firewall configuration script for the lab scaffold.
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

  # TODO: replace with the actual firewall policy for the exercise.
  echo "Placeholder: would configure firewall rules for ${target}"
}

main "$@"