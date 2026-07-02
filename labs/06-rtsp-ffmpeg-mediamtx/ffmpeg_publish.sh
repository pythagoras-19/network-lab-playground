#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage: ffmpeg_publish.sh <target>

Placeholder RTSP publishing script for the lab scaffold.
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

  # TODO: replace with the actual FFmpeg publish command later.
  echo "Placeholder: would publish media to ${target}"
}

main "$@"