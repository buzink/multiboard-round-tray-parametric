---
title: Do not use the photo of the round bin that seems to hang on a SKÅDIS board
author: RobertB
date: 2026-12-27
branch: main
id: l-2b1ab10f
scope: repo
status: active
src: agent
touches:
  - doc/plan-listings.md
  - tools/render_listing_images.py
---

## Decided
The SKÅDIS listing gets the unedited photo of the bin on a table as an extra photo, not as the cover. A real photo of a mounted bin is still needed.
## Tried and ruled out
The photo from one minute later looks like a bin mounted on the board, but Apple Clean Up replaced the table with generated pegboard. It would mislead buyers, and cropping does not help because the area around the bin is generated.
## Watch out
Check photos for AI edits before using them as real photos.
In the code: `doc/plan-listings.md` (Listing images) and `tools/render_listing_images.py` (`PHOTOS`); check with `strings file.jpeg | grep -E 'Clean Up|trainedAlgorithmic'`; photo `images/photos/grinder-on-table.jpeg`, rejected original IMG_0736.
