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
 assert.deepEqual(await p.evaluate(()=>data),JSON.parse(fs.readFileSync('boundary.json')));
 const check=async n=>assert.equal(await p.evaluate(()=>compute(selected).cost),n);
 await check(8);await snap('before');
 await click('#pairs button:first-child');await check(16);await snap('after');
 await click('#presets button:nth-child(2)');await click('#future');await snap('extensions');
 await click('#cards2 button:nth-child(5)');await check(16);
 await click('#presets button:nth-child(3)');await click('#cards2 button:nth-child(5)');await check(8);
 await click('#stage [data-node="7"]');await check(8);
 await click('#tetra');await click('#stage [data-node="4"]');
 const tested=await p.evaluate(()=>{
 let hits=0;for(let i=0;i<262144;i++){
  let x=core,k=i;for(let j=0;j<26;j++)if(!(core>>j&1)){x|=(k&1)<<j;k>>=1}
  if(compute(x).cost===16)hits++
 }
 for(const a of data.facets)if(compute(a).cost!==8)throw Error('facet');
 for(const a of data.minima)if(compute(a).cost!==16)throw Error('obstruction');
 return hits
 });
 assert.equal(tested,219012);
 console.log('All 262144 complete-core selections and all boundary points agree. Presets, additions and both 3D pickers passed.');
 for(const width of [1440,1024,768,375,320]){
  await p.setViewportSize({width,height:960});
  for(let selector of ['#tetra','#future']){
    await click(selector);
    assert(await p.evaluate(()=>document.documentElement.scrollWidth<=innerWidth));
    const stage=p.locator('#stage'),old=await stage.innerHTML();
    await stage.scrollIntoViewIfNeeded();
    const box=await stage.boundingBox(),x=box.x+box.width/2,y=box.y+box.height/2;
    await p.mouse.move(x,y);await p.mouse.down();await p.mouse.move(x+36,y+22);await p.mouse.up();
    assert.notEqual(await stage.innerHTML(),old);
    await click('#reset');assert.equal(await stage.innerHTML(),old);
  }
  console.log('Rotation, reset and page width passed at',width);
 }
 assert.deepEqual(err,[]);
 }finally{await b.close()}
})().catch(e=>{console.error(e);process.exitCode=1})
