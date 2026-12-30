---
title: "openGrid snaps go with their wide corners against the bin wall, and Lite snaps are cut, not scaled"
author: RobertB
date: 2026-12-30
branch: main
cost: { minutes: 14, tokens: 419345 }
id: l-e1f5ed54
scope: repo
status: active
replaces: l-271d7e8a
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
The wide corners of an openGrid snap belong on the bin side and the body is 24.8 mm wide, as in the official openGrid code. A MakerWorld user reported on 2026-12-29 that the snaps were too big; they had been mounted back to front since v7. A Lite board is the front 4 mm of a standard board, so a Lite snap is the wall side of the full snap with the other end cut off.

In the code: `opengrid_bare_snap()` is authored with the wide corners at z = thickness, so the placement turns it with `rotate([0, 90, 180])`; `og_snap_width = 24.8`, `opengrid_snap_fitment = 0.56` keeps the tabs reaching as far out as the official 12.8 mm. The same code is in bin.scad of multiboard-bin-parametric.

## Tried and ruled out
- Only making the snap narrower: the wide corners (15.3 mm from the center) still do not pass the 14.2 mm the board leaves.
- Scaling the full snap in height for Lite: the tabs end up on the rim of the board instead of behind it.
- Scaling the large Directional tab for Lite: that also makes its locking side steeper. Only the entry ramp is shortened.

## Watch out
Not confirmed with a real print yet. Part 5 of tools/check_fittings.py measures the fit for all thicknesses and both snap bodies.
