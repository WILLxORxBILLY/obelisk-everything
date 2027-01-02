// opens the page without a net and moves every control: node check_page.mjs [folder for pictures]
import path from 'node:path'; import { createRequire } from 'node:module';
const { chromium } = createRequire(import.meta.url)('playwright');
const b = await chromium.launch(), cx = await b.newContext({ viewport: { width: 1000, height: 900 }, offline: true, deviceScaleFactor: 2 }), p = await cx.newPage(), errs = [];
p.on('pageerror', e => errs.push(String(e))); p.on('console', m => { if (m.type() === 'error') errs.push(m.text()) });
let n = 0, bad = 0; const ok = (t, c) => { n++; if (!c) { bad++; console.log('NOT OK', t) } }, out = process.argv[2], shot = async f => { if (out) await p.screenshot({ path: `${out}/${f}.png`, fullPage: true }) }, say = () => p.textContent('#say'), count = s => p.locator(s).count(), right = s => s.includes('15 made things are beside it, and 20 are other') && s.includes('each just once') && s.includes('the i of this place') && s.endsWith('4 ways.');
await p.goto('file://' + path.resolve('atlas.html')); ok('begins with j kept', (await say()).startsWith('Kept: j. ') && right(await say()) && await count('#g .cell') === 3 && await count('#p .dot') === 5 && await count('#p .way') === 4); await shot('keep-light');
for (let i = 0; i < 6; i++) { await p.locator('#g .t').nth(i).click(); ok('keep start thing ' + i, right(await say()) && (await p.locator('#g .t').nth(i).locator('circle').getAttribute('stroke-width')) === '3' && await count('#p .dot') === 5) }
const r = await p.evaluate(() => { const seen = new Set(); let wrong = 0; for (let i = 0; i < 400; i++) { document.getElementById('any').click(); const s = document.getElementById('say').textContent; seen.add(s.split('.')[0]); if (!(s.includes('15 made things are beside it, and 20 are other') && s.includes('each just once') && s.includes('the i of this place') && s.endsWith('4 ways.'))) wrong++ } return { kinds: seen.size, wrong } }); ok('any of the 36 ' + JSON.stringify(r), r.wrong === 0 && r.kinds === 36);
await p.click('#none'); ok('nothing kept', (await say()).includes('no i') && await count('#p .dot') === 0); await p.locator('#g .t').nth(5).focus(); await p.keyboard.press('Enter'); ok('by key', right(await say()));
ok('table', await count('#t tr') === 9 && (await p.textContent('#t')).includes('Places, 3 x 325215 of 15yes'));
await p.emulateMedia({ colorScheme: 'dark' }); await p.setViewportSize({ width: 390, height: 800 }); await p.waitForTimeout(150);
ok('no sideways scroll', await p.evaluate(() => document.documentElement.scrollWidth <= innerWidth)); await shot('keep-phone');
ok('no errors ' + errs, errs.length === 0); await b.close(); console.log(`${n} checks, ${bad} not ok`); process.exit(bad ? 1 : 0);
