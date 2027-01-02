// opens the page without a net and moves every control: node check_page.mjs [folder for pictures]
import path from 'node:path'; import { createRequire } from 'node:module';
const { chromium } = createRequire(import.meta.url)('playwright');
const b = await chromium.launch(), cx = await b.newContext({ viewport: { width: 1000, height: 900 }, offline: true, deviceScaleFactor: 1 }), p = await cx.newPage(), errs = [];
p.on('pageerror', e => errs.push(String(e))); p.on('console', m => { if (m.type() === 'error') errs.push(m.text()) });
let n = 0, bad = 0; const ok = (t, c) => { n++; if (!c) { bad++; console.log('NOT OK', t) } }, out = process.argv[2], shot = async f => { if (out) await p.screenshot({ path: `${out}/${f}.png`, fullPage: true }) }, t = i => p.textContent('#' + i), set = v => p.$eval('#c', (e, v) => { e.value = v; e.dispatchEvent(new Event('input')) }, v), tap = (f, q) => p.locator(`#${f} .tap[data-p="${q}"]`).click();
await p.goto('file://' + path.resolve('atlas.html')); ok('begins with other', (await t('say')).includes('share 1 place, an odd number. So they are other'));
await p.click('[data-w="1"]'); await tap('g', 2); ok('odd is refused', (await t('say')).includes('Add one more')); await tap('g', 4); ok('silent', (await t('say')).includes('share no places, an even number. So they are silent')); await tap('g', 3); await tap('g', 4); await tap('g', 1); await tap('g', 2); ok('the same thing is silent', (await t('say')).includes('share 2 places'));
for (const [k, c] of [[1, 4], [2, 6], [3, 8]]) { await p.click(`[data-k="${k}"]`); ok(`${k}: places`, await p.locator('#g .tap').count() === c) }
await p.click('[data-w="0"]'); await tap('g', 5); await tap('g', 6); await shot('where-light'); ok('four places', (await t('say')).includes('share 1 place'));
await p.locator('#g .tap[data-p="6"]').focus(); await p.keyboard.press('Enter'); ok('by key', (await t('say')).includes('at 3 places'));
for (const [v, w] of [[0, 'Surely staying'], [45, 'Each once'], [90, 'Surely going, and still at 1'], [20, 'Some is at 1']]) { await set(v); const r = await p.$$eval('.who', e => e.map(x => (+x.getAttribute('r') / 26) ** 2)); ok(`going ${v}`, (await t('sayr')).startsWith(w) && Math.abs(r[0] + r[1] - 1) < 1e-6) }
await tap('o', '2'); ok('one opened', (await t('sayo')).startsWith('2 cells: 5 places')); await tap('o', '2b'); await tap('o', '1'); ok('three opened', (await t('sayo')).startsWith('4 cells: 9 places') && await p.locator('#o .tap').count() === 9); await shot('where-open'); await p.click('#again'); ok('again', (await t('sayo')).startsWith('1 cell: 3 places'));
ok('table', await p.locator('#t tr').count() === 6 && (await t('t')).includes('51,806,208'));
await p.emulateMedia({ colorScheme: 'dark' }); await p.setViewportSize({ width: 390, height: 800 }); await p.waitForTimeout(150);
ok('no sideways scroll', await p.evaluate(() => document.documentElement.scrollWidth <= innerWidth)); await shot('where-phone');
ok('no errors ' + errs, errs.length === 0); await b.close(); console.log(`${n} checks, ${bad} not ok`); process.exit(bad ? 1 : 0);
