import {chromium} from 'playwright';
import {createServer} from 'vite';
import fs from 'node:fs';
import assert from 'node:assert/strict';
const out=process.env.EVIDENCE_DIR||'test-results';fs.mkdirSync(out,{recursive:true});
const server=await createServer({server:{port:0,host:'127.0.0.1'}});await server.listen();
const browser=await chromium.launch({channel:process.env.CHROME_CHANNEL||'chrome',headless:true});
const page=await browser.newPage({viewport:{width:1440,height:900}});const errors=[];page.on('pageerror',e=>errors.push(e.message));
try{
 await page.goto(server.resolvedUrls.local[0]);
 await page.waitForSelector('#selK');
 assert.equal(await page.locator('#workbench').count(),1,'workbench controls must exist');
 const cases=await page.evaluate(async()=>{const {viewer}=await import('/src/app.js');return viewer.cases();});
 const results=[];
 for(const key of cases){
  const row=await page.evaluate(async key=>{const {viewer}=await import('/src/app.js');viewer.select(key);viewer.seek(2);const saved=viewer.save();viewer.seek(1);viewer.load(saved);return {key,window:viewer.save().window,expressions:viewer.expressions().length};},key);
  assert.equal(row.window,2);results.push(row);
 }
 await page.evaluate(async()=>{const {viewer}=await import('/src/app.js');viewer.select('church');viewer.seek(4);viewer.inspect(0);});
 assert.match(await page.locator('#inspector').innerText(),/departure/);
 await page.locator('[data-layer="envelope"]').uncheck();
 assert.equal(await page.evaluate(async()=>{const {viewer}=await import('/src/app.js');return viewer.save().layers.envelope;}),false);
 await page.locator('[data-layer="scaffold"]').uncheck();
 assert.equal(await page.evaluate(async()=>{const {viewer}=await import('/src/app.js');return viewer.scene('church',4).getObjectByName('ideal_cone').visible;}),true,'exports must not inherit hidden display scaffolding');
 const rejected=await page.evaluate(async()=>{const {viewer}=await import('/src/app.js');const s=viewer.save();let n=0;for(const p of [{...s,version:99},{...s,window:-1},{...s,key:'florence'},{...s,layers:{envelope:'no'}}]){try{viewer.load(p);}catch{n++;}}return n;});assert.equal(rejected,4);
 const nullResult=await page.evaluate(async()=>{const {viewer}=await import('/src/app.js');return viewer.regressMissingL2();});
 assert.equal(nullResult.v,null);assert.equal(nullResult.status,'unsigned');
 const cellsProbe=async()=>{const {viewer}=await import('/src/app.js');viewer.select('cells:A');viewer.seek(1);const a=window.__chk.caseText();viewer.seek(41);const b=window.__chk.caseText();const io=t=>+t.match(/iota = ([0-9.]+)/)[1];return {iotaFlat:io(a)===io(b),gateLabel:a.includes('undecided (D13)'),bothGaps:b.includes('tent (shadow) gap = ')&&b.includes('sector gap = ')&&b.includes('sweep gap = ')};};
 assert.deepEqual(await page.evaluate(cellsProbe),{iotaFlat:true,gateLabel:true,bothGaps:true},'Cells tab: path (a) interior share flat, gate labelled, both gaps shown');
 await page.screenshot({path:out+'/viewer.png'});
 assert.deepEqual(errors,[]);
 fs.writeFileSync(out+'/browser.json',JSON.stringify({cases:results,errors,saved_view_roundtrip:true,malformed_rejected:rejected,missing_l2:nullResult},null,2));
 console.log(JSON.stringify({scenarios_and_branches:results.length,errors,checks:'passed'}));
}finally{await browser.close();await server.close();}
