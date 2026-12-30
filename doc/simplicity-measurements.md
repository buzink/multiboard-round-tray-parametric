# MultiBoard Simplicity update: measurements of the new plates

> **Update, 31 Dec 2026:** the snaps and plate holes are now drawn to the exact dimensions of the official files, and `tests/` compares them. Corrections to the text below: the thread has a pitch of 3.125 mm (not 3), also on the original plates; the original plates in the MultiBuild library are 6.2 mm thick (not 6.4); and the `original` snaps, pegs and bottom no longer have the v8 geometry.

Measured on 18 Dec 2026 from the official STL files (version 1.0.0), downloaded from multibuild.io:

| File in `reference/simplicity/` | Original download |
|---|---|
| `medium_plate_8x8.stl` | 8x8 MU - Center Grid Interfitted - Medium MultiBoard Plate - 3012255_1.0.0.stl |
| `large_plate_4x4.stl` | 8x8 MU (4x4 LU) - Center Grid Interfitted - Large MultiBoard Plate - 3010159_1.0.0.stl |

Scripts: `tools/simplicity/` (run with `.venv/bin/python`; needs numpy, trimesh, shapely, rtree). Section plot: `doc/simplicity_snap_hole_sections.png`.

All values in mm. z = 0 is the back of the plate, z = 6.2 the front. Hole profiles are symmetric around z = 3.1, so both faces of a plate are identical.

## Plate

| | Original | Simplicity |
|---|---|---|
| Thickness | 6.4 | **6.2** |
| Grid | 25 | 25 (unchanged) |
| Small (thread) holes | on grid points | on grid points (unchanged) |
| Medium snap holes | grid + 12.5 | grid + 12.5 (unchanged) |
| Large plate snap holes | | 50 grid, centered between 2x2 small holes |

## Medium snap hole

Irregular octagon ("more square"): long flat sides on the X and Y axes, short diagonal sides. Distances are from the hole center to the face (half of the flat-to-flat width).

| z | Flat side | Diagonal side | Flat-side half-length | What |
|---|---|---|---|---|
| 0.0 and 6.2 | 10.68 | 11.68 | 5.838 | surface |
| 0.0 to 1.2 | 10.68 to 9.50 | 11.68 to 10.50 | | 45° entry chamfer |
| 1.2 to 1.6 | **9.50** | **10.50** | 5.349 | narrowest part (flat-to-flat **19.0**) |
| 1.6 to 2.8 | 9.50 to 10.70 | | | 45° slope into groove |
| 2.8 to 3.4 | **10.70** | | | groove bottom (flat-to-flat **21.4**) |
| 3.4 to 4.6 | 10.70 to 9.50 | | | 45° slope out of groove |
| ~2.0 to ~4.2 | | **11.70** | | corner pocket, straight walls, 4.0 wide, 1.2 deep |
| 4.6 to 5.0 | 9.50 | 10.50 | | narrowest part |
| 5.0 to 6.2 | 9.50 to 10.68 | 10.50 to 11.68 | | 45° entry chamfer |

Outline points of one quadrant (x, y relative to hole center):

- z = 0 (surface): (10.680, 5.838), (5.838, 10.680)
- z = 1.4 (narrowest): (9.500, 5.349), (5.349, 9.500)
- z = 3.1 (groove center): (10.700, 5.349), (9.500, 5.349), (8.980, 5.869), (8.980, 6.152), (9.687, 6.859), (6.859, 9.687), (6.152, 8.980), (5.869, 8.980), (5.349, 9.500), (5.349, 10.700)

The groove is a V-shape (45°, 0.6 flat) in the flat sides; the corner pockets are rectangular slots in the diagonal sides.

## Large snap hole (Large plate)

Same profile as the medium hole, with each flat side 25 longer (every coordinate +12.5 on the flat sides): flat side 23.18 at the surface, 22.00 at the narrowest part (flat-to-flat 44.0), 23.20 in the groove (46.4). Corner points (23.180, 18.338) at the surface and (22.000, 17.849) at the narrowest part. The corner pockets are the same 4.0 wide and 1.2 deep (29.378 from the center along the diagonal).

## Small thread hole (same on both plates)

| z | Diameter | What |
|---|---|---|
| 0.0 to 0.3 | 9.35 | counterbore |
| 0.3 to 1.6 | 9.35 to 7.0 | 45° chamfer (bigger than before) |
| 2.0 to 4.2 | 6.0 minor / 7.0 major | thread, pitch about 3 (unchanged) |
| 4.6 to 5.9 | 7.0 to 9.35 | 45° chamfer |
| 5.9 to 6.2 | 9.35 | counterbore |

Original plate: 7.5 at the surface, 6.0 in the middle, thread 7.0 / pitch 3.

## Official snaps (measured)

Files in `reference/simplicity/` (all version 1.0.0): `medium_snap_hooked_thread.stl` (3015469), `medium_snap_click_thread.stl` (3017308), `large_snap_hooked_4thread.stl` (3015448), `pegclick_hook_25mm.stl` (3012897), `thread_locked_hook_25mm.stl` (3017155). Section plots: `doc/simplicity_snap_sections.png`, `doc/simplicity_pegclick_compare.png`. Script: `tools/simplicity/measure_snap.py`.

Snap z = 0 is the face that sits flush with the plate front; the snap is **6.0** deep (plate 6.2, so 0.2 short at the back). Values are distance from the center to the outside.

