---
title: openGrid bins get Directional snaps in the top row and Symmetric snaps in the rows below
author: RobertB
date: 2026-12-31
branch: main
id: l-696af601
scope: repo
status: active
replaces: l-1c0908f3
src: agent
touches:
  - round_tray-v9.scad
  - tools/check_fittings.py
  - tests/test_connectors.py
  - README.md
---

## Decided
The user wants openGrid bins to work like the MultiBoard snaps: Directional snaps in the top row, ordinary Symmetric snaps in the rows below. Only standard 6.8 mm boards are supported. In a test print only the Directional snap held on its own; Symmetric and Lite snaps came out at once. Lite support and the choice of snap body are gone.

Print files for openGrid have support on with the slicer's default type, at the user's request.

In the code: `opengrid_bare_snap(directional)`, row 0 is the top row; `_with_auto_support()` in the 3MF generators.

## Tried and ruled out
- Only a top row, nothing below: the user wants snaps in the lower rows of high bins.
- Directional snaps in every row: the bin tilts in around the top row, so a lower one would have to go straight in. In a 2D simulation its spring bends 0.8 mm with 0.6 mm of space; with Symmetric snaps below it is 0.34 mm.
- Tab corners exactly on the face of the snap: rounding can leave two corners there and the mesh is not watertight.

## Watch out
- Command line slicing uses the Cool Plate (bed at 35 °C) unless the plate type is given: pass `--curr-bed-type "Textured PEI Plate"`. The first test print had bad undersides with it, so the support type is not proven to be the cause.
- Two rows on a real board, and the new support, are not tested yet.
