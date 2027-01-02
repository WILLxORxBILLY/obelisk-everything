// opens the page without a net and moves every control: node check_page.mjs [folder for pictures]
import path from 'node:path'; import { createRequire } from 'node:module';
const { chromium } = createRequire(import.meta.url)('playwright');
const b = await chromium.launch(), cx = await b.newContext({ viewport: { width: 1000, height: 900 }, offline: true, deviceScaleFactor: 2 }), p = await cx.newPage(), errs = [];
p.on('pageerror', e => errs.push(String(e))); p.on('console', m => { if (m.type() === 'error') errs.push(m.text()) });
let n = 0, bad = 0; const ok = (t, c) => { n++; if (!c) { bad++; console.log('NOT OK', t) } }, out = process.argv[2], shot = async f => { if (out) await p.screenshot({ path: `${out}/${f}.png`, fullPage: true }) }, say = () => p.textContent('#say'), count = s => p.locator(s).count(), ever = async () => +(await say()).match(/(\d+) of the 23/)[1];
const run = async (m, f, times = 3) => { await p.click(`#m [data-m="${m}"]`); await p.click(`#f [data-f="${f}"]`); let s = 0; for (let i = 0; i < times; i++) { await p.click('#new'); await p.click('#long'); await p.click('#long'); s += await ever() } return s / times };
await p.goto('file://' + path.resolve('atlas.html')); ok('24 cells', await count('#g circle') === 24 && await count('#g .me') === 1 && (await say()).startsWith('After 1 round:')); await p.click('#on'); ok('ten rounds', (await say()).startsWith('After 11 rounds:'));
const a = await run('blind', '0.8'); ok(`anyone, read: ${a.toFixed(1)}`, a > 13); ok('circles agree with the words', await count('#g .ever') + await count('#g .now') === await ever());
const c = await run('net', '0.8'); ok(`ring, read: ${c.toFixed(1)}`, c < 9); ok('ring is drawn', await count('#g line') >= 24); await shot('stay-light');
const d = await run('tie', '0.8'); ok(`ties, read: ${d.toFixed(1)}`, d < 7); ok('ties are drawn', await count('#g .tie') > 4);
const e = await run('net', '0', 1); ok(`ring, only acts: ${e}`, e === 23 && (await say()).includes('do not stay near')); const f = await run('blind', '0', 1); ok(`anyone, only acts: ${f}`, f === 23);
ok('table', await count('#t tr') === 9 && (await p.textContent('#t')).includes('Who has a tie, no netyes1.02 of 35'));
await p.emulateMedia({ colorScheme: 'dark' }); await p.setViewportSize({ width: 390, height: 800 }); await p.waitForTimeout(150);
ok('no sideways scroll', await p.evaluate(() => document.documentElement.scrollWidth <= innerWidth)); await shot('stay-phone');
ok('no errors ' + errs, errs.length === 0); await b.close(); console.log(`${n} checks, ${bad} not ok`); process.exit(bad ? 1 : 0);
