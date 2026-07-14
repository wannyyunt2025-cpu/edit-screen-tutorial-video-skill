#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 2 || $# -gt 4 ]]; then
  echo "Usage: $0 INPUT_AUDIO OUTPUT_DIR [LANGUAGE] [MODEL]" >&2
  exit 2
fi

input=$1
output_dir=$2
language=${3:-zh}
model=${4:-mlx-community/whisper-large-v3-turbo}
[[ -f "$input" ]] || { echo "Missing input: $input" >&2; exit 1; }
command -v mlx_whisper >/dev/null 2>&1 || {
  echo "mlx_whisper is required. Activate an MLX Whisper environment first." >&2
  exit 127
}

mkdir -p "$output_dir"
name=$(basename "$input")
name=${name%.*}
mlx_whisper "$input" --model "$model" --language "$language" \
  --output-dir "$output_dir" --output-name "$name" --output-format all \
  --word-timestamps True --verbose False

