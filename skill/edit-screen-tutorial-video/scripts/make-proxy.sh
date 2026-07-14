#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 2 ]]; then
  echo "Usage: $0 INPUT OUTPUT [--crop W:H:X:Y] [--size W:H] [--fps N]" >&2
  exit 2
fi

input=$1
output=$2
shift 2
crop=""
size="1920:1080"
fps="30"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --crop) crop=$2; shift 2 ;;
    --size) size=$2; shift 2 ;;
    --fps) fps=$2; shift 2 ;;
    *) echo "Unknown option: $1" >&2; exit 2 ;;
  esac
done

[[ -f "$input" ]] || { echo "Missing input: $input" >&2; exit 1; }
command -v ffmpeg >/dev/null 2>&1 || { echo "ffmpeg is required" >&2; exit 127; }

filters=()
[[ -n "$crop" ]] && filters+=("crop=$crop")
filters+=("scale=$size:force_original_aspect_ratio=decrease")
filters+=("pad=$size:(ow-iw)/2:(oh-ih)/2:color=black")
filters+=("fps=$fps")
filter=$(IFS=,; echo "${filters[*]}")

ffmpeg -hide_banner -y -i "$input" -an -vf "$filter" \
  -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p -movflags +faststart "$output"

