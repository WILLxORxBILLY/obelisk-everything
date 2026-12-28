const {chromium}=require("playwright"),url=require('node:url'),assert=require('node:assert/strict'),fs=require('node:fs'),path=require('node:path');
(async()=>{
 const browser=await chromium.launch({channel:'chrome',headless:true});
 try{
 for(const width of [1400,375]){
  const p=await browser.newPage({viewport:{width,height:950},acceptDownloads:true});
  p.setDefaultTimeout(8000);let errors=[];
  p.on('pageerror',e=>errors.push(e.message));
  await p.goto(url.pathToFileURL(__dirname+'/Index.html').href);
  const tab=i=>p.locator('[data-tab="'+i+'"]').click(),option=i=>p.locator('[data-option="'+i+'"]').click();
  const read=id=>p.locator('#'+id).innerText();
  assert.deepEqual(errors,[]);
  assert.equal(await p.evaluate(()=>mode),1);
  for(const [part,file] of [['scores','scores.json'],['points','Controls/points.json'],['samples','records.json'],['bell','Quantum/example.json']]){
   const d=require('./'+file);
   assert.deepEqual(await p.evaluate(k=>data[k],part),part==='scores'?d:(d[part]||d));
  }
  for(let i=0;i<6;i++){
   await tab(i%5);if(i===5)await option(2);assert.equal(await p.evaluate(()=>mode),i%5);
   assert.ok(await p.evaluate(()=>document.documentElement.scrollWidth<=innerWidth));
   if(process.env.PREVIEW)await p.screenshot({path:path.join(process.env.PREVIEW,'obz-'+width+'-'+i+'.png'),fullPage:true});
   if(process.env.FIGURES&&width===1400){
    for(const id of ['vector','png']){
     const pending=p.waitForEvent('download',{timeout:60000});await p.click('#'+id);
     const d=await pending,file=path.join(process.env.FIGURES,i===5?d.suggestedFilename().replace('counts','all-counts'):d.suggestedFilename());
     await d.saveAs(file);
     if(id==='png'){
      const bytes=fs.readFileSync(file);
      assert.deepEqual([bytes.readUInt32BE(16),bytes.readUInt32BE(20)],[15360,11520]);console.log(path.basename(file),'15360 × 11520');
     }else assert.ok(fs.readFileSync(file,'utf8').includes('viewBox="0 0 960 720"'))
    }
   }
  }
  await tab(0);
  for(let j=0;j<3;j++){await option(j);assert.equal(await p.locator('#plot [data-pick]').count(),[2,8,72][j])}
  await p.selectOption('#which','71');assert.match(await read('numbers'),/98 · 68 · 30/);
  await tab(1);await p.selectOption('#row','4');await p.selectOption('#phase','32');await p.selectOption('#stride','16');
  await p.click('#next');assert.match(await read('numbers'),/52 equal triples/);
  const clocks=await p.evaluate(()=>{
    let total=0;
    for(const seq of data.scores.rows)for(const a of data.scores.units)for(let b=0;b<33;b++){
     const v=seq.map((_,i)=>seq[(i*a+b)%33]);let t=0;
     for(let i=0;i<33;i++)for(let d=1;d<33;d++)if(v[i]===v[(i+d)%33]&&v[i]===v[(i+2*d)%33])t++;
     if(t!==data.scores.scores[data.scores.rows.indexOf(seq)].T)throw Error('clock');
     total++;
    }return total;
  });
  assert.equal(clocks,5280);
  await tab(2);
  for(const x of ['reset','clock','unit','passive']){
   await p.selectOption('#setting',x);
   assert.equal(await p.locator('#plot [data-pick]').count(),24);
   assert.equal(await p.evaluate(()=>program),x);
  }
  await tab(3);await option(0);
  const cells=await p.evaluate(()=>pairData());
  assert.deepEqual(cells[0].map(a=>a[0]),cells[1].map(a=>a[0]));
  assert.deepEqual(cells[0].map(a=>a[1]),[1,37,1,37]);
  await option(1);assert.equal(await p.evaluate(()=>pairData()[0][1][0]!==pairData()[1][1][0]),true);
  await tab(4);await option(0);assert.match(await read('numbers'),/2 backup bits/);
  await option(1);assert.match(await read('numbers'),/1 backup bit/);
  await p.locator('#plot').press('ArrowLeft');assert.equal(await p.evaluate(()=>yaw),-28);await p.click('#home');
  const costs=await p.evaluate(()=>Array.from({length:34},(_,i)=>{$('len').value=i;timeline();return +$('needed').textContent[0]}));
  assert.deepEqual(costs,Array.from({length:34},(_,i)=>i>=31?0:i>=28?1:i>=23?2:3));
  assert.deepEqual(errors,[]);
  console.log(width,'px. All 5 views, data, 72 points, 5,280 clocks, 4 interventions, 2 calibrations, both quantum policies and 34 prefix lengths passed.');
  await p.close();
 }
 }finally{await browser.close()}
})().catch(e=>{console.error(e);process.exitCode=1})
