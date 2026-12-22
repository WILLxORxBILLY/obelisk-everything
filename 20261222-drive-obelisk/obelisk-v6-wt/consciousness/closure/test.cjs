const {chromium}=require('playwright'),assert=require('node:assert/strict'),path=require('node:path');
const {pathToFileURL}=require('node:url');
(async()=>{
const b=await chromium.launch({channel:'chrome',headless:true});
try{
 const p=await b.newPage(),err=[];p.on('pageerror',e=>err.push(e.message));
 await p.goto(pathToFileURL(path.join(__dirname,'index.html')).href);
 for(let width of [320,390,820,1280]){
  await p.setViewportSize({width,height:950});
  await p.click('#reset');
  assert.equal((await p.locator('.bit').allTextContents()).join(''),'00000001011111111010'.repeat(4));
  for(let i=0;i<4;i++){
   await p.locator('nav button').nth(i).click();
   assert.equal(await p.innerText('#x'),i>>1?'Ad':'A');
   assert.equal(await p.innerText('#y'),i%2?'Bd':'B');
  }
  await p.click('#step');assert.equal(await p.innerText('#x'),'ACd');
  await p.locator('#grid button').nth(8).click();assert.equal(await p.innerText('#x'),'D');
  for(const m of ['0','1','2']){
   await p.selectOption('#mode',m);
   if(m!='2')assert.equal(await p.innerText('#status'),'2 distinct records. First difference at turn 8.');
   await p.check('#seen');assert.match(await p.innerText('#status'),/^4 distinct/);
   assert(await p.evaluate(()=>document.documentElement.scrollWidth<=innerWidth));
   await p.uncheck('#seen');
  }
 }
 assert.deepEqual(err,[]);console.log('All four initial bit pairs, signal cuts, e marks, time selection and reset passed at 320, 390, 820 and 1280 px.')
}finally{await b.close()}
})().catch(err=>{console.error(err);process.exitCode=1})
