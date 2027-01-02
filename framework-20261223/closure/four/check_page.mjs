// opens the page without a net and moves every control: node check_page.mjs [folder for pictures]
import path from 'node:path'; import { createRequire } from 'node:module';
const { chromium } = createRequire(import.meta.url)('playwright');
const b = await chromium.launch(), cx = await b.newContext({ viewport: { width: 1000, height: 900 }, offline: true, deviceScaleFactor: 2 }), p = await cx.newPage(), errs = [];
p.on('pageerror', e => errs.push(String(e))); p.on('console', m => { if (m.type() === 'error') errs.push(m.text()) });
let n = 0, bad = 0; const ok = (t, c) => { n++; if (!c) { bad++; console.log('NOT OK', t) } }, out = process.argv[2], shot = async f => { if (out) await p.screenshot({ path: `${out}/${f}.png`, fullPage: true }) }, say = () => p.textContent('#say'), rate = async N => { for (let i = 1; i < N; i++) await p.click('#new'); const m = (await say()).match(/So far (\d+) of (\d+)/); return [m[1] / m[2], +m[2]] };
await p.goto('file://' + path.resolve('atlas.html')); ok('first pair', (await say()).includes('of 1 pairs met'));
await p.selectOption('#d', '1'); let r = await rate(40); ok('a row: nearly all meet', r[1] === 40 && r[0] > .85);
await p.selectOption('#d', '5'); r = await rate(40); ok('five: few meet', r[1] === 40 && r[0] < .3);
await p.selectOption('#d', '3'); r = await rate(60); ok('three: about half', r[0] > .35 && r[0] < .78);
ok('common places are marked', await p.evaluate(async () => { for (let i = 0; i < 60; i++) { document.getElementById('new').click(); const m = document.getElementById('say').textContent.match(/They have (\d+)/); if (m) return document.querySelectorAll('#w .m').length === Math.min(80, +m[1]) } return false })); await shot('four-light');
await p.locator('#k').fill('4'); ok('size moves', (await p.textContent('.row')).includes('Steps in each past: 16'));
ok('links: three stay', (await p.textContent('#say2')).includes('It stays')); const c1 = await p.locator('#c .d').count(); await p.selectOption('#kind', 'sets'); ok('places: no limit', (await p.textContent('#say2')).includes('does not hold space down')); ok('points', c1 === 23 && await p.locator('#c .d').count() === 21); await shot('four-sets');
ok('table', await p.locator('#t tr').count() === 5 && (await p.textContent('#t .hi')).startsWith('421010yes'));
await p.selectOption('#kind', 'ways'); await p.emulateMedia({ colorScheme: 'dark' }); await p.setViewportSize({ width: 390, height: 800 }); await p.waitForTimeout(150);
ok('no sideways scroll', await p.evaluate(() => document.documentElement.scrollWidth <= innerWidth)); await shot('four-phone');
ok('no errors ' + errs, errs.length === 0); await b.close(); console.log(`${n} checks, ${bad} not ok`); process.exit(bad ? 1 : 0);
