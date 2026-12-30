#!/usr/bin/env python3
"""Check the fitting layout of round_tray-v9.scad and render every mounting system.

Run after every change to round_tray-v9.scad:

    python3 tools/check_fittings.py

Part 1 asks OpenSCAD for the computed layout of each mounting system, number of fittings
setting, diameter and fitting spacing, and checks these rules:

- the pitch is a multiple of the base pitch (peg_spacing, or the default of the system);
- maximum uses the base pitch, normal doubles it from 3 fittings on, minimum uses the fewest
  fittings (at least 2) with no pitch wider than max_fitting_distance;
- every fitting keeps fitting_edge_clearance free to both sides of the back block;
- every bin has at least one fitting.

Part 2 renders every mounting system once and fails on any OpenSCAD warning or error.

Part 3 renders the bin with the lid on for a low bin (with a raised back, with and without the
grip tab), a low bin with screws (a higher back block), a tall bin and a small bin, and checks
the lid's size:

- the top plate is as wide as the bin's outside and reaches the front of the bin (plus the grip
  tab, when lid_tab is on);
- on tall bins the top plate covers the back block; on low bins it leaves lid_clearance free
  around the raised back and still reaches up to it;
- the skirt is lid_clearance smaller per side than the cavity; on low bins it is open at the
  back and stops lid_skirt_depth before the back block;
- the lid lies upside down on the bed, beside the bin, without touching it.

Part 4 renders the bin with screws for every exported diameter and measures, in the mesh, how much
material each screw head rests on: at least 3 mm all around every screw hole. With less, the head
recess goes through the back wall and the screw does not hold the bin. It also checks that the head
recess leaves the front wall whole, and that a bin too narrow for the screw head has its one screw
above the rim. Small bins are checked at the lowest and highest exported height too.
Part 5 pushes a bin with openGrid snaps into a reference board (standard, or Lite for the thin
snaps) and measures how much the two overlap on the way in: only the snap tabs may touch. This
fails when the snaps are mounted back to front, are too wide, or have their tabs at the wrong height.

Exits with status 1 when a check fails.
"""
import argparse
import math
import os
import re
import subprocess
import sys
import tempfile
from concurrent.futures import ThreadPoolExecutor
from itertools import product
from pathlib import Path

REPO = Path(__file__).resolve().parent.parent
SCAD = REPO / "round_tray-v9.scad"
SYSTEMS = ["pegs_round", "pegs_multiboard", "push_fit_multiboard", "snaps_multiboard",
           "hooks_skadis", "opengrid_snap", "rails_lite_multibin", "multiconnect", "screws"]
MODES = ["minimum", "normal", "maximum"]
DIAMETERS = [30, 60, 125.4, 200, 400]
SPACINGS = [0, 30]
EPS = 1e-6
MIN_EDGE = 3.0  # agreed minimum free space between a fitting and the wall edge, in mm

ECHO_SCAD = """include <{scad}>
c = mounting_system == "snaps_multiboard" ? [multiboard_snap_base_cols, multiboard_snap_cols, multiboard_snap_spacing_x, multiboard_snap_size] :
    mounting_system == "opengrid_snap" ? [opengrid_snap_base_cols, opengrid_snap_cols, opengrid_snap_spacing_x, og_snap_width] :
    mounting_system == "hooks_skadis" ? [skadis_base_cols, skadis_cols, skadis_spacing_x, skadis_hook_width] :
    mounting_system == "push_fit_multiboard" ? [push_fit_base_cols, push_fit_cols, push_fit_spacing_x, push_fit_diameter] :
    mounting_system == "rails_lite_multibin" ? [rail_base_cols, rail_cols, rail_spacing_x, rail_back_width] :
    [peg_base_cols, peg_cols, peg_spacing_x, peg_like_mount_w];
echo(str("LAYOUT ", peg_spacing_effective, " ", c[0], " ", c[1], " ", c[2], " ", c[3], " ",
    cube_width, " ", fitting_edge_clearance, " ", max_fitting_distance));
"""


