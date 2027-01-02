import {chromium} from 'playwright';import {createServer} from 'vite';import fs from 'node:fs';import assert from 'node:assert/strict';
const out=process.env.EVIDENCE_DIR||'test-results/toolbar';fs.mkdirSync(out,{recursive:true});
const server=await createServer({server:{port:0,host:'127.0.0.1'}});await server.listen();const browser=await chromium.launch({channel:'chrome',headless:true});const page=await browser.newPage();const errors=[];page.on('pageerror',e=>errors.push(e.message));
try{await page.goto(server.resolvedUrls.local[0]);await page.waitForSelector('#workbench');
const cases=await page.evaluate(async()=> (await import('/src/app.js')).viewer.cases());const results=[];
for(const key of cases){await page.evaluate(async key=>{const {viewer}=await import('/src/app.js');viewer.select(key);viewer.seek(2);},key);
await page.locator('[data-layer="scaffold"]').uncheck();
const pending=[];const onDownload=d=>pending.push(d.saveAs(out+'/'+key.replace(':','_')+'-'+d.suggestedFilename()));page.on('download',onDownload);
const received=new Promise((resolve,reject)=>{const timer=setTimeout(()=>reject(new Error('Expected three toolbar downloads')),30000);const handler=()=>{if(pending.length===3){clearTimeout(timer);page.off('download',handler);resolve();}};page.on('download',handler);});
await page.getByRole('button',{name:'Download OBJ + MTL',exact:true}).click();
await page.getByRole('button',{name:'Download GLB',exact:true}).click();
await received;await Promise.all(pending);page.off('download',onDownload);assert.equal(pending.length,3);
const base=out+'/'+key.replace(':','_')+'-obelisk',obj=fs.readFileSync(base+'.obj','utf8'),b=fs.readFileSync(base+'.glb');const j=JSON.parse(b.subarray(20,20+b.readUInt32LE(12)).toString());
assert.ok(j.nodes.some(n=>n.name==='ideal_cone'),'hidden layers must not remove export cone');
assert.equal(j.scenes[0].extras.model_scale,2);assert.match(obj,/model_scale: 2/);
results.push({key,downloads:pending.length,metadata:true});
// Chrome throttles rapid successive automatic downloads; mimic separate user actions.
await new Promise(resolve=>setTimeout(resolve,1500));}
assert.deepEqual(errors,[]);fs.writeFileSync(out+'/toolbar.json',JSON.stringify({results,errors},null,2));console.log(JSON.stringify({toolbar_scenarios:results.length,errors}));
}finally{await browser.close();await server.close();}
