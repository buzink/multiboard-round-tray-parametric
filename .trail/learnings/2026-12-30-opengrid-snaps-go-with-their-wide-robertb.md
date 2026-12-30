---
title: openGrid snaps go with their wide corners against the bin wall
author: RobertB
date: 2026-12-30
branch: main
cost: { minutes: 14, tokens: 419345 }
id: l-271d7e8a
scope: repo
status: active
src: agent
touches:
  - doc/plan-listings.md
  - AGENTS.md
  - doc/listing-screws-description.html
  - round_tray-v9.scad
  - tools/check_fittings.py
  - doc/photo-list-skadis.md
  - images/photos/grinder-on-table.jpeg
  - README.md
  - customizer.json
  - doc/lid-design.md
---

## Decided
The wide corners of an openGrid snap belong on the bin side and the body is 24.8 mm wide, as in the official openGrid code. A MakerWorld user reported on 2026-12-29 that the snaps were too big; the snaps had been mounted back to front since v7.

In the code: `opengrid_bare_snap()` is authored with the wide corners at z = thickness, so the placement turns it with `rotate([0, 90, 180])`; `og_snap_width = 24.8`, `opengrid_snap_fitment = 0.56` keeps the tabs reaching as far out as the official 12.8 mm. The same code is in bin.scad of multiboard-bin-parametric.

## Tried and ruled out
Only making the snap narrower: the wide corners (15.3 mm from the center) still do not pass the 14.2 mm the board leaves.

## Watch out
Not confirmed with a real print yet. The Lite thicknesses (4 and 3.4 mm) scale the full snap in height, which puts the tabs at the wrong height for a Lite board; that is not fixed. Part 5 of tools/check_fittings.py covers the standard board only.