SCREW_DIAMETERS = [11 + 10 * i for i in range(20)] + [400]
SCREW_CASES = ([(d, m, 40) for d in SCREW_DIAMETERS for m in ["minimum", "normal", "maximum"]]
               + [(d, "normal", h) for d in [11, 16, 17, 21, 31] for h in [3, 100]])
MIN_SCREW_MATERIAL = 3.0  # mm between the bottom of the screw head recess and the back of the bin
SCREW_TOL = 0.02  # mm; the recess is cut 0.01 mm deeper to avoid coincident faces

SCREW_SCAD = """include <{scad}>
echo(str("SCREWS ", peg_cols, " ", peg_spacing_x, " ", screw_row_count, " ", peg_spacing_effective, " ",
    screw_top_row_z, " ", screw_hole_width, " ", screw_head_hole_width, " ", height, " ",
    bottom_thickness_safe, " ", wall_thickness));
"""


LID_BINS = {  # name: (inner_diameter, inner_height, grip tab, mounting system)
    "low": (125.4, 20, True, "opengrid_snap"),
    "low-no-tab": (125.4, 20, False, "opengrid_snap"),
    "low-screws": (200, 30, True, "screws"),
    "tall": (60, 60, True, "pegs_round"),
    "small": (30, 15, True, "snaps_multiboard"),
}
LID_TOL = 0.02  # mm; rounding of the STL coordinates

LID_SCAD = """include <{scad}>
echo(str("LID ", outer_radius, " ", inner_radius, " ", cube_x, " ", cube_depth, " ", cube_width, " ",
    bin_half_width, " ", lid_clearance, " ", lid_thickness, " ", lid_skirt_depth_safe, " ",
    lid_tab_length, " ", lid_gap, " ", lid_has_raised_back ? 1 : 0, " ", lid_skirt_back_x));
"""


def openscad(args):
    return subprocess.run(["openscad", *args], capture_output=True, text=True)


def layout(echo_file, out_dir, system, mode, diameter, spacing):
    out = Path(out_dir) / f"{system}-{mode}-{diameter}-{spacing}.echo"
    result = openscad(["-o", str(out),
                       "-D", f'mounting_system="{system}"', "-D", f'number_of_fittings="{mode}"',
                       "-D", f"inner_diameter={diameter}", "-D", f"peg_spacing={spacing}",
                       str(echo_file)])
    text = out.read_text() if out.exists() else result.stderr
    match = re.search(r"LAYOUT ([^\"]+)", text)
    return match.group(1).split() if match else None


def check_layout(case, values):
    system, mode, diameter, spacing = case
    if values is None:
        return ["no layout echoed"]
    base_pitch, base_cols, cols, pitch, fit_w, mount_w, clearance, max_distance = map(float, values)
    errors = []
    if cols >= 2:
        if abs(pitch / base_pitch - round(pitch / base_pitch)) > EPS:
            errors.append(f"pitch {pitch} is not a multiple of {base_pitch}")
        if mode == "maximum" and abs(pitch - base_pitch) > EPS:
            errors.append(f"maximum pitch {pitch} != {base_pitch}")
        expected = 2 * base_pitch if base_cols >= 3 else base_pitch
        if mode == "normal" and abs(pitch - expected) > EPS:
            errors.append(f"normal pitch {pitch} != {expected}")
        if mode == "minimum":
            span = mount_w - fit_w - 2 * clearance
            fewest = max(2, math.ceil(span / max_distance) + 1)
            if pitch > max_distance and base_pitch <= max_distance:
                errors.append(f"minimum pitch {pitch} > {max_distance}")
            if cols != fewest:
                errors.append(f"minimum has {cols:g} fittings, expected {fewest}")
    if cols >= 1:
        edge = (mount_w - ((cols - 1) * pitch + fit_w)) / 2
        if edge < MIN_EDGE - EPS:
            errors.append(f"edge clearance {edge:.2f} < {MIN_EDGE}")
    else:
        errors.append("no fitting")
    return errors


