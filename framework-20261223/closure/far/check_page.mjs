// opens the page without a net and moves every control: node check_page.mjs [folder for pictures]
import path from 'node:path'; import { createRequire } from 'node:module';
const { chromium } = createRequire(import.meta.url)('playwright');
const b = await chromium.launch(), cx = await b.newContext({ viewport: { width: 1000, height: 900 }, offline: true, deviceScaleFactor: 1 }), p = await cx.newPage(), errs = [];
p.on('pageerror', e => errs.push(String(e))); p.on('console', m => { if (m.type() === 'error') errs.push(m.text()) });
let n = 0, bad = 0; const ok = (t, c) => { n++; if (!c) { bad++; console.log('NOT OK', t) } }, out = process.argv[2], shot = async f => { if (out) await p.screenshot({ path: `${out}/${f}.png`, fullPage: true }) }, t = i => p.textContent('#' + i), set = (id, v) => p.$eval('#' + id, (e, v) => { e.value = v; e.dispatchEvent(new Event('input')) }, v), tap = q => p.locator(`#g .tap[data-p="${q}"]`).click();
await p.goto('file://' + path.resolve('atlas.html')); ok('begins with two facts', (await t('say')).startsWith('Between 0 and 6 lie two facts: 2, 3.') && (await t('told')).includes('8 of 8'));
const W = ['no', 'one', 'two', 'three']; let all = true; for (let a = 0; a < 8; a++) for (let c = 0; c < 8; c++) { if (a === c) continue; await tap(a); await tap(c); const k = [0, 1, 2].filter(i => (a >> i & 1) !== (c >> i & 1)).length; all = all && (await t('say')).includes(k === 1 ? 'lies one fact' : `lie ${W[k]} facts`) } ok('all 56 ways', all); await shot('far-light');
await p.click('[data-f="0"]'); ok('four told apart', (await t('told')).includes('4 of 8')); await tap(2); await tap(3); ok('as one', (await t('say')).includes('lies no fact')); await p.click('[data-f="1"]'); await p.click('[data-f="2"]'); ok('nothing written', (await t('told')).startsWith('Nothing is written')); await p.click('[data-f="0"]'); await p.click('[data-f="1"]'); await p.click('[data-f="2"]');
await p.locator('#g .tap[data-p="3"]').focus(); await p.keyboard.press('Enter'); ok('by key, the same place', (await t('say')).startsWith('One and the same'));
for (const [m, w] of [[2, '1.41 times'], [3, '1.15 times'], [6, '1.04 times'], [12, '1.0086 times'], [24, '1.0021 times']]) { await set('m', m); ok(`${m} directions`, (await t('sayw')).includes(w)) } await set('a', 45); ok('angle', (await t('ao')) === '45'); await set('m', 5); await shot('far-five');
ok('table', await p.locator('#t tr').count() === 4 && (await t('t')).includes('30, all of them cubes'));
await p.emulateMedia({ colorScheme: 'dark' }); await p.setViewportSize({ width: 390, height: 800 }); await p.waitForTimeout(150);
ok('no sideways scroll', await p.evaluate(() => document.documentElement.scrollWidth <= innerWidth)); await shot('far-phone');
ok('no errors ' + errs, errs.length === 0); await b.close(); console.log(`${n} checks, ${bad} not ok`); process.exit(bad ? 1 : 0);
