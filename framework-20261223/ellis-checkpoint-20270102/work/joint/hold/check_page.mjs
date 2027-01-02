// opens the page without a net and moves every control: node check_page.mjs [folder for pictures]
import path from 'node:path'; import { createRequire } from 'node:module';
const { chromium } = createRequire(import.meta.url)('playwright');
const b = await chromium.launch(), cx = await b.newContext({ viewport: { width: 1000, height: 900 }, offline: true, deviceScaleFactor: 2 }), p = await cx.newPage(), errs = [];
p.on('pageerror', e => errs.push(String(e))); p.on('console', m => { if (m.type() === 'error') errs.push(m.text()) });
let n = 0, bad = 0; const ok = (t, c) => { n++; if (!c) { bad++; console.log('NOT OK', t) } }, out = process.argv[2], shot = async f => { if (out) await p.screenshot({ path: `${out}/${f}.png`, fullPage: true }) }, say = () => p.textContent('#say'), count = s => p.locator(s).count(), set = (id, v) => p.evaluate(([i, x]) => { const e = document.getElementById(i); e.value = x; e.dispatchEvent(new Event('input')) }, [id, v]), steps = async () => +(await say()).match(/were ([\d.]+) steps/)[1];
await p.goto('file://' + path.resolve('atlas.html')); ok('begins as a ring', (await say()).startsWith('After 0 rounds: the world is whole. A tie joins bodies that were 1.0 steps') && await count('#g circle') === 24 && await count('#g line') === 24);
await p.click('#on'); ok('ten rounds', (await say()).startsWith('After 10 rounds:')); await p.click('#long'); await p.click('#long'); ok('overwritten: falls apart', /in (8|9|1[0-2]) pieces/.test(await say()) && (await say()).includes('can not join again')); await shot('hold-apart');
await p.click('[data-k="keep"]'); for (let i = 0; i < 5; i++) await p.click('#long'); ok('kept: whole and near', (await say()).startsWith('After 500 rounds: the world is whole.') && (await say()).includes('near ones are still near') && await steps() < 4.5); await shot('hold-light');
await set('p', 0); await p.click('#long'); ok('nothing passed on', await steps() === 1); await set('p', 90); for (let i = 0; i < 5; i++) await p.click('#long'); ok('nearly all passed on', (await say()).includes('whole') && await steps() > 4);
await p.click('[data-k="forget"]'); await set('m', 1); await p.click('#long'); ok('room for 2', (await say()).includes('pieces')); await set('p', 35); await set('m', 5); ok('room is shown', (await p.textContent('#mv')) === '32'); await p.click('#new'); ok('start again', (await say()).startsWith('After 0 rounds'));
ok('table', await count('#t tr') === 7 && (await p.textContent('#t')).includes('they stay0 %60 of 60the nearest are the same in 100 %; a tie goes 1.0 steps'));
await p.emulateMedia({ colorScheme: 'dark' }); await p.setViewportSize({ width: 390, height: 800 }); await p.waitForTimeout(150);
ok('no sideways scroll', await p.evaluate(() => document.documentElement.scrollWidth <= innerWidth)); await shot('hold-phone');
ok('no errors ' + errs, errs.length === 0); await b.close(); console.log(`${n} checks, ${bad} not ok`); process.exit(bad ? 1 : 0);
