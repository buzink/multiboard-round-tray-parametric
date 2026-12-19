// MakerWorld profiles-page helpers for a per-connector listing draft.
// Paste into the page (Claude in Chrome javascript_tool) after setting:
//   window.__cfg = {board: '<board>', connector: '<connector>', tag: '<3MF tag>'};
// See the MakerWorld procedure in doc/plan-listings.md.
window.__cfg = window.__cfg || {};
window.__sleep = ms => new Promise(r => setTimeout(r, ms));
window.__drawer = () => [...document.querySelectorAll('.MuiDrawer-root,[role=presentation],[role=dialog]')].find(d => d.innerText.includes('Print profile name'));
window.__rows = () => [...document.querySelectorAll('button')].filter(b => /^(Edit|Bewerken)$/.test(b.innerText.trim())).map(b => { let p = b; for (let k = 0; k < 8; k++) { p = p.parentElement; if (/Plates?/.test(p.innerText)) break; } return { b, text: p.innerText }; });
window.__order = []; for (const h of [3, 20, 40, 100]) for (const n of ['', '-notch']) for (const s of ['small', 'medium']) __order.push(`round_tray-v9-${__cfg.tag}-h${h}${n}_${s}`);
window.__picImgs = () => [...__drawer().querySelectorAll('button.picture-remove')].map(btn => { let p = btn, img = null; for (let k = 0; k < 5 && !img; k++) { p = p.parentElement; img = p.querySelector('img'); } return { btn, src: img && img.src }; });
window.__open = async (i) => {
  const r = __rows()[i]; const stem = __order[i]; const plates = +(r.text.match(/(\d+) Plates/) || [0, 0])[1];
  r.b.scrollIntoView({ block: 'center' }); r.b.click(); await __sleep(1800); const dr = __drawer();
  const notch = /-notch/.test(stem); const h = (stem.match(/-h(\d+)/) || [])[1]; const small = plates == 14;
  if (small !== /_small$/.test(stem)) return { err: 'plate mismatch ' + stem + ' ' + plates };
  const name = `${notch ? 'Notch' : 'No notch'}, height ${h} mm, sizes ${small ? '11-141' : '151-201'} mm`;
  const desc = `<p>Round tray v9 for ${__cfg.board}, ${__cfg.connector}.</p><p>${notch ? 'With a notch in the front wall' : 'No notch'}, inside height ${h} mm, inner diameters ${small ? '11 to 141' : '151 to 201'} mm (one size per plate). ${small ? 'For A1 mini and larger printers.' : 'For A1 and larger printers.'}</p><p>0.2mm layer, 3 walls, 15% infill</p>`;
  const ni = dr.querySelector('input[type=text]'); ni.focus(); Object.getOwnPropertyDescriptor(HTMLInputElement.prototype, 'value').set.call(ni, name); ni.dispatchEvent(new Event('input', { bubbles: true })); ni.blur();
  dr.querySelector('.ck-editor__editable').ckeditorInstance.setData(desc);
  dr.querySelector('input[type=file]').setAttribute('aria-label', 'PROFILEIMG');
  window.__oldSrcs = __picImgs().map(x => x.src);
  return { i, stem, name, old: __oldSrcs.length };
};
// After uploading the profile image: remove the images that were there before (the default cover).
window.__removeOld = async () => {
  for (let t = 0; t < 10 && __picImgs().length <= __oldSrcs.length; t++) await __sleep(500);
  const now = __picImgs(); if (now.length <= __oldSrcs.length) return 'NO NEW IMAGE';
  for (const o of now.filter(x => __oldSrcs.includes(x.src))) {
    o.btn.click(); await __sleep(800);
    const dl = [...document.querySelectorAll('[role=dialog]')].find(d => /Verwijderen/.test(d.innerText) && !d.innerText.includes('Print profile name'));
    const ok = dl && [...dl.querySelectorAll('button')].find(b => b.innerText.trim() == 'Verwijderen'); if (ok) { ok.click(); await __sleep(800); }
  }
  const left = __picImgs(); return left.length + ' left, old remaining: ' + left.filter(x => __oldSrcs.includes(x.src)).length;
};
window.__save = async () => {
  const btn = () => __drawer() && [...__drawer().querySelectorAll('button')].filter(b => b.innerText.trim() == 'Opslaan').pop();
  for (let t = 0; t < 30 && btn() && btn().disabled; t++) await __sleep(500); // wait until the image upload is done
  for (let a = 0; a < 3 && __drawer(); a++) { const b = btn(); if (!b || b.disabled) break; b.click(); for (let t = 0; t < 8 && __drawer(); t++) await __sleep(500); }
  return __drawer() ? 'STILL OPEN' : 'saved';
};
window.__pageSave = async () => { [...document.querySelectorAll('button')].filter(b => b.innerText.trim() == 'Opslaan').pop().click(); await __sleep(2500); return [...document.querySelectorAll('[role=alert]')].map(a => a.innerText).join('/'); };
window.__step = async (next) => { const r = await __removeOld(); const s = await __save(); const o = next == null ? null : await __open(next); return { r, s, o }; };
'helpers ready';
