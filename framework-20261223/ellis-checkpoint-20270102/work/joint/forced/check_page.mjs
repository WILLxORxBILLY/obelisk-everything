// opens the page without a net and moves every control: node check_page.mjs [folder for pictures]
import path from 'node:path'; import { createRequire } from 'node:module';
const { chromium } = createRequire(import.meta.url)('playwright');
const b = await chromium.launch(), cx = await b.newContext({ viewport: { width: 1000, height: 900 }, offline: true, deviceScaleFactor: 2 }), p = await cx.newPage(), errs = [];
p.on('pageerror', e => errs.push(String(e))); p.on('console', m => { if (m.type() === 'error') errs.push(m.text()) });
let n = 0, bad = 0; const ok = (t, c) => { n++; if (!c) { bad++; console.log('NOT OK', t) } }, out = process.argv[2], shot = async f => { if (out) await p.screenshot({ path: `${out}/${f}.png`, fullPage: true }) }, say = () => p.textContent('#say');
await p.goto('file://' + path.resolve('atlas.html'));
ok('nothing to tell', (await say()).includes('360.00 degrees. Nothing to tell'));
const h = await p.locator('#p .h[data-i="0"] circle >> nth=1').boundingBox(); await p.mouse.move(h.x + 8, h.y + 8); await p.mouse.down(); await p.mouse.move(h.x + 40, h.y - 20, { steps: 5 }); await p.mouse.up();
const h2 = await p.locator('#p .h[data-i="0"] circle >> nth=1').boundingBox(); ok('a place moved', Math.abs(h2.x - h.x) > 15); ok('still nothing to tell', (await say()).includes('360.00 degrees. Nothing to tell'));
await p.locator('#p .h[data-i="2"]').focus(); await p.keyboard.press('ArrowUp'); ok('keys, still nothing', (await say()).includes('Nothing to tell'));
await p.locator('#st').fill('12'); ok('a bend', (await say()).includes('the bend')); await shot('forced-light');
let one = true; for (const d of ['2', '3', '4', '8']) for (const r of ['3', '12']) { await p.locator('#dd').fill(d); await p.locator('#nn').fill(r); one &&= (await p.textContent('#say2')).includes('= 1: one thing') } ok('always one', one);
ok('eight bars', await p.locator('#q .b').count() === 8); ok('time', (await p.textContent('#say3')).includes('as time has')); await p.locator('#b').fill('1'); ok('space', (await p.textContent('#say3')).includes('as in space')); await p.selectOption('#e', '2'); ok('a slope changes nothing', (await p.textContent('#say3')).includes('across 1, down 1, both 0'));
await p.click('#re'); await p.emulateMedia({ colorScheme: 'dark' }); await p.setViewportSize({ width: 390, height: 800 }); await p.waitForTimeout(150);
ok('no sideways scroll', await p.evaluate(() => document.documentElement.scrollWidth <= innerWidth)); await shot('forced-phone');
ok('no errors ' + errs, errs.length === 0); await b.close(); console.log(`${n} checks, ${bad} not ok`); process.exit(bad ? 1 : 0);