def render(out_dir, system):
    out = Path(out_dir) / f"{system}.stl"
    result = openscad(["-o", str(out), "-D", f'mounting_system="{system}"',
                       "-D", 'number_of_fittings="minimum"', str(SCAD)])
    problems = [line for line in result.stderr.splitlines()
                if re.search(r"WARNING|ERROR", line) and "NoError" not in line]
    if result.returncode != 0 and not problems:
        problems.append(f"openscad exited with {result.returncode}")
    return problems


def stl_vertices(path):
    return [tuple(map(float, line.split()[1:4]))
            for line in Path(path).read_text().splitlines() if line.lstrip().startswith("vertex")]


def bbox(points):
    return [(min(p[i] for p in points), max(p[i] for p in points)) for i in range(3)]


def check_lid(lid_file, out_dir, bin_name):
    diameter, inner_height, tab_on, system = LID_BINS[bin_name]
    out = Path(out_dir) / f"lid-{bin_name}.stl"
    result = openscad(["-o", str(out), "--export-format", "asciistl",
                       "-D", "lid_enabled=true", "-D", f'mounting_system="{system}"',
                       "-D", f"inner_diameter={diameter}", "-D", f"inner_height={inner_height}",
                       "-D", f"lid_tab={str(tab_on).lower()}", str(lid_file)])
    errors = [line for line in result.stderr.splitlines()
              if re.search(r"WARNING|ERROR", line) and "NoError" not in line]
    match = re.search(r"LID ([^\"]+)", result.stderr)
    if errors or not match or not out.exists():
        return errors or ["no lid values echoed"]
    (r_out, r_in, cube_x, cube_depth, cube_w, half_w, clearance, thickness, skirt, tab, gap,
     raised, skirt_back_x) = map(float, match.group(1).split())
    if tab != (4 if tab_on else 0):
        errors.append(f"tab length {tab} with lid_tab={tab_on}")
    if bool(raised) != (bin_name != "tall"):
        errors.append(f"raised back is {bool(raised)} for a {bin_name} bin")
    # The lid is everything beside the bin on the +y side; centre it on its own axis.
    center_y = 2 * half_w + gap
    lid = [(x, y - center_y, z) for x, y, z in stl_vertices(out) if y > half_w + gap / 2]
    if not lid:
        return ["no lid found beside the bin"]
    if min(y for _, y, _ in lid) + center_y < half_w + gap - LID_TOL:
        errors.append("lid touches the bin")
    plate_pts = [p for p in lid if p[2] <= thickness + LID_TOL]
    plate = bbox(plate_pts)
    skirt_box = bbox([p for p in lid if p[2] > thickness + LID_TOL])
    skirt_r = r_in - clearance
    checks = [
        ("plate width", plate[1][1] - plate[1][0], 2 * (r_out if raised else half_w)),
        ("plate front", plate[0][0], -r_out - tab),
        ("skirt width", skirt_box[1][1] - skirt_box[1][0], 2 * skirt_r),
        ("skirt front", skirt_box[0][0], -skirt_r),
        ("skirt back", skirt_box[0][1], min(skirt_back_x, skirt_r) if raised else skirt_r),
        ("lid bottom", plate[2][0], 0),
        ("lid top", skirt_box[2][1], thickness + skirt),
    ]
    if raised:
        # No part of the top plate lies on the raised back or within lid_clearance of it.
        for x, y, _ in plate_pts:
            if x > cube_x and abs(y) < cube_w / 2 + clearance - LID_TOL \
                    and math.hypot(x, y) > r_in - clearance + LID_TOL:
                errors.append(f"top plate overlaps the raised back at ({x:.2f}, {y:.2f})")
                break
        if plate[0][1] < r_in - clearance - LID_TOL:
            errors.append(f"top plate stops at {plate[0][1]:.3f}, short of the raised back")
    else:
        checks.append(("plate back", plate[0][1], cube_x + cube_depth))
    for name, got, want in checks:
        if abs(got - want) > LID_TOL:
            errors.append(f"{name} {got:.3f} != {want:.3f}")
    return errors


