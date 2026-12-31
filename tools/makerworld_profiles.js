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
  const desc = `<p>Round bin v9 for ${__cfg.board}, ${__cfg.connector}.</p><p>${notch ? 'With a notch in the front wall' : 'No notch'}, inside height ${h} mm, inner diameters ${small ? '11 to 141' : '151 to 201'} mm (one size per plate). ${small ? 'For A1 mini and larger printers.' : 'For A1 and larger printers.'}</p><p>0.2mm layer, 3 walls, 15% infill${__cfg.support ? ', supports' : ''}</p>`;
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
// One upload for all profile images: put every __mw.jpeg in the input that __stageInput() adds (aria-label STAGE),
// then run __all(). It opens each profile, sets name and description, and replaces its image.
window.__stageInput = () => { const e = document.createElement('input'); e.type = 'file'; e.multiple = true; e.setAttribute('aria-label', 'STAGE'); e.id = 'stage'; e.style.cssText = 'position:fixed;top:0;left:0;z-index:9999'; document.body.prepend(e); return 'stage ready'; };
window.__useStaged = (stem) => {
  const f = [...document.getElementById('stage').files].find(x => x.name.startsWith(stem + '.3mf')); if (!f) return 'NO FILE ' + stem;
  const t = new DataTransfer(); t.items.add(f); const i = __drawer().querySelector('input[type=file]'); i.files = t.files; i.dispatchEvent(new Event('change', { bubbles: true })); return 'set';
};
window.__log = [];
window.__all = async (from = 0, to = 16) => {
  for (let i = from; i < to; i++) {
    const o = await __open(i); if (o.err) { __log.push(o.err); return; }
    const u = __useStaged(o.stem); if (u != 'set') { __log.push(u); return; }
    const r = await __removeOld(), s = await __save(); __log.push(`${i} ${o.name} | ${r} | ${s}`); if (s != 'saved' || !/^1 left/.test(r)) return; await __sleep(500);
  }
  __log.push('DONE');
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
