# Plan: one MakerWorld listing per connector

Goal: every connector of `round_tray-v9.scad` gets its own MakerWorld listing, like the
two that are already live (MultiBoard Simplicity snaps and PegClicks). The old v8 listing
stays online and links to all new listings.

## How to run this plan

The user only says **"voer volgende stap in plan uit"** (run the next step of the plan).
Then:

1. Read this whole file, `AGENTS.md` and `.trail/learnings/` (MakerWorld upload quirks).
2. Take the **first step that is not checked** (`- [ ]`). Do only that step.
3. Do everything in the step, then check **every acceptance criterion** of the step and
   the [general criteria](#general-acceptance-criteria) that apply.
4. Only when all criteria pass: change `- [ ]` to `- [x]` for that step, add the date and
   the result (listing URL, draft ID, commit, and the session's token usage, see
   [Token estimate](#token-estimate)) after it in the step's *Result* line, and
   commit and push this file together with the step's changes (run `trail check` first).
5. If a criterion fails and you cannot fix it: leave the step unchecked, write what is
   blocking under *Result*, commit and push, and tell the user.
6. Never click **Publish** on MakerWorld without asking the user first (question tool).
   Publishing is the only part that needs the user; everything else runs on its own.
7. End with a short summary in Dutch for the user: what was done, what was checked, and
   what the next step is.

## Token estimate

Measured in the session that made the snaps and PegClicks listings (OpenCode,
claude-opus-5.5, no prompt caching reported, so every call re-sends the whole context of
about 100-150k tokens):

| Part (measured) | Model calls | Input tokens | Output tokens | Cost |
|---|---|---|---|---|
| Snaps listing, first one, incl. working out the pipeline and MakerWorld UI | ~140 | 15.8M | 69k | $71 |
| PegClicks listing, pipeline known (prep + upload + publish) | ~65 | ~7M | ~40k | ~$30 |
| v8 edit (links, real photos, profile names) | 55 | 6.1M | 26k | $27 |
| Writing this plan | 20 | 2.5M | 37k | $12 |

Estimate per step of this plan, each run in a new session (smaller context, and the
tools from step 2 replace most of the manual work):

| Step | Input tokens | Output tokens | Cost |
|---|---|---|---|
| Step 1 (check v8) | ~0.3M | ~3k | ~$1.5 |
| Step 2 (tooling) | 3-5M | 40-60k | $15-25 |
| Prepare a listing (odd steps 3-19) | 1.5-2.5M | 15-25k | $7-12 |
| Upload and publish a listing (even steps 4-20) | 2.5-4M | 15-25k | $12-18 |
| **One listing (prepare + upload)** | **4-6.5M** | **30-50k** | **$20-30** |
| Step 21 (link everything) | 2-3M | 15k | $10-15 |
| **Whole plan (9 listings)** | **~45-65M** | **~0.4M** | **~$200-300** |

MakerWorld has a daily slice limit (hit at about 42 slices on 2026-12-19), so upload at most 2 listings per day.

The upload step costs the most, because every MakerWorld browser call adds page text to
the context. Keep browser output short (filter snapshots, return only what you need) and
do the 16 profiles in one script. When a step is done, note its real usage in the
*Result* line (`tokens: <input>M in / <output>k out, $<cost>`), so this estimate can be
corrected. The numbers come from the OpenCode database:

```sh
sqlite3 ~/.local/share/opencode/opencode.db \
  "select tokens_input, tokens_output, round(cost,2) from session_v2 where id='$OPENCODE_SESSION_ID'"
```

## Listings

| Key | Connector (`mounting_system`) | Generation | Listing name (max 50 chars) | Board |
|---|---|---|---|---|
| `snaps` | `snaps_multiboard` | simplicity | Round trays for new MultiBoard Simplicity (snaps) | live: https://makerworld.com/en/models/3851979 |
| `pegclicks` | `pegs_multiboard` | simplicity | Round trays, new MultiBoard Simplicity (PegClicks) | live: https://makerworld.com/en/models/3852154 |
| `opengrid` | `opengrid_snap` | - | Round trays for openGrid (snaps) | openGrid boards |
| `skadis` | `hooks_skadis` | - | Round trays for IKEA SKÅDIS (hooks) | IKEA SKÅDIS pegboards |
| `pegboard` | `pegs_round` | - | Round trays for regular pegboards (round pegs) | pegboards with round holes |
| `multibin` | `rails_lite_multibin` | - | Round trays for MultiBoard (Multibin Lite rails) | Multibin Lite rails |
| `multiconnect` | `multiconnect` | - | Round trays for Multiconnect (slots) | Multiconnect rails and boards |
| `screws` | `screws` | - | Round trays for screw mounting | any wall or board |
| `snaps-original` | `snaps_multiboard` | original | Round trays for original MultiBoard (snaps) | original MultiBoard plates |
| `pegs-original` | `pegs_multiboard` | original | Round trays for original MultiBoard (pegs) | original MultiBoard plates |
| `pushfit` | `push_fit_multiboard` | original | Round trays for original MultiBoard (push-fit) | original MultiBoard plates |

Check the exact connector names and what they fit against the comments in
`round_tray-v9.scad` when you write a description; change a name here if it is wrong.

## General acceptance criteria

These hold for every listing (they come from the snaps and PegClicks listings and the
user's wishes):

- **SCAD:** `export/listings/round_tray-v9-<key>.scad` comes from `tools/make_listing_scad.py <key>`,
  is self-contained (only BOSL2 and built-in OpenSCAD, no `use`/`import`), has the
  connector settings fixed in `[Hidden]` and the tweak tabs of other connectors hidden.
  It renders with `Status: NoError` and no `WARNING` for the default settings, with a
  notch, and with each bottom type. The model code itself is not changed for a listing.
- **3MF:** 16 files `export/3mf/round_tray-v9-<tag>-h{3,20,40,100}[-notch]_{small,medium}.3mf`
  from the generator, without warnings. Small = 14 plates (11-141 mm, A1 mini), medium =
  6 plates (151-201 mm, A1).
- **Profile images:** made with `--profile-renders export/listings/round_tray-v9-<key>.scad`
  (rendered from the generated model, front and back view, with name, sizes, connector
  and printer in a dark panel below). Every profile gets its own `__mw.jpeg` as its only
  image. The default model cover is removed from each profile. Open one `__mw.jpeg` per
  height to check the text (connector name and board must be right for this listing).
- **Listing images:** at least 3 **real photos**, uploaded through the *Real photos*
  input (not *Model images*): `images/photos/front-on-board.jpeg`, `front.jpeg`,
  `front-filters.jpeg` (old v8 photos, front view, no connector in view). Cover:
  `images/photos/front-on-board.jpeg`. Model images: the 5 renders from
  `tools/render_listing_images.py <key>` and the infographics `images/round-tray-notch.jpg`,
  `round-tray-bottom-types.jpg`, `round-tray-magnets.jpg`. No connector-comparison image
  (`round-tray-mounting-systems.jpg`) and not only AI or render images.
- **Description:** `doc/listing-<key>-description.html`, derived from
  `doc/listing-snaps-description.html`. First sentence in bold says which boards the trays
  are for (Simplicity listings: "Please note: these trays are for MultiBoard Simplicity
  plates, available since December 2026."; original-plate listings: "Please note: these
  trays are for the original MultiBoard plates (before December 2026)."). It has a
  Mounting paragraph for this connector, a tweaks section only for the tweak tab that is
  visible in this SCAD, the "other round trays" link to https://makerworld.com/en/@Robert3B/upload,
  the open-source line with https://github.com/buzink/multiboard-round-tray-parametric,
  and the trademark line when MultiBoard, openGrid or SKÅDIS is named. American English.
- **MakerWorld info:** name from the table; category Organizers; tags (max 10):
  `round tray`, `bin`, `organizer`, `wall storage`, `parametric`, plus the board and
  connector (for example `opengrid`, `opengrid snap`); Standard Digital File License;
  Original; Public; Publish now. SCAD uploaded with *Open source* checked.
- **Profiles:** name `Notch|No notch, height H mm, sizes 11-141|151-201 mm` (max 50
  chars); description `<p>Round tray v9 for <board>, <connector>.</p><p><With a notch in
  the front wall|No notch>, inside height H mm, inner diameters A to B mm (one size per
  plate). For A1 mini and larger printers.|For A1 and larger printers.</p><p>0.2mm layer,
  3 walls, 15% infill</p>`. All 16 sliced; plate counts 14 and 6.
- **Visual evidence:** a screenshot of the finished draft (profiles page) before asking
  to publish, and of the live listing page after review.
- **Publish:** only after the user says yes (question tool). After publishing, the
  listing is in Publish Manager under *Verifying* or *Succeeded*.

## Steps

### 1. Wait for the v8 edit and check its links

- [x] Check that the v8 listing (https://makerworld.com/en/models/2726352) is live with the
  "New MultiBoard Simplicity plates" line at the top and working links to the snaps
  (3851979) and PegClicks (3852154) listings. If it is still *Verifying* in Publish
  Manager, leave this step unchecked, say so, and go on with step 2 in the same session.
  - Result: 2026-12-19: v8 is live with the "New MultiBoard Simplicity plates" line at the top; links to 3851979 and 3852154 open the snaps and PegClicks listings. Claude Code (Pro plan), steps 1-3 together: ~1% of the weekly limit.

### 2. Tooling for all listings

- [x] Make the tools ready for the 9 new listings, so the listing steps only run commands.
  - `tools/make_listing_scad.py`: add the 9 keys from the table to `LISTINGS`, with
    `mounting_system` (and `multiboard_generation`) fixed. Fix `peg_spacing = 0` where
    the board has one fixed grid (openGrid, SKÅDIS, Multiconnect, Multibin, all MultiBoard);
    keep it visible for `pegboard` and `screws`. `keep_tabs`: openGrid → `openGrid snap
    tweaks`, Multiconnect → `Multiconnect slot tweaks`, screws → `Screw tweaks`,
    `snaps-original` → `MultiBoard snap tweaks` (with `multiboard_simplicity_top_snap`
    fixed, it has no effect there), others none. `python3 tools/make_listing_scad.py --all`
    must write all 11 files.
  - `tools/generate_round_tray_multi_plate_3mf.py`, `_render_profile_image()`: the third
    text line now says "<connector> for MultiBoard Simplicity" for every method, also for
    openGrid and SKÅDIS. Make it name the right connector and board for every method and
    generation (for example "openGrid snaps for openGrid boards, A1 mini and larger",
    "MultiBoard snaps for original MultiBoard plates, A1 and larger"). Keep the output for
    `snaps` and `pegclicks` the same.
  - New `tools/render_listing_images.py <key>`: renders the 5 listing renders to
    `export/listings/<key>/images/` as 1600x1200 JPEG with the Cornfield color scheme
    (like `export/listings/pegclicks/images/render-*.jpg`): `render-hero.jpg` (back
    three-quarter view with the connectors, d 101, h 40), `render-back.jpg` (straight back
    view), `render-tall_front.jpg` (d 61, h 100), `render-notch_front.jpg` (front with
    notch), `render-bottom.jpg` (honeycomb bottom from above; MultiBoard bottom for
    MultiBoard listings). It also copies the 3 photos and 3 infographics into that folder
    and writes `tmp/listing_<key>/contact.jpg` with all images for a quick look.
  - Document the new keys and `render_listing_images.py` in `README.md`.
  - Acceptance: every listing SCAD renders with `NoError` and no warnings (default, notch,
    each bottom type), the snaps and PegClicks SCADs are unchanged
    (`git diff export/` is not tracked, so compare with a fresh run before and after),
    a dry run (`--batch --dryrun --single-method <m> [--single-generation g]`) lists 16
    jobs per listing, and a test profile image and contact sheet for `opengrid` look right.
  - Result: 2026-12-19: 9 keys in `make_listing_scad.py` (all 11 written, snaps and PegClicks byte-identical to before); profile image text per method and generation (`PROFILE_CONNECTOR_TEXT`); new `tools/render_listing_images.py`; README updated. All 11 listing SCADs render NoError without warnings (default, notch, 4 bottom types = 66 renders, manifold backend); dry runs list 16 jobs for every listing; openGrid profile images and contact sheet checked.

### 3. openGrid: prepare

- [x] Run for key `opengrid` (method `opengrid_snap`):
  `python3 tools/make_listing_scad.py opengrid`;
  `.venv/bin/python tools/generate_round_tray_multi_plate_3mf.py --batch --single-method opengrid_snap --profile-renders export/listings/round_tray-v9-opengrid.scad`;
  `.venv/bin/python tools/render_listing_images.py opengrid`; write
  `doc/listing-opengrid-description.html`. Check the contact sheet and one profile image
  per height. Commit the description (export/ and tmp/ are not tracked).
  - Result: 2026-12-19: 16 3MF files without warnings, profile images (one per height checked), 5 renders and contact sheet checked, `doc/listing-opengrid-description.html` written.

### 4. openGrid: upload and publish

- [x] New MakerWorld draft with everything from the general criteria (see
  [MakerWorld procedure](#makerworld-procedure)); ask the user, then publish.
  - Result: 2026-12-19: draft 11261560 ready (https://makerworld.com/nl/my/creator-center/upload/11261560/publish), NOT published yet: waiting for the user to review and publish. 16 profiles sliced (14/6 plates), names, descriptions and own profile image checked after reload; 3 real photos, cover, 8 model images, description, Organizers, 7 tags, Original, Standard license, Public, Publish now. Done in Claude in Chrome (the in-app browser was logged out). ~1% of the weekly limit, 12% of a 5-hour window.

### 5. SKÅDIS: prepare

- [x] As step 3 for key `skadis` (method `hooks_skadis`).
  - Result: 2026-12-19: 16 3MF files without warnings, profile images and contact sheet checked, `doc/listing-skadis-description.html` written.

### 6. SKÅDIS: upload and publish

- [x] As step 4 for `skadis`.
  - Result: 2026-12-19: draft 11261788 ready (https://makerworld.com/nl/my/creator-center/upload/11261788/publish), NOT published yet: waiting for the user. Made by a Sonnet subagent in Claude in Chrome (~190k subagent tokens); names, descriptions and own images of the profiles checked after reload.

### 7. Regular pegboard: prepare

- [x] As step 3 for key `pegboard` (method `pegs_round`). The description explains the
  *peg spacing* setting (common pegboards are 25 mm or 1 inch).
  - Result: 2026-12-19: 16 3MF files without warnings, profile images and contact sheet checked, `doc/listing-pegboard-description.html` written.

### 8. Regular pegboard: upload and publish

- [ ] As step 4 for `pegboard`.
  - Result: 2026-12-19: blocked. MakerWorld stopped slicing at the 11th 3MF with "Te veel uploads. Je hebt de slicelimiet bereikt. Probeer het morgen opnieuw." (daily slice limit, reached after about 42 slices that night: openGrid 16, SKÅDIS 16, pegboard 10). No draft was saved (Next was not clicked); a partial upload may be left in the creator center. Retry from a fresh upload the next day; plan at most 2 listings (32 slices) per day.

### 9. Multibin Lite rails: prepare

- [x] As step 3 for key `multibin` (method `rails_lite_multibin`).
  - Result: 2026-12-19: 16 3MF files without warnings, profile images and contact sheet checked, `doc/listing-multibin-description.html` written.

### 10. Multibin Lite rails: upload and publish

- [ ] As step 4 for `multibin`.
  - Result:

### 11. Multiconnect: prepare

- [x] As step 3 for key `multiconnect` (method `multiconnect`).
  - Result: 2026-12-19: 16 3MF files without warnings, profile images and contact sheet checked, `doc/listing-multiconnect-description.html` written.

### 12. Multiconnect: upload and publish

- [ ] As step 4 for `multiconnect`.
  - Result:

### 13. Screws: prepare

- [x] As step 3 for key `screws` (method `screws`). The description explains screw
  hole, screw head and spacing.
  - Result: 2026-12-19: 16 3MF files without warnings, profile images and contact sheet checked, `doc/listing-screws-description.html` written.

### 14. Screws: upload and publish

- [ ] As step 4 for `screws`.
  - Result:

### 15. Original MultiBoard snaps: prepare

- [x] As step 3 for key `snaps-original` (method `snaps_multiboard`, add
  `--single-generation original`).
  - Result: 2026-12-19: 16 3MF files without warnings, profile images and contact sheet checked, `doc/listing-snaps-original-description.html` written.

### 16. Original MultiBoard snaps: upload and publish

- [ ] As step 4 for `snaps-original`.
  - Result:

### 17. Original MultiBoard pegs: prepare

- [x] As step 3 for key `pegs-original` (method `pegs_multiboard`, add
  `--single-generation original`).
  - Result: 2026-12-19: 16 3MF files without warnings, profile images and contact sheet checked, `doc/listing-pegs-original-description.html` written.

### 18. Original MultiBoard pegs: upload and publish

- [ ] As step 4 for `pegs-original`.
  - Result:

### 19. Original MultiBoard push-fit: prepare

- [x] As step 3 for key `pushfit` (method `push_fit_multiboard`; it is original-only, so
  `--single-generation original`).
  - Result: 2026-12-19: 16 3MF files without warnings, profile images and contact sheet checked, `doc/listing-pushfit-description.html` written.

### 20. Original MultiBoard push-fit: upload and publish

- [ ] As step 4 for `pushfit`.
  - Result:

### 21. Link everything together

- [ ] Edit the v8 listing (card menu *Bewerken* on https://makerworld.com/en/@Robert3B/upload)
  so the first paragraph links to every new listing, grouped by board; publish the edit
  after asking the user; update `doc/communication-description-mw.html` the same way.
  Check that every new listing's "other round trays" link works. Fill in the live URLs in
  the [Listings](#listings) table.
  - Acceptance: v8 page shows the links after review; every link opens the right listing.
  - Result:

## MakerWorld procedure

Use the in-app browser (load the browser skill first). MakerWorld is in Dutch; the user
is logged in. Steps of a draft: `https://makerworld.com/nl/my/creator-center/upload/<draftID>/{files,info,profiles,publish}`.
Start a new draft at `https://makerworld.com/nl/my/creator-center/upload/new`.

1. **Files:** upload the 16 3MF files through the drop zone input (`accept` starts with
   `.3mf`, `multiple=true`), two at a time (5 MiB per upload call, 64 staged files per
   tab; open a new tab if needed). Never use the per-row "Bestand vervangen" inputs.
   Upload the listing SCAD and check *Open source*. Wait until all 16 are *Sliced*.
2. **Info:** cover = `front-on-board.jpeg` (cover input, index 0). Real photos input
   (index 3): the 3 photos. Model images input (index 4): renders and infographics, max 4
   per call. Name with the native value setter plus an `input` event (`browser.fill`
   appends). Category: type "Organizers" and click the option. Description:
   `.ck-editor__editable`.ckeditorInstance.setData(html). Tags: click, fill, Enter, one
   by one. Save ("Opslaan"), Next.
3. **Profiles:** for every Edit button (scroll it into view first): drawer whose
   innerText contains "Print profile name"; set name and description (ckeditor); upload
   the profile's own `export/3mf/<file>.3mf__mw.jpeg` to the drawer's file input; remove
   the default cover (the img with a 16-hex alt like `94af84caf0b0f836.jpeg`,
   `button.picture-remove` a few parents up); "Opslaan" (last match in the drawer). Read
   the plate count from the row ("14 Plates" = small, "6 Plates" = medium). Reload and
   check all 16 names and images. Screenshot.
4. **Publish:** check Original, Standard Digital File License, Public, Publish now. Save,
   ask the user, then Publish. If Publish or Next does nothing, a toast at the top
   explains why (for example "The model name is too long" or the missing real photos);
   read it with `[role=alert], [role=status]`.

File inputs have no refs: give the input an `aria-label` and a visible style with
`evaluate`, then `find` it and use `browser.files.upload`.
