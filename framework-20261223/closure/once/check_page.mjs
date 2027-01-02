// opens the page without a net and moves every control: node check_page.mjs [folder for pictures]
import path from 'node:path'; import { createRequire } from 'node:module';
const { chromium } = createRequire(import.meta.url)('playwright');
const b = await chromium.launch(), cx = await b.newContext({ viewport: { width: 1000, height: 900 }, offline: true, deviceScaleFactor: 1 }), p = await cx.newPage(), errs = [];
p.on('pageerror', e => errs.push(String(e))); p.on('console', m => { if (m.type() === 'error') errs.push(m.text()) });
let n = 0, bad = 0; const ok = (t, c) => { n++; if (!c) { bad++; console.log('NOT OK', t) } }, out = process.argv[2], shot = async f => { if (out) await p.screenshot({ path: `${out}/${f}.png`, fullPage: true }) }, say = () => p.textContent('#say'), sayr = () => p.textContent('#sayr'), set = (id, v) => p.$eval('#' + id, (e, v) => { e.value = v; e.dispatchEvent(new Event('input')) }, v);
const bars = () => p.$$eval('.bar', e => e.map(r => +r.getAttribute('width') / 300));
await p.goto('file://' + path.resolve('atlas.html')); ok('begins with each once', (await say()).includes('This is the one act') && (await sayr()).startsWith('x has become y')); await shot('once-light');
await p.click('[data-v="0"]'); ok('surely stay', (await say()).startsWith('Surely staying')); await p.click('[data-v="90"]'); ok('surely go', (await say()).includes('only turned its sign') && (await p.textContent('#co')) === 'endlessly many'); await set('c', 20); ok('between', (await say()).includes('59 %') && (await say()).includes('41 %')); await p.click('[data-v="45"]');
for (const [k, single] of [['1', true], ['2', false], ['3c', true], ['3', false], ['4', false]]) { await p.click(`[data-k="${k}"]`); let sum = true, one = []; for (const c of [0.5, 1, 1.5, 2]) { await set('d', c); const w = await bars(); sum = sum && Math.abs(w.reduce((a, v) => a + v, 0) - 1) < 1e-2; one.push(w.filter(v => v > 1e-9).length === 1) } ok(`${k}: shares make one`, sum); ok(`${k}: single`, k === '1' ? one.every(Boolean) : one.join() === [false, single, false, false].join()) }
await set('d', 0); ok('nobody goes', (await sayr()).startsWith('Nobody goes')); await p.click('[data-k="4"]'); await set('d', 1); await shot('once-four');
ok('table', await p.locator('#t tr').count() === 16 && (await p.textContent('#t')).includes('335,37633633600'));
await p.emulateMedia({ colorScheme: 'dark' }); await p.setViewportSize({ width: 390, height: 800 }); await p.waitForTimeout(150);
ok('no sideways scroll', await p.evaluate(() => document.documentElement.scrollWidth <= innerWidth)); await shot('once-phone');
ok('no errors ' + errs, errs.length === 0); await b.close(); console.log(`${n} checks, ${bad} not ok`); process.exit(bad ? 1 : 0);
