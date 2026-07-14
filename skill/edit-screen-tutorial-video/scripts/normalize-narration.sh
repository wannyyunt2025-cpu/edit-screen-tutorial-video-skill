#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 2 ]]; then
  echo "Usage: $0 INPUT_AUDIO OUTPUT_M4A" >&2
  exit 2
fi

command -v ffmpeg >/dev/null 2>&1 || { echo "ffmpeg is required" >&2; exit 127; }
ffmpeg -hide_banner -y -i "$1" -vn \
  -af "highpass=f=70,lowpass=f=14000,loudnorm=I=-19:LRA=7:TP=-1.5" \
  -ar 48000 -ac 2 -c:a aac -b:a 192k "$2"

