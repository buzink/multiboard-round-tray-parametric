# Round Tray - Parametric

Sturdy round basket, bin or tray for MultiBoard, openGrid, IKEA SKÅDIS and regular pegboards, written in OpenSCAD with BOSL2. Published on MakerWorld with the Parametric Model Maker (Customize).

Mounting systems: round pegs, MultiBoard pegs, MultiBoard push-fit (legacy), MultiBoard snaps, SKÅDIS hooks, openGrid snaps, Multibin Lite rails, Multiconnect slots and screws.

`multiboard_generation` picks MultiBoard Simplicity plates (Dec 2026+, default) or original plates for the snaps, pegs and the MultiBoard bottom. A Simplicity MultiBoard bottom is 6.2 mm thick with a Medium (25 mm) or Large (50 mm) hole grid (`multiboard_plate_grid`).

## Folders

| Path | Contents |
|---|---|
| `round_tray-v9.scad` | The model. Self-contained (only BOSL2), so it can be uploaded to MakerWorld as-is. |
| `round_tray-v9.json` | OpenSCAD Customizer parameter sets for the model. |
| `tools/` | `generate_round_tray_multi_plate_3mf.py` (batch export to multi-plate 3MF/STL), `compare_plates.py` and `inspect_3mf.py` (inspect a generated 3MF). `tools/debug/` holds old test and debug scripts. |
| `templates/` | Bambu Studio project templates for the A1 and A1 mini, used by the generator. |
| `images/` | MakerWorld images and their Photoshop sources. `_<mounting_system>.jpeg` are used by the generator for the export pages. |
| `doc/` | MakerWorld descriptions, attachment guide and to-do list. |
| `archive/` | Older versions (v1 to v8) and one-off scripts. |
| `reference/` | Third-party models and libraries used as reference (not in git, because of their licenses). |
| `export/` | Generated files (not in git). |
| `tmp/` | Scratch files and old renders (not in git). |

## Requirements

- [OpenSCAD](https://openscad.org/) with [BOSL2](https://github.com/BelfrySCAD/BOSL2) installed in the library path
- Python 3 with Pillow for the generator

```sh
python3 -m venv .venv
.venv/bin/pip install pillow
```

## Generating exports

```sh
.venv/bin/python tools/generate_round_tray_multi_plate_3mf.py --batch --dryrun   # list the jobs
.venv/bin/python tools/generate_round_tray_multi_plate_3mf.py --batch            # write export/3mf
```

Use `--help` for all options, such as `--export-format stl-folders`, `--single-method` and `--single-generation`. Sizes up to and including 140 mm go into `_small` files (A1 mini); larger sizes go into `_medium` files (A1).

Profile images come from `images/_<method>[-<generation>][-notch].jpeg`; the most specific file that exists is used.

## Per-connector MakerWorld listings

Each connector type gets its own MakerWorld listing. `tools/make_listing_scad.py` writes a self-contained SCAD per listing to `export/listings/` with the connector settings fixed and the unrelated tabs hidden:

```sh
python3 tools/make_listing_scad.py --all
.venv/bin/python tools/generate_round_tray_multi_plate_3mf.py --batch --single-method snaps_multiboard --single-generation simplicity
```

Add `--profile-renders export/listings/round_tray-v9-<key>.scad` to make each profile image from a front and back render of that SCAD, with the name and sizes below it, instead of a photo from `images/` (used for the PegClicks listing).

Listing keys and their `--single-method` (and `--single-generation`):

| Key | Method | Generation |
|---|---|---|
| `snaps` | `snaps_multiboard` | `simplicity` |
| `pegclicks` | `pegs_multiboard` | `simplicity` |
| `opengrid` | `opengrid_snap` | - |
| `skadis` | `hooks_skadis` | - |
| `pegboard` | `pegs_round` | - |
| `multibin` | `rails_lite_multibin` | - |
| `multiconnect` | `multiconnect` | - |
| `screws` | `screws` | - |
| `snaps-original` | `snaps_multiboard` | `original` |
| `pegs-original` | `pegs_multiboard` | `original` |
| `pushfit` | `push_fit_multiboard` | `original` |

`tools/render_listing_images.py <key>` renders the five listing images (hero, back, tall front, notch front, bottom; 1600x1200, Cornfield colors) to `export/listings/<key>/images/`, copies the real photos and infographics next to them, and writes a contact sheet to `tmp/listing_<key>/contact.jpg`:

```sh
.venv/bin/python tools/render_listing_images.py opengrid
```

The listing description is in `doc/listing-<key>-description.html`. The plan and checklist for the remaining listings is `doc/plan-listings.md`; the real photos for all listings are in `images/photos/`.

To check a generated 3MF:

```sh
.venv/bin/python tools/inspect_3mf.py export/3mf/<file>.3mf      # plates, objects and thumbnails
.venv/bin/python tools/compare_plates.py export/3mf/<file>.3mf   # plate names and thumbnail sizes
```
