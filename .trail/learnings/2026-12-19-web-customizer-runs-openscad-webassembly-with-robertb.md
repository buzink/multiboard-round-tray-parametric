---
title: Web customizer runs OpenSCAD WebAssembly with BOSL2 pinned per model
author: RobertB
date: 2026-12-19
branch: main
cost: { minutes: 1, tokens: 1821 }
id: l-779f61d3
scope: repo
status: active
src: agent
---

## Decided
- The web customizer (public/) is our own small UI on the OpenSCAD WebAssembly build that the OpenSCAD Playground uses, not an embedded Playground or a Scadder fork: we wanted full control over the UX (groups, hiding settings that do not apply, presets, share links).
- Parameters are read at build time with `--export-format=param` and shipped as params.json. Doing it in the browser made the first visit take ~6 s, because the first wasm run is not yet optimized; renders after that take ~1 s.

## Tried and ruled out
- BOSL2 v2.0.782 (the Playground's version): round_tray-v9 fails with an assertion `is_vector(size, 3) && all_nonnegative(size)` for opengrid_snap. v2.0.717 (the local install) renders all nine mounting methods. So library versions are pinned per model in models.json.
- `--export-format=3mf` in this wasm build (OpenSCAD-2025.03.25.wasm24456) writes an empty file. The 3MF is built in JavaScript from the STL instead (public/js/mesh.js).

## Watch out
- Libraries are written next to /model.scad in the wasm filesystem (/BOSL2/...), so `include <BOSL2/std.scad>` resolves without OPENSCADPATH.

In the code: public/models.json, public/js/customizer.js, public/js/openscad-worker.js, tools/web/build.mjs (exportParams, vendorLibrary).
