// opens the page without a net and moves every control: node check_page.mjs [folder for pictures]
import path from 'node:path'; import { createRequire } from 'node:module';
const { chromium } = createRequire(import.meta.url)('playwright');
const b = await chromium.launch(), cx = await b.newContext({ viewport: { width: 1000, height: 900 }, offline: true, deviceScaleFactor: 2 }), p = await cx.newPage(), errs = [];
p.on('pageerror', e => errs.push(String(e))); p.on('console', m => { if (m.type() === 'error') errs.push(m.text()) });
let n = 0, bad = 0; const ok = (t, c) => { n++; if (!c) { bad++; console.log('NOT OK', t) } }, out = process.argv[2], shot = async f => { if (out) await p.screenshot({ path: `${out}/${f}.png`, fullPage: true }) }, say = () => p.textContent('#say'), mass = () => p.textContent('#mass'), count = s => p.locator(s).count();
await p.goto('file://' + path.resolve('atlas.html')); ok('begins with two', (await say()).startsWith('These do not stay the same') && await count('#g line') === 2 && (await mass()).startsWith('A mass is possible'));
const want = { '1': [0, true], '2': [1, true], '3': [0, false], '3, not closed': [2, true], '4': [3, true], '5': [4, false] }; for (const [q, [gone, m]] of Object.entries(want)) { await p.click(`[data-q="${q}"]`); const k = await count('#s button'); let fine = true; for (let i = 0; i < k; i++) { await p.locator('#s button').nth(i).click(); fine = fine && await count('#g .out') === gone && (/no steps? here/.test(await say()) === gone > 0); await p.locator('#s button').nth(i).click() } ok(`${q}: each step`, fine); ok(`${q}: mass`, (await mass()).startsWith('A mass is possible') === m) }
await p.click('[data-q="4"]'); await p.locator('#s button').nth(1).click(); await shot('three-four'); await p.click('[data-q="3"]'); await p.locator('#s button').nth(1).click(); ok('three change places', (await say()).includes('Two of them have changed places')); await shot('three-light');
ok('table', await count('#t tr') === 16 && await count('#t .hit') === 3 && (await p.textContent('#t')).includes('335,376336336'));
await p.emulateMedia({ colorScheme: 'dark' }); await p.setViewportSize({ width: 390, height: 800 }); await p.waitForTimeout(150);
ok('no sideways scroll', await p.evaluate(() => document.documentElement.scrollWidth <= innerWidth)); await shot('three-phone');
ok('no errors ' + errs, errs.length === 0); await b.close(); console.log(`${n} checks, ${bad} not ok`); process.exit(bad ? 1 : 0);
