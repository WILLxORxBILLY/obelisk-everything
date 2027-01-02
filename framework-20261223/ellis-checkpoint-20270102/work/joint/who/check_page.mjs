// opens the page without a net and moves every control: node check_page.mjs [folder for pictures]
import path from 'node:path'; import { createRequire } from 'node:module';
const { chromium } = createRequire(import.meta.url)('playwright');
const b = await chromium.launch(), cx = await b.newContext({ viewport: { width: 1000, height: 900 }, offline: true, deviceScaleFactor: 2 }), p = await cx.newPage(), errs = [];
p.on('pageerror', e => errs.push(String(e))); p.on('console', m => { if (m.type() === 'error') errs.push(m.text()) });
let n = 0, bad = 0; const ok = (t, c) => { n++; if (!c) { bad++; console.log('NOT OK', t) } }, out = process.argv[2], shot = async f => { if (out) await p.screenshot({ path: `${out}/${f}.png`, fullPage: true }) }, say = () => p.textContent('#say'), count = s => p.locator(s).count();
// press many times inside the page: what comes, and is the picture in step with the words?
const many = (id, N) => p.evaluate(([id, N]) => { const c = { double: 0, same: 0, shown: 0, wrong: 0 }; for (let i = 0; i < N; i++) { document.getElementById(id).click(); const s = document.getElementById('say').textContent, q = x => document.querySelectorAll('#g ' + x).length, k = s.startsWith('A double') ? 'double' : s.startsWith('It looks like something') ? 'same' : 'shown'; c[k]++; if (!q('.t') || (k === 'double') !== (q('.r') > 0) || (k === 'shown') !== (q('.m') === 0) || (k === 'double' && +s.match(/make\. (\d+) start/)[1] !== q('.r'))) c.wrong++ } return c }, [id, N]);
await p.goto('file://' + path.resolve('atlas.html')); ok('something came', (await say()).includes('So far: '));
let c = await many('past', 200); ok('places: doubles and newcomers that show ' + JSON.stringify(c), c.double > 20 && c.shown > 20 && !c.wrong); while (!(await say()).startsWith('A double')) await p.click('#past'); await shot('who-light');
await p.locator('#n').fill('2'); c = await many('new', 100); ok('one pair: always doubles ' + JSON.stringify(c), c.double === 100 && !c.wrong);
await p.selectOption('#kind', 'links'); await p.locator('#n').fill('8'); c = await many('past', 300); ok('links: never a double ' + JSON.stringify(c), c.double === 0 && c.same > 20 && c.shown > 20 && !c.wrong); await shot('who-links');
ok('label', (await p.textContent('#lab')) === 'This past knows 8 start things'); ok('chart', await count('#c .d') === 12 && (await p.textContent('#say2')).includes('none, as soon as'));
await p.selectOption('#kind', 'places'); while (!(await say()).startsWith('A double')) await p.click('#past'); await p.emulateMedia({ colorScheme: 'dark' }); await p.setViewportSize({ width: 390, height: 800 }); await p.waitForTimeout(150);
ok('no sideways scroll', await p.evaluate(() => document.documentElement.scrollWidth <= innerWidth)); await shot('who-phone');
ok('no errors ' + errs, errs.length === 0); await b.close(); console.log(`${n} checks, ${bad} not ok`); process.exit(bad ? 1 : 0);
