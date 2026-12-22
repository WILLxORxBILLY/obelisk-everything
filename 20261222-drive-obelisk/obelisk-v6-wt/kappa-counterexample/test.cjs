const {chromium}=require(process.env.PW_PATH||'playwright');
const assert=require('node:assert/strict'),fs=require('node:fs'),{pathToFileURL}=require('node:url'),path=require('node:path');
(async()=>{
 const b=await chromium.launch({headless:true,executablePath:process.env.CHROMIUM});
 try{
 const p=await b.newPage({viewport:{width:1440,height:1080},acceptDownloads:true}),err=[];
 p.on('pageerror',e=>{console.log(e.message);err.push(e.message)});
 await p.goto(pathToFileURL(path.resolve('index.html')).href);
 const click=sel=>p.locator(sel).click();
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
 assert.deepEqual(await p.evaluate(()=>data),JSON.parse(fs.readFileSync('witness.json')));
 const results=JSON.parse(fs.readFileSync('encodings.json')).map(d=>d.qubits);
 assert.deepEqual(await p.evaluate(()=>costs),results);
 await snap('occupied');
 await click('#options button:last-child');await snap('available');
 assert.equal(await p.locator('#dots [data-first=yes]').count(),16);
 await click('#deletes');await snap('dependency');
 assert.equal(await p.locator('#stage line').count(),12);
 await click('#stage [data-index="10"]');assert.equal(await p.innerText('#real'),'8');
 for(let i=1;i<=26;i++){
  await p.locator('#rows button').nth(i-1).click();
  assert.equal(await p.innerText('#real'),String(1<<results[i]));
  assert.equal(await p.innerText('#lift'),String(1<<results[i]));
 }
 await click('#restore');assert.equal(await p.innerText('#lift'),'32');assert.equal(await p.innerText('#real'),'16');
 await click('#copies');await snap('copies');
 for(let i=1;i<=8;i++){
   await p.locator('#dots button').nth(i-1).click();
   assert.equal(await p.innerText('#real'),'2^'+(3*i+1));
   assert.equal(await p.innerText('#lift'),'2^'+(5*i));
   assert.equal(await p.locator('#stage g').count(),8*i+1);
 }
 console.log('Copy counts and register diagrams 1 through 8 passed.');
 await click('#offsets');
 for(let i=0;i<64;i++){
   await p.locator('#dots button').nth(i).click();
   assert((await p.innerText('#formula')).includes('Block '+(i?'B':'A')));
 }
 console.log('All 64 offsets, 26 deletions, 12 shared labels (edge count), restored costs and data passed.');
 for(const width of [1440,1024,768,375,320]){
  await p.setViewportSize({width,height:960});
  for(let selector of ['#offsets','#deletes','#copies']){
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
