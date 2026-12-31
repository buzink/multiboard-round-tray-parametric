---
title: "openGrid bins only get the Directional snap for standard boards, in one row at the top"
author: RobertB
date: 2026-12-31
branch: main
id: l-1c0908f3
scope: repo
status: active
replaces: l-eee56c49
src: agent
touches:
  - round_tray-v9.scad
  - tools/check_fittings.py
  - tests/test_connectors.py
  - README.md
---

## Decided
After a test print on a real board the user kept only the Directional snap for a standard 6.8 mm board. It was the only one that held; the Symmetric snap and both Lite snaps came out at once. Lite support and the choice of snap body are gone from both bin models. The snap is still drawn to David D's own file (Bare Directional Snap v2.1, CC BY).

The snaps sit in one row at the top of the bin. Print files for openGrid have support on, with the slicer's default type, at the user's request.

In the code: `opengrid_bare_snap()`, `opengrid_snap_rows` (0 or 1), `og_tab()`; `_with_auto_support()` in the 3MF generators.

## Tried and ruled out
- Directional snaps in every row: the snap tilts in around its rigid top tab, and a second row would have to go straight in. In a 2D simulation its spring then bends 0.8 mm with 0.6 mm of space behind it; one row needs 0.3 mm.
- Symmetric snaps in the lower rows, as before: they do not hold.
- Support of the normal type, from the bed only: the undersides were still bad. That print was also sliced for a Cool Plate (bed at 35 °C, not 55 °C), so the support type is not proven to be the cause.
- Tab corners exactly on the face of the snap: rounding can leave two corners there and the mesh is not watertight. It passed or failed by luck with other sizes.

## Watch out
- Command line slicing uses the Cool Plate unless the plate type is given: pass `--curr-bed-type "Textured PEI Plate"`.
- A high bin hangs on its top row only. That is not tested with a load.
- The new support setting is not printed yet.
