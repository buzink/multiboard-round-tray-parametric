---
title: "MakerWorld draft upload: profile edits need a page save, and the cover is not the hex-named image"
author: RobertB
date: 2026-12-19
branch: main
cost: { minutes: 28, tokens: 23334 }
id: l-9c2e6bb9
scope: repo
status: active
src: agent
touches:
  - doc/plan-listings.md
---

## Decided
- Upload drafts through Claude in Chrome when the in-app browser is logged out of MakerWorld; the user stays logged in there. Chrome file_upload takes several files per call (max 10 MB), so 3MF files go 4 at a time.
- The listing description is fetched in the page from the raw GitHub URL of doc/listing-<key>-description.html, so push the description before the upload step.

## Watch out
- In the profile drawer, "Opslaan" only keeps the change in the page. Names and descriptions are lost on reload unless the page-level "Opslaan" (bottom bar) is clicked afterwards. Profile images do persist.
- The default profile cover is NOT always the img with a 16-hex alt: a freshly uploaded image also gets a hex name, so removing "the hex image" deleted the new upload and kept the cover. Record the image srcs before uploading and remove only those after the new one appears.
- Profile rows show the 3MF file name only until the profile is renamed; after that, map rows by upload order (upload the 3MF files in a fixed order) and check the plate count.
- Tags merge into one chip ("round traybin") if typed fast: wait about 1 s between typing and Enter and after Enter.
- The cover upload opens a crop dialog that needs "Indienen".
- A Chrome extension ref only exists after a find/read_page call; predicting the next ref without a find fails.

In the code: the drawer flow is open Edit row -> set name (native setter + input event) and description (ckeditorInstance.setData) -> upload image -> remove old images by src -> drawer Opslaan; page Opslaan at the end.
- MakerWorld slices every uploaded 3MF and stops after about 42 slices per day with HTTP 400 "Te veel uploads. Je hebt de slicelimiet bereikt. Probeer het morgen opnieuw." A listing has 16 profiles, so upload at most 2 listings per day; a third one fails halfway.
- Chrome file_upload refuses a call over about 10.4 MB in total, also summed over one browser_batch.
