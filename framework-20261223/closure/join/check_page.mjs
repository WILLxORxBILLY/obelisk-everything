// opens the page without a net and moves every control: node check_page.mjs [folder for pictures]
import path from 'node:path'; import { createRequire } from 'node:module';
const { chromium } = createRequire(import.meta.url)('playwright');
const b = await chromium.launch(), cx = await b.newContext({ viewport: { width: 1000, height: 900 }, offline: true, deviceScaleFactor: 1 }), p = await cx.newPage(), errs = [];
p.on('pageerror', e => errs.push(String(e))); p.on('console', m => { if (m.type() === 'error') errs.push(m.text()) });
let n = 0, bad = 0; const ok = (t, c) => { n++; if (!c) { bad++; console.log('NOT OK', t) } }, out = process.argv[2], shot = async f => { if (out) await p.screenshot({ path: `${out}/${f}.png`, fullPage: true }) }, t = i => p.textContent('#' + i), set = (id, v) => p.$eval('#' + id, (e, v) => { e.value = v; e.dispatchEvent(new Event('input')) }, v), count = s => p.locator(s).count();
await p.goto('file://' + path.resolve('atlas.html')); ok('begins with a ring', (await t('say')).startsWith('No writer changes') && await count('#g .on') === 3); await shot('join-light');
for (let k = 0; k < 6; k++) { await p.click(`[data-k="${k}"]`); ok(`figure ${k}`, await count('#g .on') === 3 && (await t('say')).includes(k > 3 ? `writer ${k - 3}` : k === 3 ? 'only three are free' : 'No writer changes')) }
let sum = 0; for (const [m, s] of [[1, 3], [2, 6], [3, 12], [4, 24], [5, 35], [6, 48], [7, 69], [8, 86]]) { sum += s; await set('m', m); ok(`${m} away`, await count('#n .rec') === sum + 1 && (await t('sayn')).startsWith(`${sum + 1} records`)) }
await set('m', 5); const a = await p.innerHTML('#n'); await p.click('[data-h="-1"]'); ok('mirror', (await t('sayn')).includes('mirror image') && await p.innerHTML('#n') !== a); await p.click('[data-h="1"]'); ok('and back', await p.innerHTML('#n') === a); await set('a', 90); ok('turn', await p.innerHTML('#n') !== a);
{ const q = await p.innerHTML('#n'), x = await p.locator('#n svg').boundingBox(); await p.locator('#n svg').scrollIntoViewIfNeeded(); const y = await p.locator('#n svg').boundingBox(); await p.mouse.move(y.x + 200, y.y + 200); await p.mouse.down(); await p.mouse.move(y.x + 260, y.y + 230); await p.mouse.move(y.x + 300, y.y + 240); await p.mouse.up(); ok('drag', await p.innerHTML('#n') !== q) }
ok('table', await count('#t tr') === 5 && (await p.textContent('#t .hit')) === '4163');
await p.emulateMedia({ colorScheme: 'dark' }); await p.setViewportSize({ width: 390, height: 800 }); await p.waitForTimeout(150);
ok('no sideways scroll', await p.evaluate(() => document.documentElement.scrollWidth <= innerWidth)); await shot('join-phone');
ok('no errors ' + errs, errs.length === 0); await b.close(); console.log(`${n} checks, ${bad} not ok`); process.exit(bad ? 1 : 0);