def back_material(triangles, y, z):
    """Thickness in mm of the last solid part along +x at (y, z), 0 when the ray hits nothing."""
    hits = set()
    for a, b, c in triangles:
        if not (min(a[1], b[1], c[1]) <= y <= max(a[1], b[1], c[1])
                and min(a[2], b[2], c[2]) <= z <= max(a[2], b[2], c[2])):
            continue
        det = (b[1] - a[1]) * (c[2] - a[2]) - (c[1] - a[1]) * (b[2] - a[2])
        if abs(det) < 1e-9:
            continue
        u = ((y - a[1]) * (c[2] - a[2]) - (c[1] - a[1]) * (z - a[2])) / det
        v = ((b[1] - a[1]) * (z - a[2]) - (y - a[1]) * (b[2] - a[2])) / det
        if u >= 0 and v >= 0 and u + v <= 1:
            x = a[0] + u * (b[0] - a[0]) + v * (c[0] - a[0])
            if x > 0:
                hits.add(round(x, 4))
    hits = sorted(hits)
    return hits[-1] - hits[-2] if len(hits) >= 2 else 0


def check_screws(screw_file, out_dir, case):
    diameter, mode, inner_height = case
    out = Path(out_dir) / f"screws-{diameter}-{mode}-{inner_height}.stl"
    result = openscad(["-o", str(out), "--export-format", "asciistl",
                       "-D", 'mounting_system="screws"', "-D", f'number_of_fittings="{mode}"',
                       "-D", f"inner_diameter={diameter}", "-D", f"inner_height={inner_height}",
                       str(screw_file)])
    errors = [line for line in result.stderr.splitlines()
              if re.search(r"WARNING|ERROR", line) and "NoError" not in line]
    match = re.search(r"SCREWS ([^\"]+)", result.stderr)
    if errors or not match or not out.exists():
        return errors or ["no screw values echoed"]
    (cols, pitch, rows, row_pitch, top_z, hole_d, head_d, rim_z, floor_z,
     wall) = map(float, match.group(1).split())
    points = stl_vertices(out)
    triangles = [points[i:i + 3] for i in range(0, len(points), 3)]
    ring = (hole_d + head_d) / 4  # halfway between the edge of the hole and the edge of the head
    for col, row in product(range(int(cols)), range(int(rows))):
        y0, z0 = (col - (cols - 1) / 2) * pitch, top_z - row * row_pitch
        angles = [math.radians(7 + 30 * i) for i in range(12)]
        material = min(back_material(triangles, y0 + ring * math.cos(a), z0 + ring * math.sin(a))
                       for a in angles)
        if material < MIN_SCREW_MATERIAL - SCREW_TOL:
            errors.append(f"{material:.2f} mm behind the screw head at y {y0:g}, z {z0:g}, "
                          f"expected {MIN_SCREW_MATERIAL:g}")
    if diameter < head_d and (rows != 1 or top_z - head_d / 2 < rim_z):
        errors.append("the screw head does not fit in the bin, but the screw is not above the rim")
    # The front wall seen from the front, at five heights across the width of the screw head.
    mirrored = [[(-x, y, z) for x, y, z in t] for t in triangles]
    half = min(head_d, diameter) / 2 - 0.3
    heights = [floor_z + (rim_z - floor_z) * f for f in (0.07, 0.3, 0.5, 0.7, 0.93)]
    front = min(back_material(mirrored, half * f + 0.01, z) for f in (0, 0.5, 0.9) for z in heights)
    if front < wall - SCREW_TOL:
        errors.append(f"front wall is {front:.2f} mm thick, expected {wall:g}")
    return errors


