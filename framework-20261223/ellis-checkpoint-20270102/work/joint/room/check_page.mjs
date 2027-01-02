// opens the page without a net and moves every control: node check_page.mjs [folder for pictures]
import path from 'node:path'; import { createRequire } from 'node:module';
const { chromium } = createRequire(import.meta.url)('playwright');
const b = await chromium.launch(), cx = await b.newContext({ viewport: { width: 1000, height: 900 }, offline: true, deviceScaleFactor: 2 }), p = await cx.newPage(), errs = [];
p.on('pageerror', e => errs.push(String(e))); p.on('console', m => { if (m.type() === 'error') errs.push(m.text()) });
let n = 0, bad = 0; const ok = (t, c) => { n++; if (!c) { bad++; console.log('NOT OK', t) } }, out = process.argv[2], shot = async f => { if (out) await p.screenshot({ path: `${out}/${f}.png`, fullPage: true }) }, say = () => p.textContent('#say'), set = (id, v) => p.evaluate(([i, x]) => { const e = document.getElementById(i); e.value = x; e.dispatchEvent(new Event('input')) }, [id, v]), seen = id => p.evaluate(i => document.getElementById(i).style.display !== 'none', id);
await p.goto('file://' + path.resolve('atlas.html')); ok('20 cells keep', (await say()).startsWith('Nothing is lost. What is written leaves through the surface. Up to a size of about 30 cells')); await shot('room-light');
await set('R', 60); ok('60 cells lose', (await say()).startsWith('The first fact is lost in round') && (await say()).includes('too large')); await set('w', 4); ok('write less', (await say()).startsWith('Nothing is lost.') && (await say()).includes('about 75 cells')); await set('w', 10);
await p.click('[data-k="full"]'); ok('filled world loses', (await say()).startsWith('The first fact is lost in round 11') && (await say()).includes('none come in') && await seen('gl') && !await seen('Rl')); await set('g', 5); ok('too little room', (await say()).includes('only 0.05 come in')); await set('g', 10); ok('enough room', (await say()).startsWith('Nothing is lost. At each place')); await shot('room-full');
await p.click('[data-k="void"]'); ok('back', await seen('Rl') && !await seen('gl')); ok('picture', await p.locator('#f .fill').count() === 1);
ok('table', await p.locator('#t tr').count() === 4 && /0\.1\d+ \(10\)\d+ \(20\)\d+ \(30\)/.test(await p.textContent('#t')));
await p.emulateMedia({ colorScheme: 'dark' }); await p.setViewportSize({ width: 390, height: 800 }); await p.waitForTimeout(150);
ok('no sideways scroll', await p.evaluate(() => document.documentElement.scrollWidth <= innerWidth)); await shot('room-phone');
ok('no errors ' + errs, errs.length === 0); await b.close(); console.log(`${n} checks, ${bad} not ok`); process.exit(bad ? 1 : 0);
