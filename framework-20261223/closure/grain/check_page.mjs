// opens the page without a net and moves every control: node check_page.mjs [folder for pictures]
import path from 'node:path'; import { createRequire } from 'node:module';
const { chromium } = createRequire(import.meta.url)('playwright');
const b = await chromium.launch(), cx = await b.newContext({ viewport: { width: 1000, height: 900 }, offline: true, deviceScaleFactor: 2 }), p = await cx.newPage(), errs = [];
p.on('pageerror', e => errs.push(String(e))); p.on('console', m => { if (m.type() === 'error') errs.push(m.text()) });
let n = 0, bad = 0; const ok = (t, c) => { n++; if (!c) { bad++; console.log('NOT OK', t) } }, out = process.argv[2], shot = async f => { if (out) await p.screenshot({ path: `${out}/${f}.png`, fullPage: true }) }, say = () => p.textContent('#say');
await p.goto('file://' + path.resolve('atlas.html'));
ok('depth 12: from depth 2 on', (await say()).startsWith('Below things of depth 2') && await p.locator('#q .b').count() === 6);
await p.locator('#n').fill('6'); ok('a small past', (await say()).startsWith('Here the past is small'));
await p.locator('#n').fill('40'); ok('depth 40: from depth 4 on', (await say()).startsWith('Below things of depth 4')); await shot('grain-light');
const d0 = await p.locator('#w').getAttribute('d'); ok('513 steps', (await p.textContent('#say2')).startsWith('513 steps')); await p.click('#d'); ok('another way', await p.locator('#w').getAttribute('d') !== d0);
ok('table', await p.locator('#t tr').count() >= 6);
await p.emulateMedia({ colorScheme: 'dark' }); await p.setViewportSize({ width: 390, height: 800 }); await p.waitForTimeout(150);
ok('no sideways scroll', await p.evaluate(() => document.documentElement.scrollWidth <= innerWidth)); await shot('grain-phone');
ok('no errors ' + errs, errs.length === 0); await b.close(); console.log(`${n} checks, ${bad} not ok`); process.exit(bad ? 1 : 0);
