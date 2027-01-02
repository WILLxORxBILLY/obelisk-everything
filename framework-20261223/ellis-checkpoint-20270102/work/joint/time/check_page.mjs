// opens the page without a net and moves every control: node check_page.mjs [folder for pictures]
import path from 'node:path'; import { createRequire } from 'node:module';
const { chromium } = createRequire(import.meta.url)('playwright');
const b = await chromium.launch(), cx = await b.newContext({ viewport: { width: 1000, height: 900 }, offline: true, deviceScaleFactor: 2 }), p = await cx.newPage(), errs = [];
p.on('pageerror', e => errs.push(String(e))); p.on('console', m => { if (m.type() === 'error') errs.push(m.text()) });
let n = 0, bad = 0; const ok = (t, c) => { n++; if (!c) { bad++; console.log('NOT OK', t) } }, out = process.argv[2], shot = async f => { if (out) await p.screenshot({ path: `${out}/${f}.png`, fullPage: true }) }, say = () => p.textContent('#say'), sum = () => p.evaluate(() => { const c = document.getElementById('p'), d = c.getContext('2d').getImageData(0, 60, 120, 10).data; let s = 0; for (let i = 0; i < d.length; i += 4) s += Math.abs(d[i] - d[i + 2]); return s });
await p.goto('file://' + path.resolve('atlas.html'));
ok('it travels', (await say()).includes('stays small')); const calm = await sum(); await shot('time-light');
await p.locator('#c').fill('-30'); ok('no time', (await say()).includes('there is no time')); ok('it fills the picture', await sum() > 3 * calm);
await p.locator('#c').fill('130'); ok('too fast', (await say()).includes('can not follow')); await p.locator('#c').fill('0'); ok('speed 0', (await say()).includes('stays where it is')); await p.locator('#c').fill('100'); ok('the limit itself', (await say()).includes('1.00 links'));
ok('eight speeds', await p.locator('#q .d').count() === 8); ok('limit said', (await p.textContent('#say2')).startsWith('Measured: below the limit at most 1.0')); ok('table', await p.locator('#t tr').count() === 5 && (await p.textContent('#t .hi')).startsWith('410201010'));
await p.locator('#c').fill('40'); await p.emulateMedia({ colorScheme: 'dark' }); await p.setViewportSize({ width: 390, height: 800 }); await p.waitForTimeout(150);
ok('no sideways scroll', await p.evaluate(() => document.documentElement.scrollWidth <= innerWidth)); await shot('time-phone');
ok('no errors ' + errs, errs.length === 0); await b.close(); console.log(`${n} checks, ${bad} not ok`); process.exit(bad ? 1 : 0);
