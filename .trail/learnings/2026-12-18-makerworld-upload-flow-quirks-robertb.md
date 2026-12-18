---
title: MakerWorld upload flow quirks
author: RobertB
date: 2026-12-18
branch: main
id: l-5303b3c3
scope: repo
status: active
src: agent
---

Uploading the per-connector listings to MakerWorld's new upload flow (Dec 2026) in the in-app browser: every 3MF row has its own hidden 'replace file' input, so new profiles must go through the drop zone input (accept .3mf, multiple=true), or they silently replace an existing row. The browser keeps at most 64 staged uploads per tab; open a new tab to go on. Profile names are max 50 chars; browser.fill appends to React inputs, so set them with the native value setter plus an input event. The default profile image is the model cover, so notch profiles need their own notch photo as cover.
