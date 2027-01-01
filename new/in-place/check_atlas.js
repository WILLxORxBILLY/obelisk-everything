// Opens the page, works every control, and checks what it says. node check_atlas.js [folder for screenshots]
const {chromium}=require('playwright'),path=require('path'),assert=require('assert'),D=require('./data.json');
(async()=>{const b=await chromium.launch(),errs=[];
for(const [w,scheme] of [[1000,'light'],[390,'dark']]){const p=await b.newPage({viewport:{width:w,height:900},colorScheme:scheme,deviceScaleFactor:1});p.on('pageerror',e=>errs.push(String(e)));p.on('console',m=>m.type()==='error'&&errs.push(m.text()));
await p.goto('file://'+path.resolve(__dirname,'atlas.html'));const T=s=>p.textContent(s),col=i=>p.$$eval('#rows tr',(t,i)=>t.map(r=>r.cells[i].textContent),i);
for(const k of ['6E','6U','8E','8U']){await p.click(`#bank [data-v="${k}"]`);assert((await T('#say')).startsWith('Nothing'));const n=+k[0];
 await p.click('#gate');assert.deepEqual(await col(2),(n===8?[39,103,71,7]:[39,55,23,7]).map(String));assert((await T('#say')).includes('hidden'));
 await p.click('#twice');assert((await T('#say')).includes('this lap shows'));assert.equal((await T('#say')).includes('1 of them undone'),k[1]==='E');await p.click('#sq [data-v="0"]');assert((await T('#say')).includes('hidden'));await p.click('#sq [data-v="1"]');
 await p.click('#six');assert.equal((await col(0)).length,6);assert((await T('#say')).includes('this lap shows'),k);await p.click('#undo');assert(!(await T('#say')).includes('lap'));assert.equal((await T('#know')).includes('odd ring'),k[1]==='U');
 await p.click('#clear');for(let i=0;i<12;i++){const e=await p.$$('#hits button:not([disabled])');assert(e.length);await e[(i*7+3)%e.length].click()}
 const hits=(await col(1)).map(Number),odd=new Set();for(const a of hits)odd.has(a)?odd.delete(a):odd.add(a);let v=7;for(const a of odd)v^=a;assert.equal(parseInt(await T('#val')),v)}
await p.click('#bank [data-v="6E"]');await p.click('#six');assert.deepEqual(await col(2),D.three.slice(1).map(String));
assert(await p.evaluate(()=>document.documentElement.scrollWidth<=innerWidth+1),'too wide at '+w);
if(process.argv[2])await p.screenshot({path:path.join(process.argv[2],`place-${w}.png`),fullPage:true});await p.close()}
await b.close();assert.deepEqual(errs,[]);console.log('page: every control worked at two widths, light and dark; no error')})().catch(e=>{console.error(e);process.exit(1)});
