---
title: openGrid snaps are drawn to the official dimensions and sit flush against the board
author: RobertB
date: 2026-12-30
branch: main
cost: { minutes: 9, tokens: 387032 }
id: l-eee56c49
scope: repo
status: active
replaces: l-e1f5ed54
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
The user wants the snaps to be the same as the official openGrid snaps, so a bin sits flush against the board. The snap is drawn from scratch with those dimensions instead of tuning the old one. The reference is the QuackWorks OpenSCAD version of David D's design (openGrid/opengrid-snap.scad, commit 4f34fce); the shape differs by less than 0.2 mm3 for Standard and Lite, Symmetric and Directional.

In the code: `opengrid_bare_snap()`, `og_octagon()`, `og_slot()` and `og_tab()`, the same in round_tray-v9.scad and in bin.scad of multiboard-bin-parametric. The wide corners go against the wall. Everything that locks is measured from the wall side, so a Lite snap is a full snap with the end in the board cut off.

## Tried and ruled out
- The snap inlined from opengrid-bins.scad: 25 mm wide in a 25 mm opening, springs of 1.1 mm instead of 0.7 mm, and corners that keep the bin about 0.1 mm off the board. It was also mounted back to front since v7.
- Scaling the full snap in height for Lite: the tabs end up on the rim of the board.
- The shorter Lite spring slots in newer QuackWorks commits (5c84f2e): a workaround for a mesh problem in CGAL, not a change of the design.

## Watch out
Not compared with David D's own files (MakerWorld 1179191), which have a newer Directional snap (v2.1, August 2025). Not confirmed with a real print yet. Part 5 of tools/check_fittings.py measures the fit.
