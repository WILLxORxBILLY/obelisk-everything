// opens the page without a net and moves every control: node check_page.mjs [folder for pictures]
import path from 'node:path'; import { createRequire } from 'node:module';
const { chromium } = createRequire(import.meta.url)('playwright');
const b = await chromium.launch(), cx = await b.newContext({ viewport: { width: 1000, height: 900 }, offline: true, deviceScaleFactor: 2 }), p = await cx.newPage(), errs = [];
p.on('pageerror', e => errs.push(String(e))); p.on('console', m => { if (m.type() === 'error') errs.push(m.text()) });
let n = 0, bad = 0; const ok = (t, c) => { n++; if (!c) { bad++; console.log('NOT OK', t) } }, out = process.argv[2], shot = async f => { if (out) await p.screenshot({ path: `${out}/${f}.png`, fullPage: true }) }, say = () => p.textContent('#say');
await p.goto('file://' + path.resolve('atlas.html'));
ok('64 things 6 steps down', (await say()).startsWith('6 steps down: 64 things') && await p.locator('#p .b').count() === 64);
await p.locator('#k').fill('0'); ok('the thing itself', (await say()).startsWith('The thing itself') && await p.locator('#p .b').count() === 1);
await p.locator('#k').fill('4'); ok('16 things', await p.locator('#p .b').count() === 16); const s0 = await say(); await p.click('#n'); ok('another past', await say() !== s0);
ok('table', await p.locator('#t tr').count() === 8); ok('area', /\d+, \d+, \d+, [\d,]+/.test(await p.textContent('#area'))); ok('12 points', await p.locator('#q .pt').count() === 12);
await p.locator('#q .pt[data-d="1"][data-i="3"]').hover(); ok('hover', (await p.textContent('#say2')).startsWith('One direction, depth 14')); await p.locator('#q .pt[data-d="2"][data-i="0"]').focus(); ok('keys', (await p.textContent('#say2')).startsWith('Two directions, depth 8')); await shot('place-light');
await p.emulateMedia({ colorScheme: 'dark' }); await p.setViewportSize({ width: 390, height: 800 }); await p.waitForTimeout(150);
ok('no sideways scroll', await p.evaluate(() => document.documentElement.scrollWidth <= innerWidth)); await shot('place-phone');
ok('no errors ' + errs, errs.length === 0); await b.close(); console.log(`${n} checks, ${bad} not ok`); process.exit(bad ? 1 : 0);