| z (from front) | Hole flat / diag | Click snap flat / diag | Hooked snap: top (+y) / bottom (-y) / sides / diag |
|---|---|---|---|
| 0.0 to 0.4 | 10.68 to 10.28 / 11.68 | 10.31 to 10.39 / 11.39 | same as click |
| 0.4 to 1.4 | 45° chamfer | 45° (follows chamfer, 0.1 to 0.3 gap) | same |
| 1.4 to 1.6 | 9.50 / 10.50 (narrowest) | 9.40 / 10.40 | 9.40 / 9.40 / 9.40 / 10.40 |
| 2.0 | 9.90 | **9.67** (click bump) | 9.92 / 9.87 / 9.40 / 10.52 |
| 2.8 to 3.4 | 10.70 / 11.70 (groove, corner pocket) | 9.54 to 9.48 / 10.40 | **10.60** (hook) / 9.78 / 9.40 / **11.03** |
| 4.0 | 9.90 | 9.32 / 10.32 | 10.08 / 9.60 / 9.40 / 10.68 |
| 4.6 to 5.0 | 9.50 (narrowest) | 9.27 to 9.23 | 9.48 / 9.26 / 9.40 / 10.40 |
| 5.0 to 6.0 | chamfer back out | 9.23 to 9.14, small chamfer | 9.5 to 10.1 / 9.07 to 8.6 / 9.4 to 9.0 / 10.5 to 10.8 |

- **Click snap:** a tapered octagon (18.8 flat-to-flat at the narrowest part, 0.1 clearance per side) with a small bump on every flat side at z about 2.0 (9.67, so 0.17 interference with the 9.50 narrow ring). It clicks past the narrow ring into the groove. Flexing comes from the thin wall around the thread.
- **Hooked snap:** on the top side (+y) a hook fills the groove (10.60 vs 10.70, z 1.6 to 4.6, 45° flanks) and the back part widens again to 10.1; the bottom side (-y) tapers from 9.87 to 8.6 so the snap can be tilted in, top first. The diagonal corners get ribs (11.03) into the corner pockets (11.70) at z 2.0 to 4.0. Hook on top = carries load downward.
- **Inside:** medium thread, about 15.0 minor / 15.4 major diameter (r 7.50 to 7.71), through the full 6.0. A 0.5 x 1.2 slot at (0, 9.25) on the front face marks the top. The hooked snap also has two diagonal slots (3.4 x 3.4 bounding box) at the top corners on the front face.
- **Large hooked snap (4 medium + 1 small thread):** same profile, flat sides +12.5: narrowest 22.0 (hole) vs 21.9 to 22.05 (snap), hook 23.10 vs groove 23.20, corners 28.70 vs pocket 29.38, depth 6.0.

## PegClick (measured)

The new 25 mm PegClick hook is 5.8 thick (z) and the plate part is 6.2 deep (x 0 to 6.2). Upper latch: y -2.0 to -8.3, lower click leg: y -28.3 to -35.5 (bottom edges 27.2 apart). The v8 `multiboard_peg_mounts` polyhedron has its two parts 25 apart (z 0 to 7.8 and 25 to 32.7) with a different latch shape, see `doc/simplicity_pegclick_compare.png`. **The v8 peg looks different from the new PegClick** (orientation in the comparison is a best guess; confirm with a test print). The new profile can replace it the same way as now (inline polyhedron or a 2D profile extruded 5.8).

## What this means for `round_tray-v9.scad`

1. **`snaps_multiboard` does not fit the new plates.** Build the new snap from the measured official snap above (click variant is simplest for a bin: straight push-in, all snaps in a row work together; hooked needs tilting and only one row of hooks). The current `snapConnectBacker` body is 21.15 flat-to-flat (regular octagon, circumradius 11.4465) and gets wider toward the plate. The new hole is only 19.0 at its narrowest point. The original system gripped the back edge of the plate; the new one grips the groove in the middle of the hole. A new snap module is needed, based on the profile above: body about 18.8 flat-to-flat (19.0 minus clearance), with flexing latches that click into the 21.4 groove at z 2.8 to 3.4 measured from the plate front.
2. **`bottom_type = "multiboard"` must get a new hole pattern:** 6.2 thick (bottom thickness), the irregular octagon with groove for the snap holes, and the 9.35 chamfered thread holes. A 50 mm "large" variant can use the same module with a parameter for the flat length. Done in v9: `mb_simplicity_snap_hole()` and `mb_simplicity_thread_hole()`; the bottom is forced to 6.2 thick, `multiboard_plate_grid` picks Medium (25) or Large (50, every quadrant of the hole moved out 12.5). The rendered holes match the official plates within about 0.03 mm. The groove is 0.05 longer than the flat side at each end, otherwise its end faces nearly coincide with the octagon corners and the mesh is not watertight. `original` keeps the v8 bottom (identical volume).
3. **`pegs_multiboard` (PegClick):** the small hole is unchanged apart from the chamfer, but the official PegClick shape differs from the v8 polyhedron (see above). Done in v9: `multiboard_pegclick_mount()` is the plate part of the official 25 mm PegClick hook (cut at 6.2 + 0.3 overlap into the wall), so it ends flush with the back of the plate. `original` keeps the v8 peg.
4. **`push_fit_multiboard`:** the push-fit relied on the original large-hole geometry; it most likely does not fit. Confirm with a test print.

## Snap spacing check (v9)

- Snap holes on the Simplicity Medium Plate are on a 25 x 25 grid (measured: x and y pitch 25.000), the same as the original plate.
- Rendered v9 bin (150 mm, 60 mm high, all fittings): snap centers 25.0 apart horizontally and 25.0 vertically, for both generations.
- Simplicity top row: `multiboard_simplicity_top_snap = "hooked"` (default) puts `mb_simplicity_hooked_snap` on the top row only, with the hook pointing up; all lower rows are `mb_simplicity_click_snap`. This mirrors the original `multiboard_snap_type`, which also only changes the top row.
