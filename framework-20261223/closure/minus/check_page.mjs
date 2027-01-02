// opens the page without a net and moves every control: node check_page.mjs [folder for pictures]
import path from 'node:path'; import { createRequire } from 'node:module';
const { chromium } = createRequire(import.meta.url)('playwright');
const b = await chromium.launch(), cx = await b.newContext({ viewport: { width: 1000, height: 900 }, offline: true, deviceScaleFactor: 2 }), p = await cx.newPage(), errs = [];
p.on('pageerror', e => errs.push(String(e))); p.on('console', m => { if (m.type() === 'error') errs.push(m.text()) });
let n = 0, bad = 0; const ok = (t, c) => { n++; if (!c) { bad++; console.log('NOT OK', t) } }, out = process.argv[2], shot = async f => { if (out) await p.screenshot({ path: `${out}/${f}.png`, fullPage: true }) }, say = () => p.textContent('#say'), count = s => p.locator(s).count();
// click things by chance inside the page; does the picture keep step with the words, and is the number of rounds that must be minus always odd (or even)?
const many = N => p.evaluate(N => { let wrong = 0, best = 0; const par = new Set(); for (let i = 0; i < N; i++) { const g = document.querySelectorAll('#g .t')[Math.floor(Math.random() * 10)]; g.dispatchEvent(new MouseEvent('click', { bubbles: true })); const s = document.getElementById('say').textContent, m = +s[0], k = [...document.querySelectorAll('#g .w')].filter(x => x.textContent.endsWith('−')).length; if (document.querySelectorAll('#g .ok').length !== m || +s.match(/right\. (\d)/)[1] !== k) wrong++; best = Math.max(best, m); par.add(k % 2) } return { wrong, best, par: [...par].join() } }, N);
await p.goto('file://' + path.resolve('atlas.html')); ok('begins with four', (await say()).startsWith('4 of 5')); ok('ten things, five rounds', await count('#g .t') === 10 && await count('#g line') === 5); await shot('minus-light');
let c = await many(400); ok('opposite, answers: never five ' + JSON.stringify(c), !c.wrong && c.best === 4 && c.par === '1');
await p.click('#all'); ok('all ways: none', (await say()).includes('best has 4') && (await say()).includes('Not one'));
await p.selectOption('#how', 'name'); const before = (await say())[0]; c = await many(400); ok('opposite, names: nothing changes ' + JSON.stringify(c), !c.wrong && c.par === '1' && (await say())[0] === before);
await p.selectOption('#how', 'ans'); await p.selectOption('#law', '0'); ok('alike: five', (await say()).startsWith('5 of 5')); await p.click('#all'); ok('alike: 64 ways', (await say()).includes('64 ways have all five')); c = await many(300); ok('alike ' + JSON.stringify(c), !c.wrong && c.par === '0');
await p.locator('#g .t').first().focus(); const t0 = await say(), l0 = await p.locator('#g .t').first().getAttribute('aria-label'); await p.keyboard.press('Enter'); ok('by key', await p.locator('#g .t').first().getAttribute('aria-label') !== l0);
ok('table', await count('#t tr') === 9 && (await p.textContent('#t')).includes('Links between 5 pointsnoyes'));
await p.selectOption('#law', '1'); await p.emulateMedia({ colorScheme: 'dark' }); await p.setViewportSize({ width: 390, height: 800 }); await p.waitForTimeout(150);
ok('no sideways scroll', await p.evaluate(() => document.documentElement.scrollWidth <= innerWidth)); await shot('minus-phone');
ok('no errors ' + errs, errs.length === 0); await b.close(); console.log(`${n} checks, ${bad} not ok`); process.exit(bad ? 1 : 0);
