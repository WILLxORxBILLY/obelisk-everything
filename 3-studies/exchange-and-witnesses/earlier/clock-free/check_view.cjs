const fs=require('node:fs'), url=require('node:url'),path=require('node:path'), assert=require('node:assert/strict');
const {chromium}=require('playwright');
(async()=>{
 const browser=await chromium.launch({channel:'chrome',headless:true});
 try{
 for(const width of [1440,375]){
 const p=await browser.newPage({viewport:{width,height:1050},acceptDownloads:true});
 p.setDefaultTimeout(7000);
 const errors=[];p.on('pageerror',e=>errors.push(e.message));p.on('dialog',async d=>{errors.push(d.message());await d.dismiss()});
 await p.goto(url.pathToFileURL(__dirname+'/Index.html').href);
 const text=id=>p.locator('#'+id).innerText(),pick=(id,k)=>p.selectOption('#'+id,String(k));
 const tab=i=>p.locator('[data-tab="'+i+'"]').click();
 assert.deepEqual(errors,[]);
 for(const key of ['orbit','grid','path','cycle']){
  assert.deepEqual(await p.evaluate(k=>data[k],key),require('./'+key+'.json').screens)
 }
 assert.deepEqual(await p.evaluate(()=>data.controls),require('./Controls/table.json'));
 assert.deepEqual(await p.evaluate(()=>fine),require('./orbit.json').fine);
 assert.equal(await p.evaluate(()=>new Set(hidden).size),33);
 for(let i=0;i<6;i++){
   await tab(i);
   assert.deepEqual(errors,[]);
   assert.equal(await p.evaluate(()=>mode),i);
   assert.ok(await p.evaluate(()=>document.documentElement.scrollWidth<=innerWidth));
   if(process.env.PREVIEW)await p.screenshot({path:path.join(process.env.PREVIEW,'time-'+width+'-'+i+'.png'),fullPage:true});
   if(width===1440&&process.env.FIGURES)for(const k of ['vector','png']){
     const get=p.waitForEvent('download',{timeout:60000});
     await p.click('#'+k);const d=await get,file=path.join(process.env.FIGURES,d.suggestedFilename());
     await d.saveAs(file);
     if(k==='png'){const b=fs.readFileSync(file);assert.equal(b.readUInt32BE(16),15360);assert.equal(b.readUInt32BE(20),11520)}
     else assert.ok(fs.readFileSync(file,'utf8').includes('viewBox="0 0 960 720"'))
   }
 }
 await tab(5);await pick('dimensions',0);assert.match(await text('metric'),/^Four/);await pick('dimensions',1);assert.match(await text('metric'),/^Five/);
 await tab(0);assert.match(await text('metric'),/^32/);
 await pick('pattern',1);assert.match(await text('metric'),/^33/);
 await pick('layout',1);
 await tab(1);
 const counts=await p.evaluate(()=>{
  let q=0;
  for(const opt of $('stride').options)for(const d of [1,-1]){
    $('stride').value=opt.value;$('reverse').value=d;
    const need=+($('stride').value), inv=I.find(i=>(need*i)%33===1), n=32-Math.min(inv,33-inv);
    for(const len of [n-1,n]){
     $('len').value=len;render();
     if($('metric').textContent!==n+' reports'||$('status').textContent.includes('length, 33 of')!==(len===n))throw Error('prefix');
     q++
    }
  }
  return q
 });assert.equal(counts,40);
 await tab(2);
 for(const k of ['grid','cycle','path']){await pick('bank',k);await pick('ordering',1);assert.equal(await p.evaluate(k=>new Set(profiles[k]).size,k),33)}
 await tab(3);
 const checks=await p.evaluate(()=>{
  let q=0;
  for(const a of [0,1])for(const b of [0,1])for(const i of range(14)){
   $('rule').value=a;$('side').value=b;$('symbol').value=i;render();
   const r=(a===b)?6:4;
   if($('metric').textContent!==(b?r:8)+' in · '+(b?8:r)+' out')throw Error('overlap');
   q++
  }return q
 });assert.equal(checks,56);
 await tab(4);await pick('trial',1);assert.match(await text('status'),/impossible/);
 await pick('family',75);assert.match(await text('metric'),/^33/);
 await pick('family',8);assert.match(await text('metric'),/^27/);
 await p.locator('#plot').press('ArrowRight');assert.ok(await p.evaluate(()=>yaw>-Math.PI/2));await p.click('#home');
 assert.deepEqual(errors,[]);console.log(width+' px. Six scenes, 40 prefix checks, three graphs, 56 direction comparisons, earlier panels and rotation passed.');
 await p.close()
 }
 }finally{await browser.close()}
})().catch(e=>{console.error(e);process.exitCode=1})
