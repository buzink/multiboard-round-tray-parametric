#!/usr/bin/env python3
"""Make a per-connector SCAD file for a MakerWorld listing from round_tray-v9.scad.

The model code stays the same. Per listing, the fixed parameters get a fixed value and
move into the Customizer's [Hidden] section, and Customizer tabs that do not apply to the
connector are hidden as a whole. The result is still one self-contained SCAD file.

    python3 tools/make_listing_scad.py snaps      # writes export/listings/round_tray-v9-snaps.scad
    python3 tools/make_listing_scad.py --all
"""

from __future__ import annotations

import argparse
import re
from pathlib import Path

PROJECT_ROOT = Path(__file__).resolve().parents[1]
SOURCE = PROJECT_ROOT / "round_tray-v9.scad"
OUTPUT_DIR = PROJECT_ROOT / "export" / "listings"

TWEAK_TABS = [
    "Multiconnect slot tweaks",
    "openGrid snap tweaks",
    "MultiBoard snap tweaks",
    "Screw tweaks",
]

# fixed: parameters that get this value and leave the Customizer.
# keep_tabs: tweak tabs that stay visible; the other tweak tabs are hidden.
LISTINGS = {
    "snaps": {
        "title": "Round Tray - Parametric - MultiBoard Simplicity snaps",
        "fixed": {
            "mounting_system": '"snaps_multiboard"',
            "multiboard_generation": '"simplicity"',
            "peg_spacing": "0",
            "multiboard_snap_type": '"moderate_weight"',
        },
        "keep_tabs": ["MultiBoard snap tweaks"],
    },
    "pegclicks": {
        "title": "Round Tray - Parametric - MultiBoard Simplicity PegClicks",
        "fixed": {
            "mounting_system": '"pegs_multiboard"',
            "multiboard_generation": '"simplicity"',
            "peg_spacing": "0",
        },
        "keep_tabs": [],
    },
    "opengrid": {
        "title": "Round Tray - Parametric - openGrid snaps",
        "fixed": {"mounting_system": '"opengrid_snap"', "peg_spacing": "0"},
        "keep_tabs": ["openGrid snap tweaks"],
    },
    "skadis": {
        "title": "Round Tray - Parametric - IKEA SKADIS hooks",
        "fixed": {"mounting_system": '"hooks_skadis"', "peg_spacing": "0"},
        "keep_tabs": [],
    },
    "pegboard": {
        "title": "Round Tray - Parametric - regular pegboard (round pegs)",
        "fixed": {"mounting_system": '"pegs_round"'},
        "keep_tabs": [],
    },
    "multibin": {
        "title": "Round Tray - Parametric - Multibin Lite rails",
        "fixed": {"mounting_system": '"rails_lite_multibin"', "peg_spacing": "0"},
        "keep_tabs": [],
    },
    "multiconnect": {
        "title": "Round Tray - Parametric - Multiconnect slots",
        "fixed": {"mounting_system": '"multiconnect"', "peg_spacing": "0"},
        "keep_tabs": ["Multiconnect slot tweaks"],
    },
    "screws": {
        "title": "Round Tray - Parametric - screw mounting",
        "fixed": {"mounting_system": '"screws"'},
        "keep_tabs": ["Screw tweaks"],
    },
    "snaps-original": {
        "title": "Round Tray - Parametric - original MultiBoard snaps",
        "fixed": {
            "mounting_system": '"snaps_multiboard"',
            "multiboard_generation": '"original"',
            "peg_spacing": "0",
            "multiboard_simplicity_top_snap": '"hooked"',
        },
        "keep_tabs": ["MultiBoard snap tweaks"],
    },
    "pegs-original": {
        "title": "Round Tray - Parametric - original MultiBoard pegs",
        "fixed": {
            "mounting_system": '"pegs_multiboard"',
            "multiboard_generation": '"original"',
            "peg_spacing": "0",
        },
        "keep_tabs": [],
    },
    "pushfit": {
        "title": "Round Tray - Parametric - original MultiBoard push-fit",
        "fixed": {
            "mounting_system": '"push_fit_multiboard"',
            "multiboard_generation": '"original"',
            "peg_spacing": "0",
        },
        "keep_tabs": [],
    },
}

SECTION_RE = re.compile(r"^/\*\s*\[(?P<name>[^\]]+)\]\s*\*/\s*$")
ASSIGN_RE = re.compile(r"^(?P<name>[A-Za-z_][A-Za-z0-9_]*)\s*=")


def make_listing(key: str) -> Path:
    cfg = LISTINGS[key]
    lines = SOURCE.read_text(encoding="utf-8").splitlines()

    hidden_index = next(i for i, line in enumerate(lines) if SECTION_RE.match(line) and "Hidden" in line)
    head, tail = lines[:hidden_index], lines[hidden_index:]

    out: list[str] = []
    moved: list[str] = []
    pending_comments: list[str] = []
    in_hidden_tab = False
    for line in head:
        section = SECTION_RE.match(line)
        if section:
            out += pending_comments
            pending_comments = []
            name = section.group("name").strip()
            in_hidden_tab = name in TWEAK_TABS and name not in cfg["keep_tabs"]
            out.append("/* [Hidden] */" if in_hidden_tab else line)
            continue
        if line.lstrip().startswith("//") and not in_hidden_tab:
            pending_comments.append(line)
            continue
        assign = ASSIGN_RE.match(line)
        if assign and assign.group("name") in cfg["fixed"]:
            name = assign.group("name")
            moved.append(f"{name} = {cfg['fixed'][name]};")
            pending_comments = []
            continue
        out += pending_comments
        pending_comments = []
        out.append(line)
    out += pending_comments

    missing = set(cfg["fixed"]) - {m.split(" ")[0] for m in moved}
    if missing:
        raise SystemExit(f"Parameters not found in {SOURCE.name}: {', '.join(sorted(missing))}")

    # Drop the "// Round Tray - Parametric" title line and give the listing its own title.
    if out and out[0].startswith("//"):
        out[0] = f"// {cfg['title']}"

    fixed_block = ["/* [Hidden] */", "", f"// Fixed for this listing (generated by tools/make_listing_scad.py {key})"]
    fixed_block += moved + [""]
    result = re.sub(r"\n{3,}", "\n\n", "\n".join(out + fixed_block + tail)) + "\n"

    OUTPUT_DIR.mkdir(parents=True, exist_ok=True)
    path = OUTPUT_DIR / f"round_tray-v9-{key}.scad"
    path.write_text(result, encoding="utf-8")
    return path


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("listing", nargs="?", choices=sorted(LISTINGS))
    parser.add_argument("--all", action="store_true", help="Write every listing")
    args = parser.parse_args()
    if not args.all and not args.listing:
        parser.error("give a listing or --all")
    for key in sorted(LISTINGS) if args.all else [args.listing]:
        print(make_listing(key))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
