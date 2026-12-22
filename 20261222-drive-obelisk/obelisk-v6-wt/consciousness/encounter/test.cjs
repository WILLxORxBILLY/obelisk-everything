const {chromium}=require('playwright'),assert=require('node:assert/strict'),path=require('node:path');
const {pathToFileURL}=require('node:url');
(async()=>{
 const b=await chromium.launch({channel:'chrome',headless:true});
 try{
 const p=await b.newPage(),err=[];p.on('pageerror',e=>err.push(e.message));
 await p.goto(pathToFileURL(path.join(__dirname,'index.html')).href);
 for(let width of [1280,820,390,320]){
  await p.setViewportSize({width,height:950});
  for(const [i,count,hits,amb] of [[0,3,true,0],[1,3,false,8],[2,6,true,15],[3,9,true,15],[4,10,true,0]]){
    await p.locator('#presets button').nth(i).click();
    assert.equal(await p.innerText('#count'),count+' / 15');
    assert.equal(await p.innerText('#stat').then(s=>s.split(' · ')[1]),amb+' ambiguous');
    assert.equal((await p.innerText('#impact')).startsWith('First'),hits);
    assert(await p.evaluate(()=>document.documentElement.scrollWidth<=innerWidth));
    if(process.argv[2] && (i===3||i===0))await p.screenshot({path:path.join(process.argv[2],'view'+i+'-'+width+'.png'),fullPage:true});
  }
 }
 await p.click('#clear');for(const i of [3,4,3])await p.locator('#add button').nth(i).click();
 assert.equal(await p.innerText('#zero'),'0111');assert.equal(await p.innerText('#one'),'0110');
 await p.click('#home');await p.click('#next');await p.click('#end');await p.click('#back');
 assert.equal(await p.innerText('#count'),'2 / 15');
 assert.deepEqual(err,[]);console.log('All five presets at 1280, 820, 390 and 320 px passed. Button playback and manual K e K matched both expected strings.');
 }finally{await b.close()}
})().catch(err=>{console.error(err);process.exitCode=1})
