# Round Bin - Parametric

Sturdy round bin or basket for MultiBoard, openGrid, IKEA SKÅDIS and regular pegboards, written in OpenSCAD with BOSL2. Published on MakerWorld with the Parametric Model Maker (Customize).

Mounting systems: round pegs, MultiBoard pegs, MultiBoard push-fit (legacy), MultiBoard snaps, SKÅDIS hooks, openGrid snaps, Multibin Lite rails, Multiconnect slots and screws.

`multiboard_generation` picks MultiBoard Simplicity plates (Dec 2026+, default) or original plates for the snaps, pegs and the MultiBoard bottom. A Simplicity MultiBoard bottom is 6.2 mm thick with a Medium (25 mm) or Large (50 mm) hole grid (`multiboard_plate_grid`).

`number_of_fittings` sets how many fittings fit on the back: `minimum` (the fewest fittings, at least 2, with no spacing wider than `max_fitting_distance`, 180 mm), `normal` (default) or `maximum`, all built on the fitting spacing (`peg_spacing`, or the default of the connector); every fitting keeps at least `fitting_edge_clearance` (3 mm) free to both sides of the back block. `bottom_type = "none"` leaves the floor out entirely, for hanging tools such as pliers through the open bottom.

**Lid (optional, off by default):** `lid_enabled` adds a friction-fit lid, placed beside the bin upside down so it prints without supports. The top plate follows the bin's outer outline and has a small grip tab on the front edge (`lid_tab`, on by default); on low bins, where the back block rises above the rim, it leaves that raised back free. A thin skirt underneath fits inside the bin with `lid_clearance` per side (default 0.25 mm; raise it if the lid is too tight, lower it if it is loose). On low bins the skirt is open at the back, so the lid hinges against the raised back: put the back edge in first, press the front down, and lift it off by the front. `lid_thickness` sets the top plate (2 mm) and `lid_skirt_depth` how far the skirt reaches into the bin (5 mm). Design: [doc/lid-design.md](doc/lid-design.md).

## Folders

| Path | Contents |
|---|---|
| `round_tray-v9.scad` | The model. Self-contained (only BOSL2), so it can be uploaded to MakerWorld as-is. |
| `round_tray-v9.json` | OpenSCAD Customizer parameter sets for the model. |
| `customizer.json` | Settings for the web customizer ([parametric-3d-models](https://github.com/buzink/parametric-3d-models)): title, image, presets, BOSL2 version and which settings to hide. |
| `tools/` | `generate_round_tray_multi_plate_3mf.py` (batch export to multi-plate 3MF/STL), `compare_plates.py` and `inspect_3mf.py` (inspect a generated 3MF). `tools/debug/` holds old test and debug scripts. |
| `tests/` | Tests that compare every connector with the official models. |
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

## Connectors and their tests

Every connector is drawn to the official model, and the tests keep it that way:

```sh
python3 -m unittest discover tests                    # about 5 seconds, needs OpenSCAD and BOSL2
CONNECTORS_VERBOSE=1 python3 -m unittest discover tests   # also prints the measured differences
```

The tests render complete bins and shoot a grid of rays through each connector, where it sits on the bin. The stretches inside the plastic must match those of the official model within 0.05 mm on every ray and 0.005 mm on average (threads in a MultiBoard bottom: 0.2 and 0.04 mm). So a connector that has the wrong size, is mounted back to front or sits at the wrong depth makes a test fail. They also check that every mesh is watertight, that the lower rows and (on the rectangular bin) the other walls are right, and that both bin repositories have the same connectors.

| Connector | Official model (put it in `reference/`, which is not in git) |
|---|---|
| Original MultiBoard snaps, pegs, push-fit and plate holes, Multibin Lite rail | MultiBuild, Original library, Remixing Files: parts 994667, 994661, 994668, 994663 and 1142254 |
| MultiBoard Simplicity snaps, PegClick and plate | MultiBuild: parts 3017308, 3015469, 3012897 and 3012255 |
| Multiconnect v2 slot | David D, [Printables 1008622](https://www.printables.com/model/1008622) (CC BY) |
| openGrid snaps | David D, [MakerWorld 1179191](https://makerworld.com/models/1179191) (CC BY) |
| SKÅDIS hooks, round pegs | No official drawing; checked against the measured size of the board: slots of 5 x 15 mm, 40 mm apart, in a 5 mm board; round holes of 1/4 inch |

Known differences, on purpose: the Simplicity snaps have a plain bore instead of the thread, without the marks on the front.

The hooked Simplicity snap follows the solid official snap (3015469), not the springy version that MultiBuild made for vertical printing (3017367), although our bins do print upright. Both were test printed (2026-12-31): the solid snap worked best. The springy one was harder to push in; it did go in with the board flat on a table, but may not on a board that hangs on offsets, away from the wall (not tested).

The print files with MultiBoard snaps have support on (normal, everywhere): the bottom of a snap starts in the air. Not from the build plate only: a lower snap then keeps the support away from the snap above it.

openGrid bins are for standard 6.8 mm boards. The top row has Directional snaps, the rows below have Symmetric snaps. In a test print (2026-12-31) only the Directional snap held on its own, so a bin always has it; Lite snaps came out at once and are gone. The bin tilts into the board, top first, so Directional snaps in the lower rows would not go in. The openGrid print files have automatic support, with support blockers (`tools/opengrid_support.py`) on the bridges above the slots behind the springs: support in there could not be removed.

`tests/official_connectors.json` holds only measurements. `python3 tools/measure_official_connectors.py` makes it again from the files in `reference/`, for a new version of an official model; copy it to the other repository.

## Web customizer

The model is also published in the web customizer at [buzink.github.io/parametric-3d-models](https://buzink.github.io/parametric-3d-models/), which runs OpenSCAD in the browser. The site lives in its own repository, [parametric-3d-models](https://github.com/buzink/parametric-3d-models), and includes this repository as a git submodule; Dependabot there opens a pull request when `main` here has new commits.

`customizer.json` here tells the site how to show the model:

- `presets` points to `round_tray-v9.json`. Each preset only sets the size, height, bottom and magnets, so it keeps the mounting system the user picked. The same file works in the OpenSCAD desktop Customizer.
- `libraries` pins BOSL2 to v2.0.717, the version this model is tested with. With v2.0.782 the openGrid snaps fail on an assertion.
- `visibility` hides settings that do not apply to the current choices (for example the screw tweaks unless the mounting system is screws). A rule is an object of `parameter: [allowed values]` (all must match), `{ "not": [values] }`, or a list of such objects (any may match). `openGroups` lists the groups that start open.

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
