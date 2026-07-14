#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 MEDIA_FILE [...]" >&2
  exit 2
fi

if command -v ffprobe >/dev/null 2>&1; then
  for media in "$@"; do
    [[ -f "$media" ]] || { echo "Missing file: $media" >&2; exit 1; }
    echo "FILE: $media"
    ffprobe -v error -show_entries \
      format=duration,size,bit_rate:stream=index,codec_type,codec_name,width,height,avg_frame_rate,sample_rate,channels \
      -of default=noprint_wrappers=1 "$media"
    echo
  done
  exit 0
fi

if ! command -v ffmpeg >/dev/null 2>&1; then
  echo "ffprobe or ffmpeg is required" >&2
  exit 127
fi

for media in "$@"; do
  [[ -f "$media" ]] || { echo "Missing file: $media" >&2; exit 1; }
  echo "FILE: $media"
  { ffmpeg -hide_banner -i "$media" 2>&1 || true; } | sed -n '/Duration:/p;/Stream #/p'
  echo
done
