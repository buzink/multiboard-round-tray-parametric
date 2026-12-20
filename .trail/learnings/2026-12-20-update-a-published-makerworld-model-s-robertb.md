---
title: "Update a published MakerWorld model's SCAD through an edit draft from the model page, not the old upload draft"
author: RobertB
date: 2026-12-20
branch: main
cost: { minutes: 1, tokens: 2197 }
id: l-76107298
scope: repo
status: active
src: agent
---

## Decided
- To replace the SCAD (or title, description, tags) of a published listing: open the live model page, menu "more" > Bewerken, then Bewerken next to the model in the dialog. That opens an editable edit draft (a new upload id, or a reused one) where Source Files can be changed. The original upload draft (creator-center/upload/<old id>/files) stays locked with "This draft has already been published and can no longer be edited".
- Upload the new SCAD first, then delete the old row (trash icon + "Verwijderen" in the confirm dialog). Both rows show "Dubbele naam" until the old one is gone. Open source stays checked. The live model keeps its old files until the edit draft is published and has passed review (Verifying, usually minutes).

## Watch out
- Live model pages show titles and tags in the account language (Dutch), so check the English title in the edit draft, not on the model page.
- Verify the live SCAD with the page data: __NEXT_DATA__ design JSON has "modelSize" next to "modelType":"scad"; it equals the local file size in bytes once the new version is live.
- Returning long strings or HTML from javascript_tool can come back as [BLOCKED: Cookie/query string data]; strip to plain characters first.

In the code: description = doc/listing-<key>-description.html set with ckeditorInstance.setData(); title with the native value setter plus an input event; compare with a SHA-256 of the description's words. Tags: old listings had "round tray", replaced by "round bin" on 2026-12-20.