# openGrid fit: bins pushed into a reference board, drawn here from the openGrid board profile
# and not with the modules of the model.
OG_CASES = [(body, thickness) for body in ("Symmetric", "Directional") for thickness in (6.8, 4, 3.4)]
OG_LITE_BOARD = 4  # mm; a Lite board is the front of a standard board, for the 4 and 3.4 mm snaps
OG_DEPTHS = [0, 0.5, 1, 1.5, 2, 3, 4, 5, 6]  # mm between the bin and the front of the board
OG_SCAD = """include <{scad}>
echo(str("OPENGRID ", cube_x + cube_depth, " ", opengrid_snap_cols, " ", opengrid_snap_spacing_x, " ",
    opengrid_snap_rows, " ", opengrid_snap_spacing_z, " ", opengrid_snap_row_start_z + 0.3));
"""
OG_BOARD = """
// [depth, half width of the opening, half diagonal of the opening] of a standard 6.8 mm board
profile = [[0, 12.9, 15.629], [0.4, 12.5, 15.229], [1.4, 12.5, 14.229], [2.4, 13.2, 14.229],
    [4.4, 13.2, 14.229], [5.4, 12.5, 14.229], [6.4, 12.5, 15.229], [6.8, 12.9, 15.629]];
module stack(i, turn) for (n = [0:len(profile) - 2]) hull() for (p = [profile[n], profile[n + 1]])
    translate([0, 0, p[0]]) rotate(turn) linear_extrude(0.0001, center = true) square(2 * p[i], center = true);
module cell(board) difference() {
    translate([-14, -14, 0]) cube([28, 28, board]);
    intersection() { stack(1, 0); stack(2, 45); }
}
"""


def check_opengrid(tmp, body, thickness):
    """Overlap in mm3 per snap while the bin goes into the board: the same as with the original snap."""
    source, stl = (Path(tmp) / f"opengrid-{body}-{thickness}.{ext}" for ext in ("scad", "stl"))
    source.write_text(OG_SCAD.format(scad=SCAD))
    result = openscad(["-o", str(stl), "-D", 'mounting_system="opengrid_snap"',
                       "-D", f'opengrid_snap_body="{body}"',
                       "-D", f"opengrid_snap_thickness={thickness}", str(source)])
    match = re.search(r"OPENGRID ([^\"]+)", result.stderr)
    if not match or not stl.exists():
        return ["no openGrid values echoed"]
    wall_x, cols, pitch_y, rows, pitch_z, z0 = map(float, match.group(1).split())
    centers = [((c - (cols - 1) / 2) * pitch_y, z0 + r * pitch_z)
               for c in range(int(cols)) for r in range(int(rows))]
    if not centers:
        return ["no snaps"]

    board = OG_LITE_BOARD if thickness < 6.8 else 6.8

    def overlap(depth):
        case, out = (Path(tmp) / f"og-{body}-{thickness}-{depth}.{ext}" for ext in ("scad", "stl"))
        cells = " ".join(f"translate([{wall_x + depth}, {y}, {z}]) rotate([0, 90, 0]) cell({board});" for y, z in centers)
        case.write_text(f'{OG_BOARD}intersection() {{ import("{stl}"); union() {{ {cells} }} }}\n')
        run = openscad(["-o", str(out), "--export-format", "asciistl", str(case)])
        if "object is empty" in run.stderr:
            return 0
        if run.returncode != 0 or not out.exists():
            raise RuntimeError(run.stderr[-300:])
        points = [tuple(map(float, line.split()[1:4])) for line in out.read_text().splitlines()
                  if line.lstrip().startswith("vertex")]
        return abs(sum(a[0] * (b[1] * c[2] - b[2] * c[1]) - a[1] * (b[0] * c[2] - b[2] * c[0])
                       + a[2] * (b[0] * c[1] - b[1] * c[0])
                       for a, b, c in zip(*[iter(points)] * 3))) / 6 / len(centers)

    volumes = [overlap(d) for d in OG_DEPTHS]
    if os.environ.get("OG_VERBOSE"):
        print(body, thickness, len(centers), "snaps", [round(v, 1) for v in volumes])
    original = OG_ORIGINAL[body, "Lite" if thickness < 6.8 else "Standard"]
    return [f"{depth} mm before the board the snap overlaps it by {got:.1f} mm3, the original by {want:g}"
            for depth, got, want in zip(OG_DEPTHS, volumes, original) if abs(got - want) > OG_TOL]


