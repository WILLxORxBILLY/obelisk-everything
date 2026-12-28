import {chromium} from 'playwright';
import {createServer} from 'vite';
import fs from 'node:fs';
import {gzipSync} from 'node:zlib';
import path from 'node:path';
import assert from 'node:assert/strict';
const out=process.env.EVIDENCE_DIR||'test-results/exports';fs.mkdirSync(out,{recursive:true});
const server=await createServer({server:{port:0,host:'127.0.0.1'}});await server.listen();
const browser=await chromium.launch({channel:process.env.CHROME_CHANNEL||'chrome',headless:true});
const page=await browser.newPage();page.setDefaultTimeout(120000);
const errors=[];page.on('pageerror',e=>errors.push(e.message));
try{
 await page.goto(server.resolvedUrls.local[0]);await page.waitForSelector('#workbench');
 assert.equal(await page.evaluate(async()=>typeof (await import('/src/app.js')).viewer.zipWindow),'function','bounded export must use the same ZIP path');
 const cases=await page.evaluate(async()=>{const {viewer}=await import('/src/app.js');return viewer.cases().map(key=>({key,n:viewer.windows(key)}));});
 fs.writeFileSync(out+'/inventory.json',JSON.stringify(cases,null,2));
 const ledger=path.join(out,'generated.jsonl');let count=0;
 for(const {key,n} of cases){
  await page.evaluate(async key=>{const {viewer}=await import('/src/app.js');viewer.select(key);},key);
  const windows=process.env.SAMPLE==='1'?[...new Set([1,Math.ceil(n/2),n])]:Array.from({length:n},(_,i)=>i+1);
  for(const m of windows){
   const name=key.replace(':','_')+'_'+String(m).padStart(4,'0');
   if(fs.existsSync(out+'/'+name+'.zip.gz'))continue;
   const data=await page.evaluate(async({key,m})=>{const {viewer}=await import('/src/app.js');const blob=await viewer.zipWindow(key,m);const b64=await new Promise((resolve,reject)=>{const r=new FileReader();r.onload=()=>resolve(r.result.split(',')[1]);r.onerror=reject;r.readAsDataURL(blob);});const c=viewer.config(key),A=viewer.state(key),mem=c.mem(m);return {b64,expected:{key,m,expressions:mem.map(s=>({id:s.e.id,position:c.upos(s).map(x=>2*x)})),row:A.rows[m],reference_opposition:!!c.oppRef}};},{key,m});
   fs.writeFileSync(out+'/'+name+'.zip.gz',gzipSync(Buffer.from(data.b64,'base64')));fs.writeFileSync(out+'/'+name+'.expected.json',JSON.stringify(data.expected));
   fs.appendFileSync(ledger,JSON.stringify({key,m,name})+'\n');count++;
   if(count%100===0)console.log('exported',count,key,m);
  }
  console.log('finished',key,n);
 }
 assert.deepEqual(errors,[]);console.log(JSON.stringify({generated_this_run:count,errors,sample:process.env.SAMPLE==='1'}));
}finally{await browser.close();await server.close();}
