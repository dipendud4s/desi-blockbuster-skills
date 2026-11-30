#!/usr/bin/env bash
# Generate a 3x3 contact sheet from a rendered Seedance 2.5 clip for fast QA.
# Usage: ./frame_sheet.sh <input_clip.mp4> [output_sheet.jpg]

set -euo pipefail

if [ "$#" -lt 1 ]; then
  echo "Usage: $0 <input_clip.mp4> [output_sheet.jpg]"
  exit 1
fi

INPUT="$1"
OUTPUT="${2:-${INPUT%.*}_frames.jpg}"

if ! command -v ffmpeg >/dev/null 2>&1; then
  echo "Error: ffmpeg is required but not installed." >&2
  exit 1
fi

ffmpeg -y -v error -i "$INPUT" -vf "fps=1.3,scale=640:-1,tile=3x3" -frames:v 1 "$OUTPUT"
echo "Saved frame sheet: $OUTPUT"
