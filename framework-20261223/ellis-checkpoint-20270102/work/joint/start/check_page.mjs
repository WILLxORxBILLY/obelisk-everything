// opens the page without a net and moves every control: node check_page.mjs [folder for pictures]
import path from 'node:path'; import { createRequire } from 'node:module';
const { chromium } = createRequire(import.meta.url)('playwright');
const b = await chromium.launch(), cx = await b.newContext({ viewport: { width: 1000, height: 900 }, offline: true, deviceScaleFactor: 2 }), p = await cx.newPage(), errs = [];
p.on('pageerror', e => errs.push(String(e))); p.on('console', m => { if (m.type() === 'error') errs.push(m.text()) });
let n = 0, bad = 0; const ok = (t, c) => { n++; if (!c) { bad++; console.log('NOT OK', t) } }, out = process.argv[2], shot = async f => { if (out) await p.screenshot({ path: `${out}/${f}.png`, fullPage: true }) }, say = () => p.textContent('#say'), item = i => p.click(`g.item[data-i="${i - 1}"] circle`), count = s => p.locator(s).count();
await p.goto('file://' + path.resolve('atlas.html'));
ok('all other: links, seven points', (await say()).startsWith('Made of links') && await count('#right .p') === 7 && await count('#right .l') === 6 && await count('#net .e') === 15); await shot('start-links');
await item(1); await item(2); ok('one silent pair: still links', (await say()).startsWith('Made of links') && await count('#net .e') === 14);
await item(1); await item(3); ok('one thing silent to two: three sides', (await say()).startsWith('Not made of links') && await count('#net .e') === 13); await shot('start-three');
await item(1); await item(3); ok('and back', (await say()).startsWith('Made of links'));
for (const [k, w] of [['one', 'Made'], ['least', 'Not'], ['row', 'Made'], ['ring', 'Made'], ['cross', 'Not'], ['all', 'Made']]) { await p.selectOption('#pre', k); ok('begin with ' + k, (await say()).startsWith(w)) }
await p.selectOption('#pre', 'row'); await item(3); await item(4); ok('a row cut in two', (await say()).includes('falls into parts'));
await p.focus('g.item[data-i="2"]'); await p.keyboard.press('Enter'); await p.focus('g.item[data-i="3"]'); await p.keyboard.press('Enter'); ok('by keys too', (await say()).startsWith('Made of links'));
ok('chart, four', (await p.textContent('#say2')).includes('The squeeze is gone') && await count('#c .d') === 18); await p.selectOption('#D', '3'); ok('chart, three', await count('#c .d') === 10); await p.selectOption('#D', '5'); ok('chart, five', await count('#c .d') === 15);
await p.selectOption('#D', '4'); await p.selectOption('#pre', 'least'); await p.emulateMedia({ colorScheme: 'dark' }); await p.setViewportSize({ width: 390, height: 800 }); await p.waitForTimeout(150);
ok('no sideways scroll', await p.evaluate(() => document.documentElement.scrollWidth <= innerWidth)); await shot('start-phone');
ok('no errors ' + errs, errs.length === 0); await b.close(); console.log(`${n} checks, ${bad} not ok`); process.exit(bad ? 1 : 0);
