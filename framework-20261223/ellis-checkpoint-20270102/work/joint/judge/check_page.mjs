// opens the page without a net and moves every control: node check_page.mjs [folder for pictures]
import path from 'node:path'; import { createRequire } from 'node:module';
const { chromium } = createRequire(import.meta.url)('playwright');
const b = await chromium.launch(), cx = await b.newContext({ viewport: { width: 1000, height: 900 }, offline: true, deviceScaleFactor: 2 }), p = await cx.newPage(), errs = [];
p.on('pageerror', e => errs.push(String(e))); p.on('console', m => { if (m.type() === 'error') errs.push(m.text()) });
let n = 0, bad = 0; const ok = (t, c) => { n++; if (!c) { bad++; console.log('NOT OK', t) } }, out = process.argv[2], shot = async f => { if (out) await p.screenshot({ path: `${out}/${f}.png`, fullPage: true }) }, say = () => p.textContent('#say'), count = s => p.locator(s).count();
await p.goto('file://' + path.resolve('atlas.html')); ok('begins at two cells', (await say()).startsWith('Two cells') && (await say()).includes('4 ways')); await shot('judge-light');
for (const k of [1, 2, 3, 4]) { await p.click(`#k button[data-k="${k}"]`); ok(`${k} cells: picture, words and count in step`, await count('#p .cell') === k && await count('#p .in') === k && await count('#p .out') === Math.max(0, 3 - k) && await count('#g .dot') === 2 * k + 1 && await count('#g .way') === 2 * k && (await say()).endsWith(`${2 * k} ways.`) && (await p.textContent('#t tr.on')).startsWith(`${k}${4 ** k - 1}${k}${2 * k + 1}${2 * k}`)) }
ok('table', await count('#t tr') === 5);
await p.click('#k button[data-k="2"]'); await p.emulateMedia({ colorScheme: 'dark' }); await p.setViewportSize({ width: 390, height: 800 }); await p.waitForTimeout(150);
ok('no sideways scroll', await p.evaluate(() => document.documentElement.scrollWidth <= innerWidth)); await shot('judge-phone');
ok('no errors ' + errs, errs.length === 0); await b.close(); console.log(`${n} checks, ${bad} not ok`); process.exit(bad ? 1 : 0);
