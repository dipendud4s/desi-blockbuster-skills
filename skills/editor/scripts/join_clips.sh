#!/usr/bin/env bash
# Concatenate approved Seedance 2.5 clips and optionally mux a mastered audio track.
# Usage: ./join_clips.sh <scenes_list.txt> <output.mp4> [master_audio.wav]

set -euo pipefail

if [ "$#" -lt 2 ]; then
  echo "Usage: $0 <scenes_list.txt> <output.mp4> [master_audio.wav]"
  exit 1
fi

SCENES_LIST="$1"
OUTPUT="$2"
AUDIO="${3:-}"

if ! command -v ffmpeg >/dev/null 2>&1; then
  echo "Error: ffmpeg is required but not installed." >&2
  exit 1
fi

if [ -n "$AUDIO" ]; then
  ffmpeg -y -v error -f concat -safe 0 -i "$SCENES_LIST" -i "$AUDIO" \
    -map 0:v:0 -map 1:a:0 \
    -c:v libx264 -crf 16 -preset slow -pix_fmt yuv420p \
    -c:a aac -b:a 320k -shortest "$OUTPUT"
else
  ffmpeg -y -v error -f concat -safe 0 -i "$SCENES_LIST" \
    -c:v libx264 -crf 16 -preset slow -pix_fmt yuv420p -an "$OUTPUT"
fi

echo "Rendered master cut: $OUTPUT"
