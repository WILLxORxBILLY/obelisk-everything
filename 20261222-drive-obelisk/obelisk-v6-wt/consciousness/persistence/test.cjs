const {chromium}=require('playwright'),assert=require('node:assert/strict');
const {pathToFileURL}=require('node:url'),path=require('node:path');
(async()=>{
 const browser=await chromium.launch({channel:'chrome',headless:true});
 try{
  const p=await browser.newPage(), errors=[];p.on('pageerror',e=>errors.push(e.message));
  await p.goto(pathToFileURL(path.join(__dirname,'index.html')).href);
  for(let width of [1280,820,390,320]){
   await p.setViewportSize({width,height:950});
   if(process.argv[2])await p.screenshot({path:path.join(process.argv[2],'past'+width+'.png'),fullPage:true});
   assert(await p.evaluate(()=>document.documentElement.scrollWidth<=innerWidth));
  }
  console.log('Layout passed at 320, 390, 820 and 1280 px.');
  const totals=await p.evaluate(()=>{
    let count=0;
    if(label(0)!=='0'||label(9)!=='A+D'||label(15)!=='A+B+C+D')throw Error('labels');
    for(const state of $('states').children)for(const probe of $('probes').children){
      state.click();probe.click();
      const readings=[...document.querySelectorAll('.case b')].map(b=>Number(b.textContent));
      if(!y&&readings.length!==1)throw Error('zero');
      if(y&&((readings[0]!==readings[1])!==!!(q&32)))throw Error('comparison');
      if(y&&q===39&&String(readings)!=='0,1')throw Error('old');
      count++;
    }
    for(const b of $('axes').children){
      b.click();const n=document.querySelectorAll('circle[fill="#ae512b"]').length;
      if(n!==([7,8].includes(op)?4:2))throw Error('ports');
    }
    return [paths.size,count,$('axes').children.length];
  });
  assert.deepEqual(totals,[31,128,9]);assert.deepEqual(errors,[]);
  console.log('All 31 records, 128 state and probe choices, 9 port displays passed in Chrome.');
 }finally{await browser.close()}
})().catch(e=>{console.error(e);process.exitCode=1});
