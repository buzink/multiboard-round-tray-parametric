#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 1 ]; then
  echo "Usage: $0 <input.scad> [output.png]" >&2
  exit 1
fi

INPUT_SCAD="$1"
OUTPUT_PNG="${2:-/tmp/openscad_debug.png}"

openscad \
  -o "$OUTPUT_PNG" \
  --imgsize=1800,1200 \
  --render \
  --projection=p \
  --viewall \
  --camera=0,60,80,70,0,25,520 \
  "$INPUT_SCAD"

echo "Rendered: $OUTPUT_PNG"
