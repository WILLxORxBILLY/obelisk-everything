const {chromium}=require(process.env.PW_PATH||'playwright');
const assert=require('node:assert/strict'),fs=require('node:fs'),{pathToFileURL}=require('node:url'),path=require('node:path');
const {execFileSync}=require('node:child_process');
(async()=>{
 const b=await chromium.launch({headless:true,executablePath:process.env.CHROMIUM});
 try{
 const p=await b.newPage({viewport:{width:1440,height:1080},acceptDownloads:true}),err=[];
 p.on('pageerror',e=>err.push(e.message));
 await p.goto(pathToFileURL(path.resolve('index.html')).href);
 const click=sel=>p.locator(sel).click(),q=async n=>assert.equal(await p.locator('#qubits').textContent(),n+' qubits');
 async function snap(id){
   if(process.env.SNAP)await p.locator('#stage').screenshot({path:'/tmp/obi-'+id+'.png'});
   if(process.env.EXPORT){
    for(let ext of ['svg','png']){
     let [d]=await Promise.all([p.waitForEvent('download'),click('#'+ext)]);
     await d.saveAs('plates/'+id+'.'+ext);
     if(ext==='png'){let data=fs.readFileSync('plates/'+id+'.png');assert.equal(data.readUInt32BE(16),8200);assert.equal(data.readUInt32BE(20),5860)}
    }
    console.log(id,'SVG + 8200 x 5860 PNG');
   }
 }
 await q(10);await snap('star');
 await click('#pairs');await q(10);await snap('matching');
 await click('#network');await click('#presets button:nth-child(2)');await q(6);await snap('path');
 await click('#presets button:nth-child(3)');await q(6);
 await click('#presets button:last-child');await q(12);
 for(let i=0;i<15;i++)await p.locator('#controls button').nth(i).click();
 await q(6);
 await click('#free');await q(3);await snap('petersen');
 await click('#presets button:nth-child(2)');await q(4);await snap('eleven');
 await click('#presets button:first-child');
 for(let i=1;i<=3;i++){
   await p.locator('#sequence button').nth(i).click();await q(i===3?5:4);
   if(i===2)await snap('free');
 }
 console.log('Star, path, triangles, empty, complete, link controls and Petersen encodings passed.');
 const costs=await p.evaluate(()=>Array.from({length:32768},(_,m)=>solve(m).k));
 const independent=JSON.parse(execFileSync('python3',['-B','-c','from graphs import *;print(json.dumps([12-len(match(adj(6,m))) for m in range(32768)]))'],{encoding:'utf8'}));
 assert.deepEqual(costs,independent);console.log('Every six-cell graph agrees with independent matching DP.');
 for(const width of [1440,1024,768,375,320]){
  await p.setViewportSize({width,height:960});
  for(let selector of ['#network','#pairs','#free']){
    await click(selector);
    assert(await p.evaluate(()=>document.documentElement.scrollWidth<=innerWidth));
    const stage=p.locator('#stage'),old=await stage.innerHTML();
    await stage.scrollIntoViewIfNeeded();
    const box=await stage.boundingBox(),x=box.x+box.width/2,y=box.y+box.height/2;
    await p.mouse.move(x,y);await p.mouse.down();await p.mouse.move(x+36,y+22);await p.mouse.up();
    assert.notEqual(await stage.innerHTML(),old);
    await click('#center');assert.equal(await stage.innerHTML(),old);
  }
  console.log('Rotation, reset and page width passed at',width);
 }
 assert.deepEqual(err,[]);
 }finally{await b.close()}
})().catch(e=>{console.error(e);process.exitCode=1})
