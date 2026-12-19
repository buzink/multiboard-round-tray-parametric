# Brief: create one MakerWorld draft listing (do NOT publish)

For a subagent that makes one draft. Works for both repos:

| | Round tray | Bin |
|---|---|---|
| REPO | `/Users/buzink/DEV/multiboard-round-tray-parametric` | `/Users/buzink/DEV/multiboard-bin-parametric` |
| Inputs (NAME, TAG, BOARD, CONNECTOR, tags) | table in `doc/plan-listings.md`, section *MakerWorld procedure* | table *Listings* in `doc/plan-listings.md` (plus pitch) |
| 3MF (16) | `export/3mf/round_tray-v9-TAG-h{3,20,40,100}[-notch]_{small,medium}.3mf` | `export/3mf/bin-TAG-d{40,80}-h{20,40,70,100}_{small,medium}.3mf` |
| 3MF upload order | h3_small, h3_medium, h3-notch_small, h3-notch_medium, then the same for h20, h40, h100 | d40-h20_small, d40-h20_medium, d80-h20_small, d80-h20_medium, then the same for h40, h70, h100 |
| Profile images | same path + `__mw.jpeg` | same path + `__mw.jpeg` |
| Listing SCAD | `export/listings/round_tray-v9-KEY.scad` | `export/listings/bin-KEY.scad` |
| Cover + real photos | `images/photos/{front-on-board,front,front-filters}.jpeg` | `images/photos/{front-on-board,front,front-filled}.jpeg` |
| Model images, in order | `export/listings/KEY/images/render-{hero,back,tall_front,notch_front,bottom}.jpg`, then `images/round-tray-{notch,bottom-types,magnets}.jpg` (11/16 with the photos) | `export/listings/KEY/images/render-back_angle.jpg` first, then the other `render-*.jpg` and the 5 `bin-*.jpg` infographics |
| Description URL | `https://raw.githubusercontent.com/buzink/multiboard-round-tray-parametric/main/doc/listing-KEY-description.html` | `https://raw.githubusercontent.com/buzink/multiboard-bin-parametric/main/doc/listing-KEY-description.html` |
| Profile helper | `tools/makerworld_profiles.js`, cfg `{board, connector, tag}` | `tools/makerworld_profiles.js`, cfg `{board, connector, tag, pitch}` (also in `export/listings/KEY/profiles.json`, key `cfg`) |
| Common tags | round tray, bin, organizer, wall storage, parametric | bin, organizer, wall storage, parametric, storage box |

Use **Claude in Chrome** (`mcp__claude-in-chrome__*`; load them with one ToolSearch
`select:` call incl. browser_batch, javascript_tool, find, file_upload, navigate, computer,
tabs_context_mcp, tabs_create_mcp, tabs_close_mcp). The user is logged in there. Open your
own tab with navigate newTab:true. **Never click Publish.** Keep tool output short.
File inputs: give them an aria-label with javascript_tool, then `find` "<LABEL> file input"
to get a ref (a ref only exists after a find call), then file_upload. Chrome file_upload
takes at most about 10 MB per call and also summed over one browser_batch.
JS waits: loops of at most 35 s each (the call times out at 45 s).

## 1. Files: https://makerworld.com/nl/my/creator-center/upload/new

- If the page offers to continue an unfinished upload, ignore it and start fresh.
- JS: label the input with `accept` starting `.3mf` and `multiple=true` as DROPZONE3MF and
  the input with `accept` starting `.3ds` as SOURCEFILES. find both.
- Upload the 16 3MF files to DROPZONE3MF in the upload order from the table, 4 per call.
  The row order on the profiles page follows this order; the profile helper relies on it.
- Upload the listing SCAD to SOURCEFILES; check that its "Open source" checkbox is checked.
- Wait until the page text has 16x "Sliced" and no "Slicing". If it shows "slicelimiet"
  (daily slice limit), stop at once and report `SLICE_LIMIT`: do not click Next.
- Click "Next". The URL becomes `.../upload/<DRAFTID>/info`.

## 2. Info

- JS: file inputs in order: [0]=cover, [3]=real photos, [4]=model images. Label them
  COVERINPUT, REALPHOTOS, MODELIMAGES; find.
- Cover: `front-on-board.jpeg`. A crop dialog appears: click its "Indienen" button (JS on
  `[role=dialog]`).
- REALPHOTOS: the 3 photos in one call. MODELIMAGES: the model images in table order,
  4 per call. Bin: check that `render-back_angle` is the second image of the listing
  (drag it there if not).
- JS: name via the native setter on `input[placeholder="Give your model a good name"]`
  (`Object.getOwnPropertyDescriptor(HTMLInputElement.prototype,'value').set.call(inp,NAME)`
  plus an `input` event); description: fetch the raw GitHub URL and
  `document.querySelector('.ck-editor__editable').ckeditorInstance.setData(html)`.
- Category: find combobox "Type a category keyword to search", click it, type
  "Organizers", wait 2 s, find option "Organizers", click it.
- Tags (common tags plus the listing's extra tags): find the tags combobox ("Press Enter
  to separate tags"), click; for each tag: type, wait 1 s, key Enter, wait 1 s (without the
  waits tags merge). Zoom to check the chips.
- JS: click "Opslaan" (expect "Succesvol opgeslagen"), then "Next".

## 3. Profiles

- Read REPO/`tools/makerworld_profiles.js`. Paste it into javascript_tool with this first
  line before it: `window.__cfg={...};` (see the table) and end with `await __open(0)`.
- Loop i = 0..15, one browser_batch per 4-5 profiles: find "PROFILEIMG file input" ->
  file_upload REPO/`export/3mf/<__order[i]>.3mf__mw.jpeg` -> javascript
  `await __sleep(1500); JSON.stringify(await __step(i+1))` (for i=15: `__step(null)`).
  Each result must show the old image removed, "saved", and the next stem. Always find
  before file_upload.
- After the last one: `await __pageSave()` (expect "Succesvol opgeslagen"). Without this
  page save the names and descriptions are lost.
- Reload the profiles URL; JS: list for every Edit row the profile name (16 names in the
  format of the helper, plate counts matching small/medium). Screenshot with save_to_disk
  true and report the saved path.

## 4. Publish settings

- "Next" to `.../publish`. Check: Original, Public and Publish now are selected and the
  license says "Standard Digital File License". Click "Opslaan" only. **Not Publish.**
- Close your tab.

Report back in at most 10 lines: draft ID, URL, what was verified, screenshot path, any
problem (or `SLICE_LIMIT`).
