// opens the page without a net and moves every control: node check_page.mjs [folder for pictures]
import path from 'node:path'; import { createRequire } from 'node:module';
const { chromium } = createRequire(import.meta.url)('playwright');
const b = await chromium.launch(), cx = await b.newContext({ viewport: { width: 1000, height: 900 }, offline: true, deviceScaleFactor: 2 }), p = await cx.newPage(), errs = [];
p.on('pageerror', e => errs.push(String(e))); p.on('console', m => { if (m.type() === 'error') errs.push(m.text()) });
let n = 0, bad = 0; const ok = (t, c) => { n++; if (!c) { bad++; console.log('NOT OK', t) } }, out = process.argv[2], shot = async f => { if (out) await p.screenshot({ path: `${out}/${f}.png`, fullPage: true }) }, say = () => p.textContent('#say'), is = () => p.locator('#g .i').allTextContents(), count = s => p.locator(s).count();
await p.goto('file://' + path.resolve('atlas.html')); ok('begins with one i', (await say()).includes('one i for all three') && (await is()).join() === 'i,i,i' && await count('#g .odd') === 0);
await p.click('#act1'); await p.click('#act2'); ok('even links turn nothing', (await is()).join() === 'i,i,i'); await shot('onei-light');
await p.selectOption('#a', '3'); await p.selectOption('#b', '1'); ok('odd: does not hold for good', (await say()).includes('do not agree for good') && await count('#g .odd') === 2); await p.click('#act1'); ok('both ends turn, the third does not', (await is()).join() === '−i,−i,i' && (await say()).includes('out of step')); await shot('onei-odd'); await p.click('#act1'); ok('and back', (await is()).join() === 'i,i,i');
// all 625 settings: the words against the rule by odd and even
const r = await p.evaluate(() => { let wrong = 0, kept = 0; for (let x = 0; x < 625; x++) { const m = [x % 5, (x / 5 | 0) % 5, (x / 25 | 0) % 5, x / 125 | 0].map(v => v + 1); [...'abcd'].forEach((k, i) => { document.getElementById(k).value = m[i] }); document.getElementById('a').dispatchEvent(new Event('change')); const one = document.getElementById('say').textContent.includes('one i for all three'); kept += one; if (one !== m.every(v => v % 2 === 0)) wrong++ } return { wrong, kept } }); ok('all 625 settings ' + JSON.stringify(r), r.wrong === 0 && r.kept === 16);
ok('table', await count('#t tr') === 5 && (await p.textContent('#t')).includes('10yesyesyesyes'));
for (const k of 'abcd') await p.selectOption('#' + k, '2'); await p.emulateMedia({ colorScheme: 'dark' }); await p.setViewportSize({ width: 390, height: 800 }); await p.waitForTimeout(150);
ok('no sideways scroll', await p.evaluate(() => document.documentElement.scrollWidth <= innerWidth)); await shot('onei-phone');
ok('no errors ' + errs, errs.length === 0); await b.close(); console.log(`${n} checks, ${bad} not ok`); process.exit(bad ? 1 : 0);