# Overlap in mm3 per snap at each of OG_DEPTHS, measured in this test with the bare snaps of David D
# (https://makerworld.com/models/1179191: Bare Snap, Bare Lite Snap, Bare Directional Snap v2.1 and
# Bare Directional Lite Snap v2). At depth 0 there is none: the bin sits flush against the board.
OG_ORIGINAL = {
    ("Symmetric", "Standard"): [0.0, 3.5, 8.4, 11.1, 7.8, 0, 0, 0, 0],
    ("Symmetric", "Lite"): [0.0, 3.5, 8.2, 9.8, 5.9, 0, 0, 0, 0],
    ("Directional", "Standard"): [0.0, 9.1, 20.6, 28.2, 28.8, 21.2, 13.3, 3.8, 0],
    ("Directional", "Lite"): [0.0, 6.2, 13.8, 17.1, 13.3, 1.4, 0, 0, 0],
}
OG_TOL = 0.2  # mm3; a snap that is 0.01 mm too wide already differs more


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--no-render", action="store_true", help="skip parts 2 to 5 (renders)")
    args = parser.parse_args()
    jobs = os.cpu_count() or 4
    failed = 0
    with tempfile.TemporaryDirectory() as tmp:
        echo_file = Path(tmp) / "layout.scad"
        echo_file.write_text(ECHO_SCAD.format(scad=SCAD))
        cases = list(product(SYSTEMS, MODES, DIAMETERS, SPACINGS))
        with ThreadPoolExecutor(jobs) as pool:
            values = list(pool.map(lambda c: layout(echo_file, tmp, *c), cases))
        for case, vals in zip(cases, values):
            errors = check_layout(case, vals)
            if errors:
                failed += 1
                print("FAIL layout", *case, "-", "; ".join(errors))
        print(f"Layout: {len(cases) - failed}/{len(cases)} cases pass")
        if not args.no_render:
            with ThreadPoolExecutor(jobs) as pool:
                results = list(pool.map(lambda s: render(tmp, s), SYSTEMS))
            for system, problems in zip(SYSTEMS, results):
                if problems:
                    failed += 1
                    print("FAIL render", system, "-", "; ".join(problems[:3]))
            print(f"Render: {sum(1 for p in results if not p)}/{len(SYSTEMS)} mounting systems clean")
            lid_file = Path(tmp) / "lid.scad"
            lid_file.write_text(LID_SCAD.format(scad=SCAD))
            with ThreadPoolExecutor(jobs) as pool:
                lid_results = list(pool.map(lambda b: check_lid(lid_file, tmp, b), LID_BINS))
            for name, problems in zip(LID_BINS, lid_results):
                if problems:
                    failed += 1
                    print("FAIL lid", name, "-", "; ".join(problems[:3]))
            print(f"Lid: {sum(1 for p in lid_results if not p)}/{len(LID_BINS)} cases pass")
            screw_file = Path(tmp) / "screws.scad"
            screw_file.write_text(SCREW_SCAD.format(scad=SCAD))
            with ThreadPoolExecutor(jobs) as pool:
                screw_results = list(pool.map(lambda c: check_screws(screw_file, tmp, c), SCREW_CASES))
            for case, problems in zip(SCREW_CASES, screw_results):
                if problems:
                    failed += 1
                    print("FAIL screws", *case, "-", "; ".join(problems[:3]))
            print(f"Screws: {sum(1 for p in screw_results if not p)}/{len(SCREW_CASES)} cases pass")
        if not args.no_render:
            with ThreadPoolExecutor(len(OG_CASES)) as pool:
                og_results = list(pool.map(lambda c: check_opengrid(tmp, *c), OG_CASES))
            for case, problems in zip(OG_CASES, og_results):
                if problems:
                    failed += 1
                    print("FAIL openGrid fit", *case, "-", "; ".join(problems))
            print(f"openGrid fit: {sum(1 for p in og_results if not p)}/{len(OG_CASES)} snaps pass")
    sys.exit(1 if failed else 0)


if __name__ == "__main__":
    main()
