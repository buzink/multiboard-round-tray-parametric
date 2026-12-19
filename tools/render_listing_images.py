#!/usr/bin/env python3
"""Render the listing images for one per-connector MakerWorld listing.

Writes five 1600x1200 JPEG renders (OpenSCAD Cornfield color scheme) of the listing SCAD
to export/listings/<key>/images/, copies the real photos and infographics next to them,
and writes tmp/listing_<key>/contact.jpg with all images for a quick look.

    .venv/bin/python tools/render_listing_images.py opengrid
"""

from __future__ import annotations

import argparse
import shutil
import subprocess
import sys
from pathlib import Path

from PIL import Image

PROJECT_ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(Path(__file__).resolve().parent))
from make_listing_scad import LISTINGS, make_listing  # noqa: E402

PHOTOS = ["front-on-board.jpeg", "front.jpeg", "front-filters.jpeg"]
INFOGRAPHICS = ["round-tray-notch.jpg", "round-tray-bottom-types.jpg", "round-tray-magnets.jpg"]
MULTIBOARD_KEYS = {"snaps", "pegclicks", "snaps-original", "pegs-original", "pushfit"}

# name: (camera rotation x, camera rotation z, SCAD overrides)
# Camera z-rotation 90 looks straight at the back (connectors), -90 at the front (notch side).
RENDERS = {
    "hero": (62, 135, {"inner_diameter": "101", "inner_height": "40"}),
    "back": (78, 90, {"inner_diameter": "101", "inner_height": "40"}),
    "tall_front": (62, -70, {"inner_diameter": "61", "inner_height": "100"}),
    "notch_front": (55, -90, {"inner_diameter": "101", "inner_height": "40", "notch_enabled": "true"}),
    "bottom": (30, -90, {"inner_diameter": "101", "inner_height": "20"}),
}


def render(scad: Path, out_jpg: Path, rot_x: float, rot_z: float, overrides: dict[str, str]) -> None:
    png = out_jpg.with_suffix(".png")
    cmd = [
        "openscad", "--backend=manifold", "-o", str(png), "--render", "--autocenter", "--viewall",
        "--colorscheme=Cornfield", f"--camera=0,0,0,{rot_x},0,{rot_z},0", "--imgsize=1600,1200",
    ]
    for name, value in overrides.items():
        cmd += ["-D", f"{name}={value}"]
    result = subprocess.run(cmd + [str(scad)], capture_output=True, text=True)
    log = result.stdout + result.stderr
    if result.returncode != 0 or "WARNING" in log or "ERROR" in log:
        raise SystemExit(f"Render of {out_jpg.name} failed:\n{log}")
    with Image.open(png) as image:
        image.convert("RGB").save(out_jpg, quality=92)
    png.unlink()


def contact_sheet(images: list[Path], out: Path, columns: int = 4, cell: tuple[int, int] = (400, 300)) -> None:
    rows = (len(images) + columns - 1) // columns
    sheet = Image.new("RGB", (columns * cell[0], rows * cell[1]), (40, 40, 40))
    for index, path in enumerate(images):
        with Image.open(path) as image:
            image = image.convert("RGB")
            image.thumbnail(cell)
            x = (index % columns) * cell[0] + (cell[0] - image.width) // 2
            y = (index // columns) * cell[1] + (cell[1] - image.height) // 2
            sheet.paste(image, (x, y))
    out.parent.mkdir(parents=True, exist_ok=True)
    sheet.save(out, quality=85)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("listing", choices=sorted(LISTINGS))
    args = parser.parse_args()
    key = args.listing

    scad = make_listing(key)
    out_dir = PROJECT_ROOT / "export" / "listings" / key / "images"
    out_dir.mkdir(parents=True, exist_ok=True)
    bottom = "multiboard" if key in MULTIBOARD_KEYS else "honeycomb"

    images: list[Path] = []
    for name, (rot_x, rot_z, overrides) in RENDERS.items():
        if name == "bottom":
            overrides = {**overrides, "bottom_type": f'"{bottom}"'}
        out = out_dir / f"render-{name}.jpg"
        render(scad, out, rot_x, rot_z, overrides)
        images.append(out)
        print(out)
    for name in PHOTOS:
        out = out_dir / f"photo-{name}"
        shutil.copyfile(PROJECT_ROOT / "images" / "photos" / name, out)
        images.append(out)
    for name in INFOGRAPHICS:
        out = out_dir / name
        shutil.copyfile(PROJECT_ROOT / "images" / name, out)
        images.append(out)

    sheet = PROJECT_ROOT / "tmp" / f"listing_{key}" / "contact.jpg"
    contact_sheet(images, sheet)
    print(sheet)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
