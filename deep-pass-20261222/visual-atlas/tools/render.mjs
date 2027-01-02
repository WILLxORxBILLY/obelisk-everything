/* Renders the atlas with the pre-installed Chromium: stills for the home page, print plates (SVG and PDF), and the page probes that
   tools/check.py reads. Agent-written. usage: node tools/render.mjs stills|plates|probe [outfile] */
import { createRequire } from 'node:module';
import { fileURLToPath, pathToFileURL } from 'node:url';
import path from 'node:path';
import fs from 'node:fs';
import os from 'node:os';
import { createHash } from 'node:crypto';
const require = createRequire(import.meta.url);
const { chromium } = require('playwright');
const ATLAS = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..');
const url = (p) => pathToFileURL(path.join(ATLAS, p.split(/[?#]/)[0])).href + (p.match(/[?#].*$/) || [''])[0];
const [, , mode, out] = process.argv;
const only = (process.env.ONLY || '').split(',').filter(Boolean); /* ONLY=home,claims renders just those views, for work on one page; the checks never use it */
const VIEWS = JSON.parse(fs.readFileSync(path.join(ATLAS, 'tools', 'views.json'), 'utf8')).filter((v) => !only.length || only.includes(v.id));
const noise = /GPU stall|GL Driver Message|No available adapters/;

async function open(ctx, page, log) {
  const p = await ctx.newPage();
  p.on('pageerror', (e) => log.push('page error: ' + e.message));
  p.on('console', (m) => { if (['error', 'warning'].includes(m.type()) && !noise.test(m.text())) log.push(m.type() + ': ' + m.text().slice(0, 300)); });
  p.on('request', (r) => { if (!/^(file|data|blob):/.test(r.url())) log.push('network request: ' + r.url().slice(0, 120)); });
  await p.goto(url(page));
  await p.waitForFunction('window.atlasReady', null, { timeout: 30000 });
  await p.evaluate('window.atlasReady');
  return p;
}
const settle = (p) => p.evaluate(() => { const v = window.atlasView, t = v && v.T3 && v.T3(); if (t && t.stage) t.stage.settle(); });

/* which hues does a picture really hold? Every pixel, in OKLab: a pixel with colour must have the hue of a role (tools/encodings.json) */
const hues = (page, png, allow) => page.evaluate(async ([d, allow]) => {
  const i = new Image(); i.src = 'data:image/png;base64,' + d; await i.decode();
  const c = document.createElement('canvas'); c.width = i.width; c.height = i.height;
  const x = c.getContext('2d', { willReadFrequently: true }); x.drawImage(i, 0, 0);
  const p = x.getImageData(0, 0, c.width, c.height).data, lin = new Float64Array(256), seen = new Map();
  for (let k = 0; k < 256; k++) { const v = k / 255; lin[k] = v <= 0.04045 ? v / 12.92 : ((v + 0.055) / 1.055) ** 2.4; }
  for (let k = 0; k < p.length; k += 4) { if (Math.max(p[k], p[k + 1], p[k + 2]) - Math.min(p[k], p[k + 1], p[k + 2]) < 9) continue; const q = (p[k] << 16) | (p[k + 1] << 8) | p[k + 2]; seen.set(q, (seen.get(q) || 0) + 1); }
  let colour = 0, bad = 0, grey = p.length / 4; const by = {}, odd = [];
  for (const [q, n] of seen) {
    const r = lin[q >> 16], g = lin[(q >> 8) & 255], b = lin[q & 255], l = Math.cbrt(0.4122214708 * r + 0.5363325363 * g + 0.0514459929 * b), m = Math.cbrt(0.2119034982 * r + 0.6806995451 * g + 0.1073969566 * b), s = Math.cbrt(0.0883024619 * r + 0.2817188376 * g + 0.6299787005 * b);
    const A = 1.9779984951 * l - 2.428592205 * m + 0.4505937099 * s, B = 0.0259040371 * l + 0.7827717662 * m - 0.808675766 * s, C = Math.hypot(A, B);
    if (C < 0.03) continue;
    const h = ((Math.atan2(B, A) * 180) / Math.PI + 360) % 360, [name, off] = Object.entries(allow).map(([k, v]) => [k, Math.abs(((h - v + 540) % 360) - 180)]).sort((u, v) => u[1] - v[1])[0];
    colour += n; grey -= n;
    if (off > 15) { bad += n; odd.push(['#' + q.toString(16).padStart(6, '0'), n]); } else by[name] = (by[name] || 0) + n;
  }
  return { colour, bad, by, odd: odd.sort((u, v) => v[1] - u[1]).slice(0, 4) };
}, [png.toString('base64'), allow]);

/* a PDF without the hour of its making, so that the same source gives the same file */
const fixed = (f) => fs.writeFileSync(f, Buffer.from(fs.readFileSync(f).toString('latin1').replace(/(\/(?:CreationDate|ModDate) \(D:)\d{14}/g, '$120270101000000'), 'latin1'));

/* what a picture was made from: one checksum over the page, all that it loads (not the result of the checks), and the wish in views.json. tools/check.py
   works it out again, so a picture that is older than its data, or another picture, does not pass */
const sha = (x) => createHash('sha256').update(x).digest('hex'), file = (f) => fs.readFileSync(path.join(ATLAS, f));
const madeFrom = (page, wish) => { const f = page.split(/[?#]/)[0], html = file(f).toString('utf8'), loads = [...html.matchAll(/(?:src|href)="((?:assets|data)\/[\w.-]+\.(?:js|css))"/g)].map((m) => m[1]).filter((x) => x !== 'data/checks.js'); return sha([f, ...loads].map((x) => x + ' ' + sha(file(x))).join('\n') + '\n' + JSON.stringify(wish)); };
const keep = (dir, made) => { const f = path.join(ATLAS, dir, 'made-from.json'), old = fs.existsSync(f) ? JSON.parse(fs.readFileSync(f, 'utf8')) : {}; fs.writeFileSync(f, JSON.stringify(Object.fromEntries(Object.entries({ ...old, ...made }).filter(([n]) => fs.existsSync(path.join(ATLAS, dir, n))).sort()), null, 1) + '\n'); };

/* run jobs side by side, a few at a time */
const pool = async (jobs, n = 4) => { const q = jobs.slice(), run = async () => { while (q.length) await q.shift()(); }; await Promise.all(Array.from({ length: Math.min(n, q.length) }, run)); };
/* a browser draws all its pages in one graphics process, on about one core. So several browsers share the pages */
const WIDE = Math.max(1, Math.min(4, os.cpus().length)), browsers = await Promise.all(Array.from({ length: mode === 'plates' ? 1 : WIDE }, () => chromium.launch({ args: ['--ignore-gpu-blocklist'] })));
let turn = 0;
const b = { newContext: (o) => browsers[turn++ % browsers.length].newContext(o), close: () => Promise.all(browsers.map((x) => x.close())) };
try {
  if (mode === 'stills') {
    const jobs = [], made = {};
    for (const v of VIEWS) for (const s of v.stills || []) for (const theme of ['light', 'dark']) jobs.push(async () => {
      const ctx = await b.newContext({ viewport: { width: s.w, height: s.h }, deviceScaleFactor: s.dpr || 2, reducedMotion: 'reduce', offline: true }), log = [];
      const p = await open(ctx, v.page + (v.page.includes('?') ? '&' : '?') + 'still=1&theme=' + theme + (s.query ? '&' + s.query : ''), log);
      if (s.js) await p.evaluate(s.js);
      /* the picture is the stage and nothing else: first make the window so high that the stage has the wanted height, then cut along its edges */
      const stage = () => p.evaluate(() => { const r = document.querySelector('.stage').getBoundingClientRect(); return { x: r.left, y: r.top, width: r.width, height: r.height }; });
      for (let k = 0; k < 2; k++) { const r = await stage(), v = p.viewportSize(), h = Math.round(v.height + s.h - r.height); if (h !== v.height) { await p.setViewportSize({ width: v.width, height: h }); await p.waitForTimeout(150); } }
      await p.waitForTimeout(s.wait || 500);
      await settle(p);
      const clip = await stage();
      if (Math.abs(clip.width - s.w) > 1 || Math.abs(clip.height - s.h) > 1) throw new Error(`${v.id}: the stage is ${clip.width} by ${clip.height}, not ${s.w} by ${s.h}`);
      const png = await p.screenshot({ clip });
      const q = await ctx.newPage();
      /* quality 1 is the lossless form: a lossy one mixes the hues of thin lines, and a hue is a fact here */
      const webp = await q.evaluate(async ([d, w, h]) => { const i = new Image(); i.src = 'data:image/png;base64,' + d; await i.decode(); const k = w / i.width, c = document.createElement('canvas'); c.width = w; c.height = Math.round(h * k); const x = c.getContext('2d'); x.imageSmoothingQuality = 'high'; x.drawImage(i, 0, 0, c.width, c.height); return c.toDataURL('image/webp', 1).split(',')[1]; }, [png.toString('base64'), s.out || 1680, s.h * (s.dpr || 2)]);
      const f = path.join(ATLAS, 'stills', `${s.name || v.id}-${theme}.webp`);
      fs.writeFileSync(f, Buffer.from(webp, 'base64'));
      made[path.basename(f)] = { sha256: sha(fs.readFileSync(f)), from: madeFrom(v.page, s) };
      console.log(path.relative(ATLAS, f), fs.statSync(f).size, log.length ? log.join(' | ') : 'clean');
      await ctx.close();
    });
    await pool(jobs);
    keep('stills', made);
  } else if (mode === 'plates') {
    const jobs = [], made = {}, note = (s, ...fs_) => { for (const n of fs_) made[n] = { sha256: sha(file('plates/' + n)), from: madeFrom(s.page, s) }; };
    for (const v of VIEWS) for (const s of v.plates || []) jobs.push(async () => {
      const ctx = await b.newContext({ viewport: { width: 1400, height: 900 }, offline: true }), log = [];
      await ctx.route('**/assets/fonts.css', (r) => r.fulfill({ contentType: 'text/css', body: file('assets/fonts-print.css') })); /* fixed weights: a variable font goes into a PDF as Type 3 */
      const p = await open(ctx, s.page, log);
      const pdf = path.join(ATLAS, 'plates', s.name + '.pdf'), foot = (t) => `<div style="width:100%;font-size:7.5px;color:#575757;padding:0 18mm;display:flex;justify-content:space-between;font-family:'Liberation Sans',Arial,sans-serif"><span>${t}</span><span><span class="pageNumber"></span> of <span class="totalPages"></span></span></div>`;
      if (s.paper) { /* a page as an article, on sheets of paper */
        await p.pdf({ path: pdf, format: s.paper, printBackground: true, displayHeaderFooter: true, headerTemplate: '<span></span>', footerTemplate: foot(s.foot || ''), margin: { top: '19mm', right: '18mm', bottom: '20mm', left: '18mm' } });
        fixed(pdf);
        note(s, s.name + '.pdf');
        console.log('plates/' + s.name, s.paper, 'pdf', fs.statSync(pdf).size, log.length ? log.join(' | ') : 'clean');
        return ctx.close();
      }
      const r = await p.evaluate(() => window.atlasPlate());
      fs.writeFileSync(path.join(ATLAS, 'plates', s.name + '.svg'), r.svg);
      await p.pdf({ path: pdf, width: r.mm[0] + 'mm', height: r.mm[1] + 'mm', printBackground: true, pageRanges: '1', margin: { top: 0, right: 0, bottom: 0, left: 0 } });
      fixed(pdf);
      note(s, s.name + '.svg', s.name + '.pdf');
      console.log('plates/' + s.name, r.mm.join(' x ') + ' mm', 'svg', r.svg.length, 'pdf', fs.statSync(path.join(ATLAS, 'plates', s.name + '.pdf')).size, log.length ? log.join(' | ') : 'clean');
      await ctx.close();
    });
    await pool(jobs);
    keep('plates', made);
  } else if (mode === 'probe') {
    const res = Object.fromEntries(VIEWS.map((v) => [v.id, null])), C = JSON.parse(fs.readFileSync(path.join(ATLAS, 'tools', 'encodings.json'), 'utf8')).colour, ang = (u, v) => ((Math.atan2(u * Math.sin((C.hue.u * Math.PI) / 180) + v * Math.sin((C.hue.v * Math.PI) / 180), u * Math.cos((C.hue.u * Math.PI) / 180) + v * Math.cos((C.hue.v * Math.PI) / 180)) * 180) / Math.PI + 360) % 360, allow = Object.fromEntries(Object.entries(C.roles).filter(([, r]) => r.at[0] || r.at[1]).map(([k, r]) => [k, ang(...r.at)]));
    const LONG = ['shares', 'algebra', 'islands', 'claims', 'papers', 'twins', 'lanes', 'corrections', 'join'], late = (v) => (LONG.indexOf(v.id) + 99) % 99;       // the long ones first, so that none is left over at the end
    await pool(VIEWS.slice().sort((x, y) => late(x) - late(y)).map((v) => async () => {
      const ctx = await b.newContext({ viewport: { width: 1500, height: 950 }, deviceScaleFactor: 1, reducedMotion: 'reduce', offline: true }), log = [], t0 = Date.now();
      const p = await open(ctx, v.page, log), o = (res[v.id] = { page: v.page });
      await p.waitForTimeout(300);
      await settle(p);
      o.ms = Date.now() - t0;
      o.counts = await p.evaluate(() => (window.atlasCounts ? window.atlasCounts() : null));
      if (v.probe) { await p.addScriptTag({ path: path.join(ATLAS, 'tools', 'probes.js') }); o.probe = await p.evaluate(v.probe); await settle(p); }
      if (v.hover) { /* point at marks where the page says they are, and read back what the page thinks is under the pointer */
        o.hover = [];
        for (const t of await p.evaluate(v.hover)) { await p.mouse.move(t.x, t.y); await p.waitForTimeout(60); o.hover.push({ want: t.want, got: await p.evaluate(() => { const e = document.querySelector('#tip'); return e && e.classList.contains('on') ? e.querySelector('.h').textContent : null; }) }); }
      }
      if (v.keys) { o.keys = []; for (const k of v.keys) { if (k.js) await p.evaluate(k.js); if (k.press) await p.keyboard.press(k.press); if (k.type) await p.keyboard.type(k.type); if (k.focus) await p.focus(k.focus); await p.waitForTimeout(k.wait || 60); if (k.read) o.keys.push({ name: k.name, got: await p.evaluate(k.read) }); } }
      if (v.hues) { /* the colours on the glass, in both themes and in every state listed */
        o.hues = [];
        const eye = await ctx.newPage();
        for (const theme of ['light', 'dark']) for (const js of v.hues) { await p.evaluate((t) => Atlas.setTheme(t, true), theme); if (js) await p.evaluate(js); await p.waitForTimeout(120); await settle(p); o.hues.push({ theme, state: js || 'as opened', ...(await hues(eye, await p.screenshot(), allow)) }); }
        await eye.close();
      }
      o.log = log;
      o.overflow = await p.evaluate(() => document.documentElement.scrollWidth - innerWidth);
      o.raw = await p.evaluate(() => (document.body.innerText.match(/.{0,30}\{(?:black|dark|pale)\}.{0,20}/gi) || []));
      o.unnamed = await p.evaluate(() => [...document.querySelectorAll('button,a[href],input,select,canvas,img')].filter((e) => !(e.getAttribute('aria-label') || e.getAttribute('title') || (e.textContent || '').trim() || e.getAttribute('alt') != null || (e.labels && e.labels.length))).length);
      await ctx.close();
      /* the same page on a phone: how much wider than the screen, names of buttons that are cut, the height of the 3D picture, and the current tab in the bar */
      const small = await b.newContext({ viewport: { width: 390, height: 844 }, deviceScaleFactor: 1, reducedMotion: 'reduce', hasTouch: true, offline: true }), m = await open(small, v.page, log); await m.waitForTimeout(250);
      o.phone = await m.evaluate(() => {
        const seen = (e) => e.getClientRects().length > 0, nav = document.querySelector('.bar nav'), tab = nav && nav.querySelector('[aria-current]'), a = nav && nav.getBoundingClientRect(), c = tab && tab.getBoundingClientRect();
        return { wide: document.documentElement.scrollWidth - innerWidth, cut: [...document.querySelectorAll('.seg button, .btn')].filter((e) => seen(e) && (e.scrollWidth > e.clientWidth + 1 || e.scrollHeight > e.clientHeight + 1)).map((e) => e.textContent.slice(0, 24)), stage: [...document.querySelectorAll('.pane.stage')].filter(seen).map((e) => Math.round(e.getBoundingClientRect().height)), tab: !tab || (c.left >= a.left - 1 && c.right <= a.right + 1) };
      });
      await small.close();
      /* the names in the 3D views, on a screen of common size */
      const mid = await b.newContext({ viewport: { width: 1440, height: 900 }, deviceScaleFactor: 1, reducedMotion: 'reduce', offline: true }), n = await open(mid, v.page, log);
      await n.addScriptTag({ path: path.join(ATLAS, 'tools', 'probes.js') });
      o.names = await n.evaluate((id) => window.PROBES.names(id), v.id);
      await mid.close();
      o.took = Date.now() - t0;
    }));
    if (!only.length || only.includes('home')) { /* the reading path: follow every link as it is written, on a phone, and read what the page then shows */
      const steps = JSON.parse(fs.readFileSync(path.join(ATLAS, 'tools', 'tour.json'), 'utf8')).steps, got = (res.tour = steps.map(() => null));
      await pool(steps.map((s, i) => async () => {
        const ctx = await b.newContext({ viewport: { width: 390, height: 844 }, deviceScaleFactor: 1, reducedMotion: 'reduce', hasTouch: true, offline: true }), log = [], p = await open(ctx, `${s.page}?tour=${i + 1}${s.at ? '#' + s.at : ''}`, log);
        await p.waitForTimeout(400);
        got[i] = { log, shows: await p.evaluate(s.read), ...(await p.evaluate(() => { const e = document.querySelector('.tour'), g = (q) => { const a = e.querySelector(q); return a ? a.getAttribute('href') : null; }; return e && { title: e.querySelector('.tx b').textContent, text: e.querySelector('.tx').textContent, next: g('.next'), links: [...e.querySelectorAll('a')].map((a) => a.getAttribute('href')), wide: document.documentElement.scrollWidth - innerWidth, high: e.offsetHeight, stage: [...document.querySelectorAll('.pane.stage')].filter((x) => x.getClientRects().length).map((x) => Math.round(x.getBoundingClientRect().height)) }; })) };
        await ctx.close();
      }));
    }
    if (!only.length || only.includes('places')) { /* where a record card leads: of each view the first, a middle and the last place, and three quotes. The record must stand on the page that opens */
      const ctx = await b.newContext({ offline: true }), p = await open(ctx, 'claims.html', []), all = await p.evaluate(() => Object.values(ATLAS.claims.records).flatMap((r) => [...r.seen.map(([u]) => [r.id, u]), [r.id, 'islands.html#' + r.id]])), by = {};
      await ctx.close();
      for (const t of all) (by[t[1].split('.')[0]] = by[t[1].split('.')[0]] || []).push(t);
      const some = Object.values(by).flatMap((l) => [0, 0.5, 1].map((f) => l[Math.round(f * (l.length - 1))])).filter((t, i, l) => l.indexOf(t) === i), got = (res.places = []);
      await pool(some.map(([id, u]) => async () => { const c = await b.newContext({ viewport: { width: 1500, height: 900 }, deviceScaleFactor: 1, reducedMotion: 'reduce', offline: true }), log = [], q = await open(c, u, log); await q.waitForTimeout(350); got.push([id, u, await q.evaluate((i) => document.body.innerText.includes(i), id), log]); await c.close(); }));
      got.sort((x, y) => (x[1] < y[1] ? -1 : 1));
    }
    fs.writeFileSync(out, JSON.stringify(res, null, 1));
    console.log('probed', Object.entries(res).map(([k, o]) => k + (o && o.took ? ` ${(o.took / 1000).toFixed(0)} s` : '')).join(', '));
  }
} finally {
  await b.close();
}
