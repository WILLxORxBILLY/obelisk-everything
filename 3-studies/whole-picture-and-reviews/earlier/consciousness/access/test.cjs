const {chromium}=require('playwright'),assert=require('node:assert/strict'),path=require('node:path');
const {pathToFileURL}=require('node:url');
(async()=>{
 const b=await chromium.launch({channel:'chrome',headless:true});
 try{
  const p=await b.newPage(),err=[];p.on('pageerror',e=>err.push(e.message));
  await p.goto(pathToFileURL(path.join(__dirname,'index.html')).href);
  const col=async i=>(await p.locator('tbody td:nth-child('+i+')').allTextContents()).join('');
  for(let width of [320,390,820,1280]){
   await p.setViewportSize({width,height:910});
   for(let [mode,l,r] of [['normal','BBCC','CACA'],['extra','BCCB','CACA'],['order','BBAA','CAAC']]){
    await p.click('[data-mode="'+mode+'"]');
    assert.equal(await col(3),l);assert.equal(await col(5),r);
    assert(await p.evaluate(()=>document.documentElement.scrollWidth<=innerWidth));
   }
   await p.click('#next');
   assert.deepEqual((await p.locator('tbody td:nth-child(4)').allTextContents()).map(x=>x.includes('A')),[false,true,true,false]);
   await p.click('#prev');await p.locator('#slider').press('Home');await p.locator('#timeline button').nth(7).click();
   assert.equal(await col(3),'KKBB');await p.click('#next');assert.equal(await col(6),'00001010');
   await p.click('#jump');assert.equal(await col(5),'CAAC');
  }
  assert.deepEqual(err,[]);console.log('All three modes and rounds 7, 8, 18, 19 passed at widths 320, 390, 820 and 1280.')
 }finally{await b.close()}
})().catch(err=>{console.error(err);process.exitCode=1})
