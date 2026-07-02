#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage: cleanup.sh

Placeholder cleanup helper for the scaffold.
EOF
}

main() {
  if [[ $# -gt 0 ]]; then
    usage
    exit 1
  fi

  # TODO: add safe cleanup steps as the labs evolve.
  echo "Placeholder: would clean up lab resources"
}

main "$@"