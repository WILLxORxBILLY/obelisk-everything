const {chromium}=require('playwright'),assert=require('node:assert/strict'),path=require('node:path');
const {pathToFileURL}=require('node:url');
(async()=>{
const b=await chromium.launch({channel:'chrome',headless:true});
try{
 const p=await b.newPage(),err=[];p.on('pageerror',e=>err.push(e.message));
 await p.goto(pathToFileURL(path.join(__dirname,'index.html')).href);
 for(let width of [320,390,820,1280]){
  await p.setViewportSize({width,height:940});
  for(const [s,cls] of [['five','yes no'],['nine','no yes'],['all','no no']]){
    await p.click('#'+s);assert.equal((await p.locator('article b').evaluateAll(bs=>bs.map(x=>x.className))).join(' '),cls);
    assert.equal(await p.locator('svg').count(),2);
    assert.equal(await p.locator('tbody tr').count(),10);
    assert(await p.evaluate(()=>document.documentElement.scrollWidth<=innerWidth));
  }
 }
 assert.deepEqual(err,[]);console.log('All three comparison choices and both diagrams passed at 320, 390, 820 and 1280 px.')
}finally{await b.close()}
})().catch(err=>{console.error(err);process.exitCode=1})
