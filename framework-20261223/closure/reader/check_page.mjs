// opens the page without a net and moves every control: node check_page.mjs [folder for pictures]
import path from 'node:path'; import { createRequire } from 'node:module';
const { chromium } = createRequire(import.meta.url)('playwright');
const b = await chromium.launch(), cx = await b.newContext({ viewport: { width: 1000, height: 900 }, offline: true, deviceScaleFactor: 2 }), p = await cx.newPage(), errs = [];
p.on('pageerror', e => errs.push(String(e))); p.on('console', m => { if (m.type() === 'error') errs.push(m.text()) });
let n = 0, bad = 0; const ok = (t, c) => { n++; if (!c) { bad++; console.log('NOT OK', t) } }, out = process.argv[2], shot = async f => { if (out) await p.screenshot({ path: `${out}/${f}.png`, fullPage: true }) }, say = () => p.textContent('#say');
await p.goto('file://' + path.resolve('atlas.html'));
ok('31 readers', await p.locator('#p .c').count() === 31);
const sum = async () => (await p.locator('#p .c text').allTextContents()).reduce((a, x) => a + +x, 0);
ok('the new signs add up to 32 - 4', await sum() === 28);
ok('the top: all sets', (await say()).includes('32 of the 32') && (await say()).includes('268,435,455 sets'));
await p.locator('#p .c[data-i="16"]').click(); ok('a low reader: none', (await say()).includes('2 of the 32') && (await say()).includes('No set'));
await p.click('#n'); ok('another past, same sum', await sum() === 28); await shot('reader-light');
await p.locator('#q .c[data-h="3"]').hover(); ok('bars hover', (await p.textContent('#say2')).startsWith('3 steps up'));
await p.selectOption('#f', '1'); await p.locator('#q .c[data-h="12"]').focus(); ok('bars keys', (await p.textContent('#say2')).includes('87.6 %'));
await p.click('summary'); ok('table', await p.locator('#t tr').count() === 13); await p.click('summary'); ok('counts table', await p.locator('#m tr').count() === 5);
await p.emulateMedia({ colorScheme: 'dark' }); await p.setViewportSize({ width: 390, height: 800 }); await p.waitForTimeout(150);
ok('no sideways scroll', await p.evaluate(() => document.documentElement.scrollWidth <= innerWidth)); await shot('reader-phone');
ok('no errors ' + errs, errs.length === 0); await b.close(); console.log(`${n} checks, ${bad} not ok`); process.exit(bad ? 1 : 0);
