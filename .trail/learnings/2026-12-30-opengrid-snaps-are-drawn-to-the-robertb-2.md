---
title: "openGrid snaps are drawn to the bare snap files of David D, the designer"
author: RobertB
date: 2026-12-30
branch: main
cost: { minutes: 9, tokens: 387032 }
id: l-af79cd74
scope: repo
status: active
replaces: l-eee56c49
src: agent
touches:
  - round_tray-v9.scad
  - tools/check_fittings.py
  - doc/plan-listings.md
  - AGENTS.md
  - doc/listing-screws-description.html
  - doc/photo-list-skadis.md
  - images/photos/grinder-on-table.jpeg
  - README.md
  - customizer.json
  - doc/lid-design.md
---

## Decided
The user wants the snaps to be the same as the official openGrid snaps, so a bin sits flush against the board. The reference is the designer's own files: MakerWorld 1179191, folder "Snap modeling files" (CC BY): Bare Snap, Bare Lite Snap, Bare Directional Snap v2.1 and Bare Directional Lite Snap v2. Our snap is drawn from scratch with those dimensions; the shape differs by at most 0.3 mm3 of 1900 to 3800.

The fit check compares the insertion with the original at every depth, within 0.2 mm3. The user found a 10% tolerance too wide, and the real difference is 0.1 at most.

In the code: `opengrid_bare_snap()`, `og_octagon()`, `og_slot()` and `og_tab()`, the same in round_tray-v9.scad and in bin.scad of multiboard-bin-parametric; `OG_ORIGINAL` in tools/check_fittings.py. The wide corners go against the wall.

## Tried and ruled out
- The QuackWorks OpenSCAD version as the reference: a community drawing with wider tabs, a flatter tab ramp and an older Directional snap that holds about half as firmly.
- The snap inlined from opengrid-bins.scad: too wide, stiff springs, mounted back to front since v7.
- Scaling the full snap in height for Lite: the tabs end up on the rim of the board.

## Watch out
There is no original 4 mm snap: ours is the 3.4 mm Lite snap with 0.6 mm added at the end in the board. Not confirmed with a real print yet.
