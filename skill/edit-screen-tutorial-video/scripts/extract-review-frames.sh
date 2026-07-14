#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 2 || $# -gt 3 ]]; then
  echo "Usage: $0 INPUT_VIDEO OUTPUT_DIR [INTERVAL_SECONDS]" >&2
  exit 2
fi

input=$1
output_dir=$2
interval=${3:-8}
[[ -f "$input" ]] || { echo "Missing input: $input" >&2; exit 1; }
command -v ffmpeg >/dev/null 2>&1 || { echo "ffmpeg is required" >&2; exit 127; }

mkdir -p "$output_dir/frames"
ffmpeg -hide_banner -y -i "$input" -vf "fps=1/$interval,scale=960:-2" \
  "$output_dir/frames/%03d.jpg" >/dev/null 2>&1
ffmpeg -hide_banner -y -i "$input" \
  -vf "fps=1/$interval,scale=384:216,tile=5x5:padding=4:margin=4:color=0x111827" \
  -frames:v 1 "$output_dir/contact-sheet.jpg" >/dev/null 2>&1
echo "$output_dir/contact-sheet.jpg"

