// Opens the atlas, works every control, and checks what it says. node check_atlas.js [folder for screenshots]
const {chromium}=require('playwright'),path=require('path'),assert=require('assert');
(async()=>{const b=await chromium.launch(),errs=[];
for(const [w,scheme] of [[1000,'light'],[390,'dark']]){const p=await b.newPage({viewport:{width:w,height:900},colorScheme:scheme,deviceScaleFactor:1});p.on('pageerror',e=>errs.push(String(e)));p.on('console',m=>m.type()==='error'&&errs.push(m.text()));
await p.goto('file://'+path.resolve(__dirname,'atlas.html'));const V=()=>p.textContent('#verdict'),N=()=>p.textContent('#note'),hit=()=>p.$$eval('#found tbody td.n',t=>t.map(x=>x.textContent).join(' '));
assert((await p.textContent('#ordsay')).includes('no minus'));await p.click('#act [data-v="1"]');assert((await p.textContent('#ordsay')).includes('neither order'));assert((await p.textContent('#ord')).includes('−x a u'));await p.click('#act [data-v="0"]');assert((await V()).includes('39 or 71'));assert.equal(await hit(),'1 1 1 −1 1 −1 1 1');assert((await N()).includes('is 1'));
await p.click('#rank [data-v="6"]');assert((await V()).includes('39 or 23'));assert((await N()).includes('is 0'));await p.click('#rank [data-v="8"]');
await p.click('#held [data-v="0"]');assert.equal(await hit(),'2 0 0 2');assert((await V()).startsWith('Nothing tells which came first'));await p.click('#held [data-v="2"]');assert.equal(await hit(),'2 0 0 2 0 2 2 0');assert((await V()).includes('the sign shows'));await p.click('#held [data-v="0"]');
await p.click('#cmp [data-v="lap"]');assert.equal(await hit(),'2 0 0 2');assert((await V()).includes('there was a lap'));await p.click('#held [data-v="1"]');assert.equal(await hit(),'2 0 0 2');await p.click('#cmp [data-v="two"]');
let meets=0,common=0,both=0;for(const q of await p.$$eval('#pats button',t=>t.map(x=>x.dataset.p))){await p.click(`#pats [data-p="${q}"]`);const s=await p.textContent('#patsay'),m=s.includes('can act on each other'),c=s.includes('one common sign');meets+=m;common+=c;both+=m&&c;assert.equal(m,[...q].filter(x=>x==='1').length%2===1)}assert.deepEqual([meets,common,both],[8,2,0]);
await p.click('#flip [data-i="0"]');
const told=()=>p.$$eval('#rec tr',t=>t.map(r=>r.children[2].textContent).join('|')),before=await told();assert(before.split('|').every(x=>['x','y','x and y'].includes(x)),before);for(let i=0;i<6;i++){await p.click(`#rec [data-i="${i}"]`);assert.equal(await told(),before);assert((await p.$eval(`#rec tr:nth-child(${i+1}) td:nth-child(4)`,x=>x.textContent)).length)}
assert(await p.evaluate(()=>document.documentElement.scrollWidth<=innerWidth+1),'too wide at '+w);
if(process.argv[2])await p.screenshot({path:path.join(process.argv[2],`atlas-${w}.png`),fullPage:true});await p.close()}
await b.close();assert.deepEqual(errs,[]);console.log('atlas: every control worked at two widths, light and dark; no error')})().catch(e=>{console.error(e);process.exit(1)});
