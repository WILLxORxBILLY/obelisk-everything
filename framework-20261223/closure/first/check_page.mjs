// opens the page without a net and moves every control: node check_page.mjs [folder for pictures]
import path from 'node:path'; import { createRequire } from 'node:module';
const { chromium } = createRequire(import.meta.url)('playwright');
const b = await chromium.launch(), cx = await b.newContext({ viewport: { width: 1000, height: 900 }, offline: true, deviceScaleFactor: 2 }), p = await cx.newPage(), errs = [];
p.on('pageerror', e => errs.push(String(e))); p.on('console', m => { if (m.type() === 'error') errs.push(m.text()) });
let n = 0, bad = 0; const ok = (t, c) => { n++; if (!c) { bad++; console.log('NOT OK', t) } }, out = process.argv[2], shot = async f => { if (out) await p.screenshot({ path: `${out}/${f}.png`, fullPage: true }) }, say = () => p.textContent('#say'), count = s => p.locator(s).count(), opts = s => p.evaluate(s => [...document.querySelector(s).options].map(o => o.value), s);
await p.goto('file://' + path.resolve('atlas.html'));
ok('three things, three points', (await say()).includes('3 things can be told') && await count('#right .p') === 3); ok('three to read', (await opts('#m')).length === 3);
let links = 0, all = 0; const m1 = await opts('#m'), r1 = await opts('#r'); for (const m of m1) for (const r of r1) { await p.click('#back'); await p.selectOption('#m', m); await p.selectOption('#r', r); await p.click('#go'); all++; if ((await say()).includes('10 things can be told') && await count('#right .p') === 5) links++ } ok(`one reading, every way: ${links} of ${all}`, all === 12 && links === 12); await shot('first-one');
let br = 0, tried = 0; const ms = await opts('#m'), rs = await opts('#r'); ok('ten to read, sixteen ways', ms.length === 10 && rs.length === 16); for (let i = 0; i < 20; i++) { await p.click('#back'); await p.click('#go'); await p.selectOption('#m', { index: i % 10 }); await p.selectOption('#r', { index: i * 7 % 16 }); await p.click('#go'); tried++; const t = await say(); if (t.includes('36 things can be told') && t.includes('no links any more')) br++ } ok(`second reading: ${br} of ${tried}`, br === 20); ok('no third', await p.isDisabled('#go'));
await p.click('#back'); await p.click('#go'); await p.click('#go'); await shot('first-two'); await p.click('#back'); ok('begin again', (await say()).startsWith('Nobody'));
ok('chart', await count('#c .d') === 18 && (await p.textContent('#c')).includes('36, two things read')); ok('table', await count('#t tr') === 6 && (await p.textContent('#t')).includes('44236'));
await p.click('#go'); await p.emulateMedia({ colorScheme: 'dark' }); await p.setViewportSize({ width: 390, height: 800 }); await p.waitForTimeout(150);
ok('no sideways scroll', await p.evaluate(() => document.documentElement.scrollWidth <= innerWidth)); await shot('first-phone');
ok('no errors ' + errs, errs.length === 0); await b.close(); console.log(`${n} checks, ${bad} not ok`); process.exit(bad ? 1 : 0);
