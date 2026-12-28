const {chromium}=require('playwright'), assert=require('node:assert/strict');
const {pathToFileURL}=require('node:url'),path=require('node:path');
(async()=>{
  let browser=await chromium.launch({channel:'chrome',headless:true});
  try{
    let p=await browser.newPage(),errors=[];
    p.on('pageerror',e=>errors.push(e.message));
    await p.goto(pathToFileURL(path.join(__dirname,'index.html')).href);
    for(let width of [1240,820,390,320]){
      await p.setViewportSize({width,height:910});
      await p.waitForTimeout(160);
      if(process.argv[2])await p.screenshot({path:path.join(process.argv[2],'crit-'+width+'.png')});
      assert(await p.evaluate(()=>document.documentElement.scrollWidth<=window.innerWidth));
    }
    console.log('No horizontal overflow at 1240, 820, 390 or 320 pixels');
    await p.setViewportSize({width:1240,height:910});
    const supports={4:[11,16],6:[22,57,64],8:[37,163,247,256],10:[56,386,848,1013,1024],12:[79,794,2510,3797,4083,4096]};
    for(let [key,sizes] of Object.entries(supports)){
      await p.selectOption('#n',key);
      let N=2**Number(key);
      for(let [b,t] of sizes.entries()){
        await p.locator('#budgets button').nth(b).click();
        assert.equal(await p.innerText('#xhead'),t+' of '+N);
        assert.equal(await p.innerText('#bits'),Math.ceil(Math.log2(t))+' bits');
        assert.equal(await p.innerText('#whead'),sizes[Math.min(2*b+1,sizes.length-1)]+' of '+N);
        assert.equal(await p.locator('.track b').last().innerText(),String(t));
        await p.click('#ws',{position:{x:2,y:2}});
        assert((await p.innerText('#details')).includes('Compare'));
      }
      await p.click('#all');
      assert.equal(await p.innerText('#xhead'),N+' of '+N);
      await p.click('#first');
      assert.equal(await p.innerText('#xhead'),sizes[Math.ceil(key/4)-1]+' of '+N);
    }
    assert.deepEqual(errors,[]);
    console.log('All 20 budget settings, counts, differences, final record widths, controls and witness clicks passed.');
  } finally {await browser.close()}
})().catch(err=>{console.error(err);process.exitCode=1});
