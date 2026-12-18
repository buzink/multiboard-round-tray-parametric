---
title: MakerWorld upload flow quirks
author: RobertB
date: 2026-12-18
branch: main
id: l-0567120c
scope: repo
status: active
replaces: l-5303b3c3
src: agent
touches:
  - tools/generate_round_tray_multi_plate_3mf.py
  - tools/make_listing_scad.py
---

Uploading the per-connector listings to MakerWorld's new upload flow (Dec 2026) in the in-app browser, and editing the old v8 listing (2726352): every 3MF row has its own hidden 'replace file' input, so new profiles must go through the drop zone input (accept .3mf, multiple=true), or they silently replace an existing row. The browser keeps at most 64 staged uploads per tab and 5 MiB per upload call, so upload 3MF files in pairs. Profile names are max 50 chars; browser.fill appends to React inputs, so set them with the native value setter plus an input event; set descriptions with ckeditorInstance.setData(). The default profile image is the model cover, so give every profile its own image (--profile-renders, or a notch photo for notch profiles) and remove the cover with button.picture-remove. Editing a published model (card menu > Bewerken) makes an edit draft that must be published again, and that re-checks old content against today's rules: v8 failed silently (Publish did nothing; the reason only shows as a toast after Next on each step) because its photos were 'Model images' instead of the required 3 'Real photos', and 16 old profile names were over 50 chars. Fix by re-uploading 3 photos through the Real photos input and shortening names (we dropped the word 'sizes'). Image remove needs a click on the hover button plus 'Verwijderen' in the confirm dialog, done one image at a time.
