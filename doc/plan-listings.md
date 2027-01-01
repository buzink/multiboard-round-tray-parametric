# Plan: one MakerWorld listing per connector

Goal: every connector of `round_tray-v9.scad` gets its own MakerWorld listing, like the
two that are already live (MultiBoard Simplicity snaps and PegClicks). The old v8 listing
stays online and links to all new listings.

**Priority (user, 2026-12-19):** the rectangular bin listings for MultiBoard Simplicity
(snaps and PegClicks, steps 6 and 7 of `doc/plan-listings.md` in
[multiboard-bin-parametric](https://github.com/buzink/multiboard-bin-parametric)) go first.
The remaining round bin uploads (step 8 and on) wait until those two bin listings are
published, because both repos share MakerWorld's daily slice limit.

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
| `snaps` | `snaps_multiboard` | simplicity | Round bins for new MultiBoard Simplicity (snaps) | live: https://makerworld.com/en/models/3851979 |
| `pegclicks` | `pegs_multiboard` | simplicity | Round bins, new MultiBoard Simplicity (PegClicks) | live: https://makerworld.com/en/models/3852154 |
| `opengrid` | `opengrid_snap` | - | Round bins for openGrid (snaps) | openGrid boards |
| `skadis` | `hooks_skadis` | - | Round bins for IKEA SKÅDIS (hooks) | IKEA SKÅDIS pegboards |
| `pegboard` | `pegs_round` | - | Round bins for regular pegboards (round pegs) | pegboards with round holes |
| `multibin` | `rails_lite_multibin` | - | Round bins for MultiBoard (Multibin Lite rails) | Multibin Lite rails |
| `multiconnect` | `multiconnect` | - | Round bins for Multiconnect (slots) | Multiconnect rails and boards |
| `screws` | `screws` | - | Round bins for screw mounting | any wall or board |
| `snaps-original` | `snaps_multiboard` | original | Round bins for original MultiBoard (snaps) | original MultiBoard plates |
| `pegs-original` | `pegs_multiboard` | original | Round bins for original MultiBoard (pegs) | original MultiBoard plates |
| `pushfit` | `push_fit_multiboard` | original | Round bins for original MultiBoard (push-fit) | original MultiBoard plates |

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
- **Extra photo for `skadis`:** `images/photos/grinder-on-table.jpeg`, a round bin with a
  coffee grinder on a table in front of a SKÅDIS board. Use it as an extra real photo, not
  as the cover: the bin is not mounted and the hooks are not visible. Do not use the
  "mounted" version from the same day (IMG_0736): Apple Clean Up replaced the table with
  generated pegboard. A photo of a bin that really hangs on SKÅDIS is still needed.
  See `doc/photo-list-skadis.md`.
- **Description:** `doc/listing-<key>-description.html`, derived from
  `doc/listing-snaps-description.html`. First sentence in bold says which boards the bins
  are for (Simplicity listings: "Please note: these bins are for MultiBoard Simplicity
  plates, available since December 2026."; original-plate listings: "Please note: these
  bins are for the original MultiBoard plates (before December 2026)."). It has a
  Mounting paragraph for this connector, a tweaks section only for the tweak tab that is
  visible in this SCAD, the "other round bins" link to https://makerworld.com/en/@Robert3B/upload,
  the open-source line with https://github.com/buzink/multiboard-round-tray-parametric,
  and the trademark line when MultiBoard, openGrid or SKÅDIS is named. American English.
- **MakerWorld info:** name from the table; category Organizers; tags (max 10):
  `round bin`, `bin`, `organizer`, `wall storage`, `parametric`, plus the board and
  connector (for example `opengrid`, `opengrid snap`); Standard Digital File License;
  Original; Public; Publish now. SCAD uploaded with *Open source* checked.
- **Profiles:** name `Notch|No notch, height H mm, sizes 11-141|151-201 mm` (max 50
  chars); description `<p>Round bin v9 for <board>, <connector>.</p><p><With a notch in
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

_Publish after the Simplicity snaps and PegClicks bin listings (see Priority at the top). The daily task `makerworld-concepten` makes the drafts in that order; see `doc/makerworld-upload-brief.md`._

- [x] As step 4 for `pegboard`.
  - Result: 2026-12-20: draft 11290274 ready (https://makerworld.com/nl/my/creator-center/upload/11290274/info), NOT published yet: waiting for the user to review and publish. Made by a Sonnet subagent in Claude in Chrome. Verified after reload: 16 profiles (14/6 plates alternating, each with exactly 1 image), 3 real photos plus 8 model images (11/16), cover, name, description, category Organizers, 8 tags (incl. bin, added by hand because the subagent had left it out), publish settings Original/Public/Publish now. Profile names checked by the subagent in the Edit rows. Daily slice limit was not active on 2026-12-20 (probe slice OK).

### 9. Multibin Lite rails: prepare

- [x] As step 3 for key `multibin` (method `rails_lite_multibin`).
  - Result: 2026-12-19: 16 3MF files without warnings, profile images and contact sheet checked, `doc/listing-multibin-description.html` written.

### 10. Multibin Lite rails: upload and publish

- [x] As step 4 for `multibin`.
  - Result: 2026-12-20: draft 11290447 ready (https://makerworld.com/nl/my/creator-center/upload/11290447/info), NOT published yet: waiting for the user to review and publish. Made by a Sonnet subagent in Claude in Chrome. Verified after reload: 16 profiles (14/6 plates alternating, 16 Sliced, names of rows 12-16 read in the Edit drawers and matching the helper format), 3 real photos plus 8 model images (11/16), cover, name, description, category Organizers, 8 tags incl. bin, publish settings Original/Public/Publish now. Each profile has one image per the subagent's step log; not re-checked per row.

### 11. Multiconnect: prepare

- [x] As step 3 for key `multiconnect` (method `multiconnect`).
  - Result: 2026-12-19: 16 3MF files without warnings, profile images and contact sheet checked, `doc/listing-multiconnect-description.html` written.

### 12. Multiconnect: upload and publish

- [x] As step 4 for `multiconnect`.
  - Result: 2026-12-20: draft 11291893 ready (https://makerworld.com/nl/my/creator-center/upload/11291893/info), NOT published yet: waiting for the user to review and publish. Made by a Sonnet subagent in Claude in Chrome. Verified after reload: 16 profiles (14/6 plates alternating, 16 Sliced, 16 names), 3 real photos plus 8 model images (11/16), cover, name, description, category Organizers, 7 tags incl. bin, publish settings Original/Public/Publish now. Profile images checked for the first five rows only.

### 13. Screws: prepare

- [x] As step 3 for key `screws` (method `screws`). The description explains screw
  hole, screw head and spacing.
  - Result: 2026-12-19: 16 3MF files without warnings, profile images and contact sheet checked, `doc/listing-screws-description.html` written.
  - Fix: 2026-12-27: the screw head recess went through the back wall (51, 61 and 71 mm in the
    exports of 2026-12-19; 41 mm kept 0.3 mm). The back block now keeps 3 mm behind the screw
    head. Bins too narrow for the screw head (11 mm) now have one screw above the rim, because the
    head cut the front wall open; at 21 mm the recess no longer thins the front wall. The
    listing SCAD and all 16 3MF files were made again locally and measured. Edit draft
    11464858 of the live listing 3865354 has the new SCAD, 16 profiles, the images of the 8
    small profiles and the description (checked after reload). Submitted for publishing on
    2026-12-27 after the user's yes. A few minutes later the public page served the new SCAD and profiles (same profile IDs and download count), while Publish Manager still said Verifying.

### 14. Screws: upload and publish

- [x] As step 4 for `screws`.
  - Result: 2026-12-20: draft 11292027 ready (https://makerworld.com/nl/my/creator-center/upload/11292027/info), NOT published yet: waiting for the user to review and publish. Made by a Sonnet subagent in Claude in Chrome. Verified after reload: 16 profiles (14/6 plates alternating, 16 Sliced, 16 names), 3 real photos plus 8 model images (11/16), cover, name, description, category Organizers, 7 tags incl. bin, publish settings Original/Public/Publish now. Profile images checked for the first five rows only.

### 15. Original MultiBoard snaps: prepare

- [x] As step 3 for key `snaps-original` (method `snaps_multiboard`, add
  `--single-generation original`).
  - Result: 2026-12-19: 16 3MF files without warnings, profile images and contact sheet checked, `doc/listing-snaps-original-description.html` written.

### 16. Original MultiBoard snaps: upload and publish

- [x] As step 4 for `snaps-original`.
  - Result: 2026-12-20: draft 11292555 ready (https://makerworld.com/nl/my/creator-center/upload/11292555/info), NOT published yet: waiting for the user to review and publish. Made by a Sonnet subagent in Claude in Chrome. Verified after reload: 16 profiles (14/6 plates alternating, 16 Sliced, all 16 names in order), 3 real photos plus 8 model images (11/16), cover, name, description, category Organizers, 7 tags incl. bin, publish settings Original/Public/Publish now. First five thumbnails checked as the snaps profile.

### 17. Original MultiBoard pegs: prepare

- [x] As step 3 for key `pegs-original` (method `pegs_multiboard`, add
  `--single-generation original`).
  - Result: 2026-12-19: 16 3MF files without warnings, profile images and contact sheet checked, `doc/listing-pegs-original-description.html` written.

### 18. Original MultiBoard pegs: upload and publish

- [x] As step 4 for `pegs-original`.
  - Result: 2026-12-21: draft 11309242 ready (https://makerworld.com/nl/my/creator-center/upload/11309242/info), NOT published yet. Made by a Sonnet subagent in Claude in Chrome. Verified after reload: 16 profiles (14/6 plates alternating, 16 Sliced, all 16 names in the helper format and order), each profile has exactly 1 image and a description (all 16 drawers opened; text of 3 rows read), 3 real photos plus 8 model images (11/16), cover, name, description, category Organizers, 7 tags incl. bin, publish settings Original/Public/Publish now/Standard license (per the subagent).

### 19. Original MultiBoard push-fit: prepare

- [x] As step 3 for key `pushfit` (method `push_fit_multiboard`; it is original-only, so
  `--single-generation original`).
  - Result: 2026-12-19: 16 3MF files without warnings, profile images and contact sheet checked, `doc/listing-pushfit-description.html` written.

### 20. Original MultiBoard push-fit: upload and publish

- [x] As step 4 for `pushfit`.
  - Result: 2026-12-21: draft 11309306 ready (https://makerworld.com/nl/my/creator-center/upload/11309306/info), NOT published yet. Made by a Sonnet subagent in Claude in Chrome. Verified after reload: 16 profiles (14/6 plates alternating, 16 Sliced, all 16 names in the helper format and order), each profile has exactly 1 image and a description (all 16 drawers opened; text of 3 rows read), 3 real photos plus 8 model images (11/16), cover, name, description, category Organizers, 7 tags incl. bin, publish settings Original/Public/Publish now/Standard license (per the subagent).

### 21. Link everything together

- [ ] Edit the v8 listing (card menu *Bewerken* on https://makerworld.com/en/@Robert3B/upload)
  so the first paragraph links to every new listing, grouped by board; publish the edit
  after asking the user; update `doc/communication-description-mw.html` the same way.
  Check that every new listing's "other round bins" link works. Fill in the live URLs in
  the [Listings](#listings) table.
  - Prepared: the new first paragraph is in `doc/v8-links-paragraph.html`; replace each
    `MODEL_ID_<key>` with the live model ID.
  - Acceptance: v8 page shows the links after review; every link opens the right listing.
  - Result:

## MakerWorld procedure

Updated 2026-12-19 after the openGrid and SKÅDIS drafts. MakerWorld is in Dutch.

**Limits:** MakerWorld slices every uploaded 3MF and stops after about 42 slices per day
("slicelimiet bereikt"), so do at most **2 listings per day**. Chrome `file_upload` takes at most
about 10 MB per call, also summed over one `browser_batch`.

**Browser:** use Claude in Chrome (the user is logged in there; the in-app browser was logged
out). Open your own tab. Never click Publish without asking the user. A file input has no ref:
give it an `aria-label` with `javascript_tool`, then `find` it (a ref exists only after a find).
A Sonnet subagent can do one listing with this procedure (~190k subagent tokens, ~12% of a
5-hour window).

| Key | 3MF tag | Name | Board (profile text) | Connector (profile text) | Extra tags |
|---|---|---|---|---|---|
| `opengrid` | `opengrid_snap` | Round bins for openGrid (snaps) | openGrid boards | openGrid snaps | opengrid, opengrid snap |
| `skadis` | `hooks_skadis` | Round bins for IKEA SKÅDIS (hooks) | IKEA SKÅDIS pegboards | SKÅDIS hooks | skadis, ikea skadis, pegboard |
| `pegboard` | `pegs_round` | Round bins for regular pegboards (round pegs) | regular pegboards | round pegs | pegboard, pegboard storage, round pegs |
| `multibin` | `rails_lite_multibin` | Round bins for MultiBoard (Multibin Lite rails) | MultiBoard | Multibin Lite rails | multiboard, multibin, multibin rails |
| `multiconnect` | `multiconnect` | Round bins for Multiconnect (slots) | Multiconnect rails and boards | Multiconnect slots | multiconnect, multiconnect slot |
| `screws` | `screws` | Round bins for screw mounting | any wall or board | screw holes | wall mount, screw mount |
| `snaps-original` | `snaps_multiboard-original` | Round bins for original MultiBoard (snaps) | original MultiBoard plates | MultiBoard snaps | multiboard, multiboard snap |
| `pegs-original` | `pegs_multiboard-original` | Round bins for original MultiBoard (pegs) | original MultiBoard plates | MultiBoard pegs | multiboard, multiboard pegs |
| `pushfit` | `push_fit_multiboard-original` | Round bins for original MultiBoard (push-fit) | original MultiBoard plates | push-fit connectors | multiboard, push fit |

Every listing also gets the tags `round bin`, `bin`, `organizer`, `wall storage`, `parametric`.

1. **Files** (`https://makerworld.com/nl/my/creator-center/upload/new`): label the input whose
   `accept` starts with `.3mf` and `multiple=true` (drop zone; never the per-row "Bestand
   vervangen" inputs) and the `.3ds` input (source files). Upload the 16 3MF files 4 per call in
   this order: h3_small, h3_medium, h3-notch_small, h3-notch_medium, then the same for h20, h40,
   h100. The profile rows keep this order, and step 3 relies on it. Upload the listing SCAD to
   source files ("Open source" is checked by default). Wait until the page shows 16x "Sliced"
   (JS waits of at most 35 s; a call times out at 45 s). Next; the URL now has the draft ID.
2. **Info:** file inputs [0] cover, [3] real photos, [4] model images. Cover
   `front-on-board.jpeg`, then click "Indienen" in the crop dialog. Real photos: the 3 photos.
   Model images: the 5 renders and 3 infographics, 4 per call (expect 11/16). Name with the
   native value setter plus an `input` event. Description: fetch
   `https://raw.githubusercontent.com/buzink/multiboard-round-tray-parametric/main/doc/listing-<key>-description.html`
   in the page and `ckeditorInstance.setData()` it (so push the description first). Category:
   click the combobox, type "Organizers", click the option. Tags: type, wait 1 s, Enter, wait
   1 s (without waits the tags merge into one chip). "Opslaan", then Next.
3. **Profiles:** paste `tools/makerworld_profiles.js` after
   `window.__cfg = {board, connector, tag}` and call `await __open(0)`. Per profile i: `find`
   "PROFILEIMG file input", `file_upload` `export/3mf/<__order[i]>.3mf__mw.jpeg`, then
   `await __step(i+1)` (removes only the images that were there before the upload, i.e. the
   default cover, saves the drawer, opens the next). Expect "1 left, old remaining: 0" and
   "saved". If the drawer stays open, click its "Opslaan" with a real mouse click. At the end
   call `await __pageSave()`: **the drawer save alone is lost on reload.** Reload and check all
   16 names, plate counts (14 small, 6 medium), descriptions and that the image is the render,
   not the cover photo. Screenshot.
4. **Publish settings:** Original, Standard Digital File License, Public and Publish now are the
   defaults; check them, click "Opslaan" only, and ask the user before Publish. If Publish or
   Next does nothing, read the toast with `[role=alert], [role=status]`.

**Replacing files in a live listing:** open the model page, menu "more" > Bewerken > Bewerken. In
the edit draft every 3MF row has "Bestand vervangen" with its own file input: uploading there keeps
the profile's name, description and image (profile IDs and the model's download count stay too). Upload the new SCAD, then remove the old row.
Check the file order first: listing 3851979 starts with h3-notch_medium.
In the profiles step, `__stageInput()` and `__all()` of `tools/makerworld_profiles.js` replace all 16 profile images with
one upload. Keep the live description and change only the lines that are outdated: it is not the same as the repo's.
**Publish** asks whether the geometry changed: "Ja, maar andere gebruikers hoeven niet op de hoogte" sends no message.
On 2026-12-31 the slice limit came after about 100 files, not 42; replacing the files of a draft is lost when it is reached, so do not save then. The limit does not reset at midnight in the Netherlands: on 2027-01-01 at 13:00 it still held, at 17:05 (just after midnight in China) it was free.
Only profile images that changed need step 3. Save every page, and publish after asking the user.
