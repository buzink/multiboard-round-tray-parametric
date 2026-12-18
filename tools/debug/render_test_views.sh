#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$ROOT_DIR"

# 1) Underside verification view (with edge overlay)
openscad \
  -o /tmp/test_poly_under.png \
  --imgsize=1600,1200 \
  --render \
  --projection=p \
  --view=edges \
  --camera=60,60,-90,180,0,0,210 \
  test_polyhedron_subtract.scad

# 2) Diagnostic full + cutaway view
./render_debug_image.sh test_polyhedron_subtract_debug.scad /tmp/test_poly_debug_latest.png

echo "Rendered /tmp/test_poly_under.png and /tmp/test_poly_debug_latest.png"
