#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage: start_lab.sh <lab-name>

Placeholder lab launcher for the scaffold.
EOF
}

main() {
  if [[ $# -lt 1 ]]; then
    usage
    exit 1
  fi

  local lab_name="$1"
  if [[ -z "$lab_name" ]]; then
    usage
    exit 1
  fi

  local compose_file="labs/${lab_name}/docker-compose.yml"
  if [[ ! -f "$compose_file" ]]; then
    echo "Unknown lab or missing compose file: ${compose_file}" >&2
    exit 1
  fi

  # TODO: wire this up to docker compose when you start the real exercises.
  echo "Placeholder: would start ${lab_name} using ${compose_file}"
}

main "$@"