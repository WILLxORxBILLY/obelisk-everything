/* Renders the atlas with the pre-installed Chromium: stills for the home page, print plates (SVG and PDF), and the page probes that
   tools/check.py reads. Agent-written. usage: node tools/render.mjs stills|plates|probe [outfile] */
import { createRequire } from 'node:module';
import { fileURLToPath, pathToFileURL } from 'node:url';
import path from 'node:path';
import fs from 'node:fs';
const require = createRequire(import.meta.url);
const { chromium } = require('playwright');
const ATLAS = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..');
const url = (p) => pathToFileURL(path.join(ATLAS, p.split(/[?#]/)[0])).href + (p.match(/[?#].*$/) || [''])[0];
const [, , mode, out] = process.argv;
const VIEWS = JSON.parse(fs.readFileSync(path.join(ATLAS, 'tools', 'views.json'), 'utf8'));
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

/* run jobs side by side, a few at a time */
const pool = async (jobs, n = 3) => { const q = jobs.slice(), run = async () => { while (q.length) await q.shift()(); }; await Promise.all(Array.from({ length: Math.min(n, q.length) }, run)); };
const b = await chromium.launch({ args: ['--ignore-gpu-blocklist'] });
try {
  if (mode === 'stills') {
    const jobs = [];
    for (const v of VIEWS) for (const s of v.stills || []) for (const theme of ['light', 'dark']) jobs.push(async () => {
      const ctx = await b.newContext({ viewport: { width: s.w, height: s.h }, deviceScaleFactor: s.dpr || 2, reducedMotion: 'reduce', offline: true }), log = [];
      const p = await open(ctx, v.page + (v.page.includes('?') ? '&' : '?') + 'still=1&theme=' + theme + (s.query ? '&' + s.query : ''), log);
      if (s.js) await p.evaluate(s.js);
      await p.waitForTimeout(s.wait || 500);
      await settle(p);
      const png = await p.screenshot({ clip: s.clip });
      const q = await ctx.newPage();
      const webp = await q.evaluate(async ([d, w]) => { const i = new Image(); i.src = 'data:image/png;base64,' + d; await i.decode(); const k = w / i.width, c = document.createElement('canvas'); c.width = w; c.height = Math.round(i.height * k); const x = c.getContext('2d'); x.imageSmoothingQuality = 'high'; x.drawImage(i, 0, 0, c.width, c.height); return c.toDataURL('image/webp', 0.9).split(',')[1]; }, [png.toString('base64'), s.out || 1680]);
      const f = path.join(ATLAS, 'stills', `${s.name || v.id}-${theme}.webp`);
      fs.writeFileSync(f, Buffer.from(webp, 'base64'));
      console.log(path.relative(ATLAS, f), fs.statSync(f).size, log.length ? log.join(' | ') : 'clean');
      await ctx.close();
    });
    await pool(jobs);
  } else if (mode === 'plates') {
    const jobs = [];
    for (const v of VIEWS) for (const s of v.plates || []) jobs.push(async () => {
      const ctx = await b.newContext({ viewport: { width: 1400, height: 900 }, offline: true }), log = [];
      const p = await open(ctx, s.page, log);
      const r = await p.evaluate(() => window.atlasPlate());
      fs.writeFileSync(path.join(ATLAS, 'plates', s.name + '.svg'), r.svg);
      await p.pdf({ path: path.join(ATLAS, 'plates', s.name + '.pdf'), width: r.mm[0] + 'mm', height: r.mm[1] + 'mm', printBackground: true, pageRanges: '1', margin: { top: 0, right: 0, bottom: 0, left: 0 } });
      console.log('plates/' + s.name, r.mm.join(' x ') + ' mm', 'svg', r.svg.length, 'pdf', fs.statSync(path.join(ATLAS, 'plates', s.name + '.pdf')).size, log.length ? log.join(' | ') : 'clean');
      await ctx.close();
    });
    await pool(jobs);
  } else if (mode === 'probe') {
    const res = Object.fromEntries(VIEWS.map((v) => [v.id, null]));
    await pool(VIEWS.map((v) => async () => {
      const ctx = await b.newContext({ viewport: { width: 1500, height: 950 }, deviceScaleFactor: 1, reducedMotion: 'reduce', offline: true }), log = [], t0 = Date.now();
      const p = await open(ctx, v.page, log), o = (res[v.id] = { page: v.page });
      await p.waitForTimeout(300);
      await settle(p);
      o.ms = Date.now() - t0;
      o.counts = await p.evaluate(() => (window.atlasCounts ? window.atlasCounts() : null));
      if (v.probe) o.probe = await p.evaluate(v.probe);
      if (v.hover) { /* point at marks where the page says they are, and read back what the page thinks is under the pointer */
        o.hover = [];
        for (const t of await p.evaluate(v.hover)) { await p.mouse.move(t.x, t.y); await p.waitForTimeout(60); o.hover.push({ want: t.want, got: await p.evaluate(() => { const e = document.querySelector('#tip'); return e && e.classList.contains('on') ? e.querySelector('.h').textContent : null; }) }); }
      }
      if (v.keys) { o.keys = []; for (const k of v.keys) { if (k.press) await p.keyboard.press(k.press); if (k.type) await p.keyboard.type(k.type); if (k.focus) await p.focus(k.focus); await p.waitForTimeout(k.wait || 60); if (k.read) o.keys.push({ name: k.name, got: await p.evaluate(k.read) }); } }
      o.log = log;
      o.overflow = await p.evaluate(() => document.documentElement.scrollWidth - innerWidth);
      o.unnamed = await p.evaluate(() => [...document.querySelectorAll('button,a[href],input,select,canvas,img')].filter((e) => !(e.getAttribute('aria-label') || e.getAttribute('title') || (e.textContent || '').trim() || e.getAttribute('alt') != null || (e.labels && e.labels.length))).length);
      await ctx.close();
    }));
    fs.writeFileSync(out, JSON.stringify(res, null, 1));
    console.log('probed', Object.keys(res).join(', '));
  }
} finally {
  await b.close();
}
