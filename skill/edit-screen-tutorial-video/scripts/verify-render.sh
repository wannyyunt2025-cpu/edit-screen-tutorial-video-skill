#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 1 || $# -gt 2 ]]; then
  echo "Usage: $0 OUTPUT_VIDEO [QA_DIR]" >&2
  exit 2
fi

video=$1
qa_dir=${2:-qa}
[[ -f "$video" ]] || { echo "Missing video: $video" >&2; exit 1; }
command -v ffmpeg >/dev/null 2>&1 || { echo "ffmpeg is required" >&2; exit 127; }

mkdir -p "$qa_dir"
ffmpeg -hide_banner -i "$video" -map 0:v:0 -map 0:a:0 \
  -af volumedetect -f null - 2> "$qa_dir/decode-and-volume.log"
"$(dirname "$0")/extract-review-frames.sh" "$video" "$qa_dir/review" 8 >/dev/null

grep -E "Duration:|Video:|Audio:|mean_volume|max_volume|frame=" \
  "$qa_dir/decode-and-volume.log" | tail -20
echo "Contact sheet: $qa_dir/review/contact-sheet.jpg"

