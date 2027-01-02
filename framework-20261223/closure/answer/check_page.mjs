// opens the page without a net and moves every control: node check_page.mjs [folder for pictures]
import path from 'node:path'; import { createRequire } from 'node:module';
const { chromium } = createRequire(import.meta.url)('playwright');
const b = await chromium.launch(), cx = await b.newContext({ viewport: { width: 1000, height: 900 }, offline: true, deviceScaleFactor: 2 }), p = await cx.newPage(), errs = [];
p.on('pageerror', e => errs.push(String(e))); p.on('console', m => { if (m.type() === 'error') errs.push(m.text()) });
let n = 0, bad = 0; const ok = (t, c) => { n++; if (!c) { bad++; console.log('NOT OK', t) } }, out = process.argv[2], shot = async f => { if (out) await p.screenshot({ path: `${out}/${f}.png`, fullPage: true }) }, say = () => p.textContent('#say'), say2 = () => p.textContent('#say2'), count = s => p.locator(s).count();
await p.goto('file://' + path.resolve('atlas.html')); ok('two share', (await say()).startsWith('2 share') && await count('#g .t') === 2);
await p.click('#more'); await p.click('#more'); ok('four share, a row of seven', (await say()).startsWith('4 share') && await count('#g .t') === 4 && await count('#g .hold') === 7);
await p.click('#swap'); ok('all swap together', (await say()).includes('all 4 say minus') && (await p.locator('#g .t text').allTextContents()).every(t => t === '−'));
ok('reach all', (await say2()).startsWith('You can reach all 4')); await p.locator('#g .t').nth(3).click(); ok('one left out', (await say2()).startsWith('You can reach 3 of 4') && (await say2()).includes('as if one answer had come')); await shot('answer-light');
await p.locator('#g .t').nth(3).focus(); await p.keyboard.press('Enter'); ok('by key', (await say2()).startsWith('You can reach all 4'));
await p.click('#more'); await p.click('#more'); ok('six, then the picture ends', await count('#g .t') === 6 && await p.locator('#more').isDisabled());
await p.selectOption('#kind', 'links'); ok('links: two', (await say()).startsWith('2 share') && await count('#g .t') === 2); await p.click('#more'); ok('links: a third finds none', (await say()).startsWith('Nobody else can read it') && await count('#g .t') === 2); await shot('answer-links'); await p.click('#new'); ok('again', (await say()).startsWith('2 share'));
ok('chart', await count('#c .bar') === 8 && (await p.textContent('#c')).includes('99.8'));
await p.selectOption('#kind', 'places'); await p.click('#more'); await p.emulateMedia({ colorScheme: 'dark' }); await p.setViewportSize({ width: 390, height: 800 }); await p.waitForTimeout(150);
ok('no sideways scroll', await p.evaluate(() => document.documentElement.scrollWidth <= innerWidth)); await shot('answer-phone');
ok('no errors ' + errs, errs.length === 0); await b.close(); console.log(`${n} checks, ${bad} not ok`); process.exit(bad ? 1 : 0);
