/* Corrections: one document of the deep pass through all its editions, as a block. Seen from above it is the page: every brick is a passage, as wide as it has words.
   Downwards lie its earlier editions, one layer each. Agent-written. Data: data/corrections.js, from git. */
(function () {
  'use strict';
  const A = window.Atlas, D = window.ATLAS, C = A.corr, h = A.h, K = window.Kit, T = K.THREE, V = (x, y, z) => new T.Vector3(x, y, z), css = (n) => A.css('--' + n);
  const q = new URLSearchParams(location.search), still = q.get('still') === '1', W = 200;
  const S = { doc: C.byName.get(q.get('doc') || 'STATE') || C.docs[0], sel: null, fnd: null, who: 'all', view: 'angle', level: 0, L: null, more: 8 };
  A.bar('corrections', { search: true, key: () => A.openKey(['contract:corrections', 'words'], h('p', { class: 'note' }, 'An edition is a commit that changed the document. Their order is a fact of git. It is no clock, and no part of the theory. A passage goes on with new words if the next edition has, in the same place, a passage with at least half of the words in common. Otherwise it ends there, and a new one begins.')) });
  const all = C.docs.reduce((s, d) => s + d.joints, 0), gone = C.docs.reduce((s, d) => s + d.out, 0), nums = C.docs.reduce((s, d) => s + d.nums, 0), right = C.X.findings.filter((f) => f.grade === 'confirmed').length, many = (n, one, more) => `${n.toLocaleString('en')} ${n === 1 ? one : more || one + 's'}`, note = (...a) => h('p', { class: 'note' }, ...a);
  A.$('#sub').textContent = `The deep pass corrects itself. ${many(C.X.audits.length, 'audit')} found ${many(C.X.findings.length - right, 'fault or gap', 'faults and gaps')}, and ${right} times that something is right. In ${C.docs.length} documents the words of a passage changed ${(all - nums).toLocaleString('en')} times, and only its numbers ${nums.toLocaleString('en')} times. ${gone.toLocaleString('en')} passages were taken out. Old and new text stand here side by side. ${A.builtFrom()}.`;

  /* ---------------------------------------------------------------- stage */
  const stage = new K.Stage(A.$('#stage'), { label: 'A block of layers. Each layer is one edition of the document, the newest on top, and each brick is one passage. The panel beside it holds the same facts as text. Arrow keys turn, shift and arrow keys move, plus and minus zoom, zero shows all.', shadowSize: 2048 });
  const TONES = ['now', 'old', 'out', 'named', 'other', 'sel', 'num'], tone = (n) => TONES.indexOf(n), mat = K.solids.dimmable(stage, { table: TONES.map(() => [[0.5, 0.5, 0.5], 0, 0.74]) }), lab = new K.Labels(stage, D.msdf, 40); lab.mat.depthTest = false; lab.mesh.renderOrder = 20;
  const cap = Math.max(...C.docs.map((d) => d.lines.reduce((s, l) => s + 2 * l.v.length, 0))), box = new T.BoxGeometry(1, 1, 1).translate(0, 0.5, 0), crowd = new K.solids.Crowd(stage, K.solids.part(box, 0), mat, cap); crowd.mesh.castShadow = crowd.mesh.receiveShadow = true; stage.radius = 900;
  const pick = new K.Picker(stage); pick.add(crowd.mesh, Array.from({ length: cap }, (_, i) => ({ i })), 1);

  /* the page: passages in the order of the text, from left to right and from the back to the front. A heading begins a new row. Widths are words; the number of rows decides the scale */
  function layout(d) {
    const wide = (l) => Math.max(...l.v.map((v) => v.n)), GAP = 5, most = Math.max(...d.lines.map(wide));
    const wrap = (R) => { let x = 0, r = 0; const at = []; d.lines.forEach((l, i) => { const w = wide(l); if (i && (x + w > R || (l.head && l.head < 3 && x))) { r++; x = 0; } at.push([x, r, w]); x += w + GAP; }); return { R, rows: r + 1, at }; };
    let best = null; for (let R = Math.max(most, 60); R < 20000; R = Math.ceil(R * 1.06)) { const b = wrap(R), ratio = R / (b.rows * 15), e = Math.abs(Math.log(ratio / 1.5)); if (!best || e < best.e) best = { ...b, e }; if (ratio > 4) break; }
    const u = W / best.R, dz = W / 1.5 / best.rows, E = d.last + 1, dy = Math.min(W * 0.42 / E, W * 0.06), Z = best.rows * dz, over = Math.min(dz * 0.16, 1.6), bricks = [];
    d.lines.forEach((l, i) => {
      const [x, r, w] = best.at[i], cx = (x + w / 2) * u - W / 2, cz = (r + 0.5) * dz - Z / 2; l.at = [cx, cz, w * u];
      l.v.forEach((v, j) => { bricks.push({ l, j, kind: j < l.v.length - 1 ? 'old' : l.out ? 'out' : 'now', x: cx, z: cz, w: Math.max(0.35, v.n * u), d: dz * 0.72, a: v.from, b: v.to + 1 }); if (j) bricks.push({ l, j, joint: true, kind: v.names.length ? 'named' : v.num ? 'num' : 'other', x: cx, z: cz, w: Math.max(0.35, Math.max(v.n, l.v[j - 1].n) * u) + over, d: dz * 0.72 + over, a: v.from, b: v.from }); });
    });
    return { d, bricks, dy, dz, Z, E, u, rows: best.rows };
  }
  /* what is shown, and what is faint */
  const SHOW = { all: ['everything', () => true], changed: ['changed passages', (l) => l.v.length > 1], named: ['changed after a named finding', (l) => l.v.some((v, i) => i && v.names.length)], out: ['passages that were taken out', (l) => l.out] };
  const hitLine = (l) => (S.sel ? l === S.sel : S.fnd ? l.v.some((v) => C.tags(v.text).has(S.fnd.id)) : SHOW[S.who][1](l));
  function put() {
    const L = S.L, Q = L.bricks, top = S.level + 1, th = Math.max(0.24, L.dy * 0.16);
    for (let i = 0; i < cap; i++) {
      const b = Q[i]; if (!b || b.a >= top || (b.joint && b.a >= top)) { crowd.put(i, 0, -999, 0, V(1e-4, 1e-4, 1e-4)); continue; }
      const y = b.a * L.dy, hi = Math.min(b.b, top) * L.dy; crowd.put(i, b.x, b.joint ? y - th / 2 : y, b.z, V(b.w, b.joint ? th : Math.max(0.02, hi - y), b.d));
    }
    stage.invalidate();
  }
  function paint() {
    const Q = S.L.bricks, free = !S.sel && !S.fnd && S.who === 'all', glass = Math.max(0.035, 0.17 * Math.min(1, Math.sqrt(180 / Q.length))), rest = Math.max(0.02, glass * 0.4);
    for (let i = 0; i < cap; i++) { const b = Q[i]; if (!b) { crowd.fade(i, 1); continue; } const on = free || hitLine(b.l); crowd.fade(i, free ? (b.joint || b.kind === 'out' ? 1 : glass) : on ? 1 : rest); crowd.paint(i, tone(b.kind)); }
  }

  /* the names of the sections at the left edge, and, for an opened passage, its editions and the findings that they name. No label covers another */
  const seen = { k: '' };
  function names() {
    lab.clear(); seen.k = ''; const L = S.L, d = L.d, y1 = (S.level + 1) * L.dy, size = still ? 15 : 12.5, ink = css('ink');
    if (S.sel) S.sel.v.slice(1).reverse().forEach((v) => lab.add({ text: `edition ${v.from + 1}${v.names.length ? ': ' + v.names.slice(0, 3).join(', ') + (v.names.length > 3 ? ' \u2026' : '') : ''}`, at: [S.sel.at[0] + S.sel.at[2] / 2 + 3, v.from * L.dy, S.sel.at[1] + L.dz * 0.4], size, align: 'left', pill: true, color: ink }));
    else if (S.view !== 'side') for (const l of d.lines) if (l.head && l.head < 3 && !l.out) { const t = C.bare(l.v[l.v.length - 1].text); lab.add({ text: t.length > 27 ? t.slice(0, 25).trim() + '\u2026' : t, at: [-W / 2 - 3, y1, l.at[1]], size, align: 'right', color: ink }); }
    if (!S.sel && S.view !== 'top') { lab.add({ text: `edition ${S.level + 1}`, at: [W / 2 + 4, y1, L.Z / 2], size, align: 'left', color: ink }); if (S.level > 0) lab.add({ text: 'edition 1', at: [W / 2 + 4, L.dy * 0.5, L.Z / 2], size, align: 'left', color: ink }); }
    lab.touch();
  }
  stage.ticks.push(() => {
    stage.camera.updateMatrixWorld(); const k = [...stage.camera.matrixWorld.elements, ...stage.camera.projectionMatrix.elements, stage.w, stage.h].map((v) => v.toFixed(3)).join(); if (k === seen.k) return false; seen.k = k; const put2 = [];
    for (const t of lab.items) { const [x, y] = stage.project(t.at), w = t.w * t.size, v = t.size * 0.72 + 2, x0 = t.at.x < -W / 2 ? x - w : x, hit = put2.some((p) => x0 < p[1] + 8 && x0 + w > p[0] - 8 && Math.abs(p[2] - y) < p[3] + v) || x0 < 2 || x0 + w > stage.w - 2 || y - v < 2 || y + v > stage.h - 2; if (!hit) put2.push([x0, x0 + w, y, v]); t.alpha = hit ? 0 : 1; }
    lab.touch(); return false;
  });

  /* ---------------------------------------------------------------- views */
  const VIEW = { angle: { yaw: -0.4, pitch: 0.52, persp: 0.7 }, side: { yaw: -0.2, pitch: 0.1, persp: 0.35 }, top: { yaw: 0, pitch: Math.PI / 2, persp: 0 } }, press = (sel, fn) => document.querySelectorAll(sel + ' button').forEach((b) => b.setAttribute('aria-pressed', String(fn(b))));
  const frame = () => { const L = S.L, H = L.E * L.dy; if (S.sel) { const [x, z, w] = S.sel.at, r = Math.max(w / 2 + 8, H * 0.55, 22); return new T.Box3(V(x - r, 0, z - r * 0.6), V(x + r * 1.5, H, z + r * 0.6)); } const edge = S.view === 'side' ? 4 : S.view === 'top' ? 54 : 30; return new T.Box3(V(-W / 2 - edge, 0, -L.Z / 2), V(W / 2 + (S.view === 'top' ? 2 : 18), H, L.Z / 2)); };
  const home = () => stage.rig.frame(frame(), { yaw: stage.rig.goal.yaw, pitch: stage.rig.goal.pitch, persp: stage.rig.goal.persp }, 1.03);
  function look(v, now) { S.view = v; Object.assign(stage.rig.goal, VIEW[v]); stage.rig.go({ ...home(), ...VIEW[v] }, now); press('#cam', (b) => b.dataset.v === v); names(); }

  /* ---------------------------------------------------------------- the panel */
  const con = A.$('#console'), GH = 'https://github.com/WILLxORxBILLY/obelisk-everything/commit/', ed = (d, e) => h('span', { class: 'id' }, `edition ${e + 1} of ${d.last + 1}, commit ${d.editions[e].commit}. ${d.editions[e].title}`);
  const dotSvg = (f) => h('span', { 'aria-hidden': 'true', html: `<svg width="14" height="14" viewBox="0 0 14 14" style="vertical-align:-2px">${C.dot(f, 7, 7, 5, css)}</svg>` });
  const fillWith = (...e) => con.replaceChildren(...e.filter(Boolean));
  const shut = (fn) => h('button', { class: 'btn ghost', 'aria-label': 'Close', onclick: fn }, '\u2715');
  const card = (f, open) => h('div', { class: 'fnd', 'data-fnd': f.id }, h('div', {}, dotSvg(f), ' ', h('b', {}, f.id), h('span', { class: 'note' }, `  ${C.SAY[f.grade]}. ${f.cites.length ? 'Named in a text.' : 'No text names it.'}`)),
    f.problem ? h('p', {}, h('b', {}, 'What was wrong. '), open || f.problem.length < 420 ? f.problem : f.problem.slice(0, 400) + '\u2026') : null, open && f.claim ? h('p', {}, h('b', {}, 'What the text said. '), f.claim) : null, f.fix ? h('p', {}, h('b', {}, 'What to do. '), open || f.fix.length < 420 ? f.fix : f.fix.slice(0, 400) + '\u2026') : null,
    open ? h('span', { class: 'id' }, `${f.at}${f.file ? '. About ' + [].concat(f.file).join(', ') : ''}`) : h('button', { class: 'btn', onclick: () => finding(f) }, 'Read all of it'));
  const words = (cls, parts) => h('p', { class: 'text ' + cls }, parts.map(([k, t]) => (k < 0 ? h('del', {}, t) : k > 0 ? h('ins', {}, t) : t)));
  const line = (l, extra) => { const d = C.docs[l.doc], t = l.v[l.v.length - 1]; return h('li', {}, h('button', { 'data-line': l.k, onclick: () => { show(d); choose(l); } }, h('span', { class: 'n' }, extra == null ? '' : extra), h('span', {}, h('small', {}, (l.doc !== S.doc.i ? d.short + '. ' : '') + (l.part || '')), h('br'), C.bare(t.text).slice(0, 150) + (C.bare(t.text).length > 150 ? '\u2026' : '')))); };
  let charts = null;
  function dotsBox() {
    const w = 430, d = C.dots(w, css, { r: 2.9, dy: 6.7, sel: S.fnd && S.fnd.id }), e = h('div', { class: 'fig dots', html: `<svg viewBox="0 0 ${w} ${d.h}" role="img" aria-label="${C.X.findings.length} findings of ${C.X.audits.length} audits. The list below and the search hold the same facts.">${d.svg}</svg>` });
    const near = (ev) => { const b = e.firstChild.getBoundingClientRect(), x = ((ev.clientX - b.left) / b.width) * w, y = ((ev.clientY - b.top) / b.height) * d.h; let m = null; for (const t of d.at) { const r = Math.hypot(t[0] - x, t[1] - y); if (r < 8 && (!m || r < m[0])) m = [r, t[2]]; } return m ? C.F.get(m[1]) : null; };
    e.addEventListener('click', (ev) => { const f = near(ev); if (f) finding(f); }); e.addEventListener('pointermove', (ev) => { const f = near(ev); if (f) A.tip.show(ev.clientX, ev.clientY, { h: `${f.id}, ${C.SAY[f.grade]}`, m: f.problem.slice(0, 220) + (f.problem.length > 220 ? '\u2026' : ''), c: f.cites.length ? 'A text names it.' : 'No text names it.' }); else A.tip.hide(); }); e.addEventListener('pointerleave', () => A.tip.hide());
    return e;
  }
  const dotsPart = () => { const g = C.GRADES.map((k) => [k, C.X.findings.filter((f) => f.grade === k)]), named = C.X.findings.filter((f) => f.cites.length).length; return h('div', { id: 'audits' }, h('h3', {}, 'Every finding of every audit'), dotsBox(), note(`One dot for each finding, one column for each audit, in the order in which they were committed. {Black}: high (${g[0][1].length}). Grey: medium (${g[1][1].length}). {Pale}: low (${g[2][1].length}). A short bar: checked and found right (${g[3][1].length}). A full dot: a text of the deep pass names it (${named}). A ring: no text does. For many of those only the title of a commit says that the audit was applied.`), highPart()); };
  /* of the faults that an audit called high: what do the texts say about them? */
  const highPart = () => { const H = C.X.findings.filter((f) => f.grade === 'high'), by = (k) => H.filter((f) => C.fate(f) === k), u = by('unknown'); return h('div', { id: 'high' }, h('h3', {}, `The ${H.length} high ones`), h('p', { style: 'margin:0' }, `For ${by('changed').length} a change of words names the finding. ${many(by('named').length, 'more is', 'more are')} named in a text without such a change. For ${u.length} no text says what was done.`), h('details', { style: 'margin-top:6px' }, h('summary', {}, `Show these ${u.length}`), h('ul', { class: 'gl ql' }, u.map((f) => h('li', {}, h('button', { onclick: () => finding(f) }, h('span', { class: 'n' }, ''), h('span', {}, h('b', {}, f.id), ' ', h('small', {}, f.problem.slice(0, 150) + (f.problem.length > 150 ? '\u2026' : ''))))))))); };
  function fill() {
    const d = S.doc, L = S.L;
    if (S.fnd && !S.sel) {
      const f = S.fnd, hit = f.cites.map(([a, b]) => C.docs[a].lines[b]);
      fillWith(h('div', { style: 'display:flex;align-items:start;gap:10px' }, h('h2', { style: 'flex:1' }, `Finding ${f.id}`), shut(() => finding(null))), card(f, true), h('div', {}, h('h3', {}, hit.length ? `${many(hit.length, 'passage')} that named it, in some edition` : 'No passage names it'), h('ul', { class: 'gl ql' }, hit.map((l) => line(l)))), dotsPart());
    } else if (S.sel) {
      const l = S.sel, V2 = l.v, n = V2.length, named = [...new Set(V2.flatMap((v, i) => (i ? v.names : [])))].map((i) => C.F.get(i));
      fillWith(h('div', { style: 'display:flex;align-items:start;gap:10px' }, h('h2', { style: 'flex:1' }, `${d.short}${l.part ? ', ' + l.part : ''}`), shut(() => choose(null))),
        h('p', { style: 'margin:0', id: 'said' }, `${l.out ? `Taken out after edition ${l.b + 1}. ` : ''}${n === 1 ? (l.a ? `Here since edition ${l.a + 1}, with the same words.` : 'The same words in every edition.') : `Its words changed ${many(n - 1, 'time')}.`}`),
        n > 1 ? h('p', { class: 'note' }, h('span', { class: 'text', style: 'padding:0;border:0' }, h('del', {}, 'Words that went')), ', ', h('span', { class: 'text', style: 'padding:0;border:0' }, h('ins', {}, 'words that came'))) : null,
        h('div', {}, V2.map((v, i) => [v, i]).reverse().map(([v, i]) => h('div', { class: 'ver', 'data-ver': i }, ed(d, v.from), words(i === n - 1 && !l.out ? 'now' : '', i ? C.diff(V2[i - 1].text, v.text) : [[0, v.text]]), v.names.length && i ? h('div', {}, v.names.map((k) => card(C.F.get(k)))) : null))),
        h('p', { class: 'note' }, h('a', { href: '../' + d.name }, d.name), '. The editions stand in the order of their commits.'));
      void named;
    } else {
      const lev = h('input', { type: 'range', id: 'lev', min: 1, max: d.last + 1, step: 1, value: S.level + 1, 'aria-valuetext': 'edition ' + (S.level + 1), oninput: (e) => { S.level = +e.target.value - 1; e.target.setAttribute('aria-valuetext', 'edition ' + (S.level + 1)); A.$('#lo').textContent = S.level + 1; A.$('#lt').replaceChildren(ed(d, S.level)); put(); names(); } });
      const real = (l) => l.v.slice(1).filter((v) => !v.num).length, often = d.lines.filter((l) => l.v.length > 1).sort((a, b) => real(b) - real(a) || a.k - b.k).filter((l) => real(l)), out = d.lines.filter((l) => l.out), wd = d.short === 'STATE' ? C.withdrawn() : [];
      fillWith(
        h('div', {}, h('h2', {}, d.short), h('p', { id: 'lc' }, `${many(d.last + 1, 'edition')}. ${many(d.lines.filter((l) => !l.out).length, 'passage')} in the newest one. Words changed ${many(d.joints - d.nums, 'time')}, and only numbers ${many(d.nums, 'time')}, in ${many(d.moved, 'passage')}; ${d.named} of these changes name a finding of an audit. ${many(d.out, 'passage was', 'passages were')} taken out.`), h('div', { class: 'rng' }, h('label', { for: 'lev' }, 'Show up to edition'), lev, h('output', { for: 'lev', id: 'lo' }, S.level + 1)), h('p', { id: 'lt', style: 'margin:4px 0 0' }, ed(d, S.level)), note('From above the block is the page: each brick is one passage, as wide as it has words. Downwards lie the earlier editions, one layer each. A plate between two bricks: the words changed there. {Black} plate: the new words name a finding. {Pale} plate: only numbers changed. Solid brick that ends below the top: taken out.')),
        wd.length ? h('div', { id: 'withdrawn' }, h('h3', {}, `Withdrawn, in the words of ${d.short}: ${wd.length} entries`), h('ul', { class: 'gl ql' }, wd.map((l) => line(l)))) : null,
        dotsPart(),
        often.length ? h('div', {}, h('h3', {}, 'Changed most often'), note('Changes of numbers only do not count here.'), h('ul', { class: 'gl', id: 'often' }, often.slice(0, S.more).map((l) => line(l, real(l))), often.length > S.more ? h('li', {}, h('button', { onclick: () => { S.more = 1e9; fill(); } }, h('span', {}), h('b', {}, `Show all ${often.length}`), '')) : null)) : null,
        out.length ? h('div', {}, h('h3', {}, `Taken out: ${out.length}`), h('ul', { class: 'gl ql', id: 'outs' }, out.slice(0, S.more * 2).map((l) => line(l)), out.length > S.more * 2 ? h('li', {}, h('button', { onclick: () => { S.more = 1e9; fill(); } }, h('span', {}), h('b', {}, `Show all ${out.length}`))) : null)) : null,
        h('div', {}, h('h3', {}, 'What this does not say'), note('A change of words is not always the repair of a fault: new results are added in the same way. And the history in git begins with an edition that was large already. What the deep pass corrected before that is in its list of versions, in WRITE-UP.')));
    }
  }
  const link = () => { if (still) return; try { history.replaceState(null, '', location.pathname + `?doc=${S.doc.short}` + (S.sel ? `#${S.sel.k}` : S.fnd ? `#${S.fnd.id}` : '')); } catch (e) { /* file pages may refuse */ } };
  function choose(l, now) { S.sel = l; if (l && S.view === 'top') S.view = 'angle'; if (l && S.level < l.v[l.v.length - 1].from) { S.level = S.doc.last; put(); } paint(); names(); fill(); con.scrollTop = 0; if (l) stage.rig.goal.pitch = Math.min(stage.rig.goal.pitch, 0.5); stage.rig.go({ ...home(), yaw: stage.rig.goal.yaw, pitch: stage.rig.goal.pitch, persp: l ? 0.7 : stage.rig.goal.persp }, now); link(); A.say(l ? `${C.bare(l.v[l.v.length - 1].text).slice(0, 160)}` : S.doc.short); }
  function finding(f, now) { S.fnd = f; S.sel = null; if (f && f.cites.length && !f.cites.some(([a]) => a === S.doc.i)) show(C.docs[f.cites[0][0]], true); paint(); names(); fill(); con.scrollTop = 0; stage.rig.go({ ...home(), yaw: stage.rig.goal.yaw, pitch: stage.rig.goal.pitch }, now); link(); A.say(f ? `Finding ${f.id}. ${f.problem.slice(0, 160)}` : 'All findings.'); }
  function show(d, keep) { if (S.doc === d && S.L) return; S.doc = d; S.sel = null; if (!keep) S.fnd = null; S.more = 8; S.level = d.last; S.L = layout(d); A.$('#doc').value = d.short; who2(); put(); paint(); look(S.view || 'angle', true); fill(); link(); }

  /* ---------------------------------------------------------------- pointing and controls */
  const sel = A.$('#doc'), who = A.$('#who'); sel.append(...C.docs.map((d) => h('option', { value: d.short }, `${d.short} (${d.last + 1} editions, ${many(d.joints, 'change')})`)));
  const who2 = () => { who.replaceChildren(...Object.entries(SHOW).map(([k, [t, f]]) => h('option', { value: k }, `${t} (${S.doc.lines.filter(f).length})`))); who.value = S.who; };
  sel.addEventListener('change', () => show(C.byName.get(sel.value))); who.addEventListener('change', () => { S.who = who.value; S.sel = S.fnd = null; paint(); names(); fill(); A.say('Shown: ' + who.selectedOptions[0].textContent); });
  stage.onclick = (x, y) => { const t = pick.at(x, y), b = t && S.L.bricks[t.i]; choose(b ? b.l : null); };
  stage.canvas.addEventListener('pointermove', (e) => { if (stage.rig.dragging) return A.tip.hide(); const r = stage.canvas.getBoundingClientRect(), t = pick.at(e.clientX - r.left, e.clientY - r.top), b = t && S.L.bricks[t.i]; stage.canvas.style.cursor = b ? 'pointer' : ''; if (!b) return A.tip.hide(); const v = b.l.v[b.j], s = C.bare(v.text); A.tip.show(e.clientX, e.clientY, { h: b.joint ? `The words changed in edition ${v.from + 1}` : v.from === v.to ? `Edition ${v.from + 1}` : `Editions ${v.from + 1} to ${v.to + 1}`, m: s.slice(0, 240) + (s.length > 240 ? '\u2026' : ''), c: v.names.length && b.j ? 'Names ' + v.names.join(', ') : b.kind === 'out' ? 'Taken out after this.' : b.kind === 'old' ? 'Old words.' : '' }); });
  stage.canvas.addEventListener('pointerleave', () => A.tip.hide());
  stage.rig.home = home; stage.onresize = () => { stage.rig.go(home(), true); };
  const turn0 = stage.rig.turn.bind(stage.rig); stage.rig.turn = (a, b) => { turn0(a, b); if (S.view === 'top' || S.view === 'side') { S.view = 'angle'; names(); } press('#cam', () => false); };
  A.$('#cam').addEventListener('click', (e) => { const b = e.target.closest('button'); if (b) look(b.dataset.v); });
  addEventListener('keydown', (e) => { if (e.target.closest && e.target.closest('input,select,dialog')) return; const v = { a: 'angle', s: 'side', t: 'top' }[e.key]; if (v) look(v); if (e.key === 'Escape' && (S.sel || S.fnd)) { if (S.sel) choose(null); else finding(null); } });
  addEventListener('atlas-layout', () => { setTimeout(() => stage.resize(), 30); setTimeout(() => stage.resize(), 240); });
  A.finder([...C.X.findings.map((f) => ({ id: f.id, title: f.problem.slice(0, 110), sub: `finding, ${C.SAY[f.grade]}`, text: f.claim + ' ' + f.problem + ' ' + f.fix, icon: '', go: () => finding(f) })), ...C.docs.flatMap((d) => d.lines.map((l) => ({ id: d.short, title: C.bare(l.v[l.v.length - 1].text).slice(0, 110), sub: `${l.part}${l.v.length > 1 ? '. Changed ' + many(l.v.length - 1, 'time') : ''}${l.out ? '. Taken out' : ''}`, text: l.v.map((v) => v.text).join(' '), icon: '', go: () => { show(d); choose(l); } })))], 'Search all passages, old and new, and all findings');
  function theme() {
    const dark = A.theme() === 'dark', P = mat.userData.u.tC.value; stage.theme(dark, dark ? '#131313' : '#f4f4f4');
    TONES.forEach((t, i) => P[i].set((dark ? { now: '#c9c9c9', old: '#7a7a7a', out: '#4a4a4a', named: '#ffffff', other: '#9a9a9a', sel: '#ffffff', num: '#565656' } : { now: '#efefef', old: '#b4b4b4', out: '#6e6e6e', named: '#0c0c0c', other: '#8f8f8f', sel: '#161616', num: '#cfcfcf' })[t]));
    for (const t of lab.items) t.color.set(css('ink')); stage.aim(V(-0.5, 1.2, 0.62), 190, V(0, 10, 0)); lab.touch(); stage.invalidate();
  }
  addEventListener('atlas-theme', () => { theme(); names(); fill(); });
  if (still) { A.$('#hint').hidden = true; A.$('.work').classList.remove('split'); con.hidden = true; }
  const d0 = S.doc, hash = decodeURIComponent(location.hash.slice(1)); S.doc = null; theme(); show(d0);
  look('angle', true); if (/^\d+$/.test(hash) && d0.lines[+hash]) choose(d0.lines[+hash], true); else if (C.F.has(hash)) finding(C.F.get(hash), true);
  window.atlasCounts = () => ({ sub: A.$('#sub').textContent, high: (document.querySelector('#high') || { textContent: '' }).textContent, nums: S.doc.nums, documents: C.docs.length, passages: S.doc.lines.length, editions: S.doc.last + 1, changes: S.doc.joints, findings: document.querySelectorAll('#audits [data-id]').length, withdrawn: document.querySelectorAll('#withdrawn [data-line]').length });
  window.atlasView = { S, C, show, choose, finding, look, put, paint, names, stage, lab, crowd, layout, home, fill, cap };
  window.atlasReady = document.fonts.ready.then(() => true);
})();
