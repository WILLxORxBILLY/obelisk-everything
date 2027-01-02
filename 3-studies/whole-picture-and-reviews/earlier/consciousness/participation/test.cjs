const {chromium}=require('playwright'),assert=require('node:assert/strict'),path=require('node:path');
const {pathToFileURL}=require('node:url');
(async()=>{
const b=await chromium.launch({channel:'chrome',headless:true});
try{
 const p=await b.newPage(),err=[];p.on('pageerror',e=>err.push(e.message));
 await p.goto(pathToFileURL(path.join(__dirname,'index.html')).href);
 for(let width of [320,390,820,1280]){
  await p.setViewportSize({width,height:900});
  for(let mask=0;mask<16;mask++){
   await p.click('#reset');
   for(let i=0;i<4;i++)if(mask>>i&1)await p.locator('#rows button').nth(i).click();
   const a=mask&3,c=mask>>2;
   const hit=a===1||a===2?7:c===1||c===2?12:0;
   assert.equal(await p.innerText('#result'),hit?'First disagreement at turn '+hit+'.':'The visible answers agree.');
   assert(await p.evaluate(()=>document.documentElement.scrollWidth<=innerWidth));
   if(!mask)assert.equal((await p.locator('.v').allTextContents()).join(''),'0000000111110'.repeat(2))
  }
  for(let [s,n] of [['single',1],['pair',2],['all',4],['reset',0]]){
    await p.click('#'+s);assert.equal(await p.locator('.off').count(),n)
  }
 }
 assert.deepEqual(err,[]);console.log('All 16 omission sets and four shortcuts passed at 320, 390, 820 and 1280 px.')
}finally{await b.close()}
})().catch(err=>{console.error(err);process.exitCode=1})
