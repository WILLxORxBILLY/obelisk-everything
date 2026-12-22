const {chromium}=require('playwright'),assert=require('node:assert/strict');
const {pathToFileURL}=require('node:url'),path=require('node:path');
(async()=>{
 const browser=await chromium.launch({channel:'chrome',headless:true});
 try{
  const p=await browser.newPage(), errors=[];
  p.on('pageerror',e=>errors.push(e.message));
  await p.goto(pathToFileURL(path.join(__dirname,'index.html')).href);
  for(let width of [1280,820,390,320]){
   await p.setViewportSize({width,height:980});
   await p.click('#reset');
   assert.equal(await p.locator('#out span').nth(1).textContent(),'ABCD');
   if(process.argv[2])await p.screenshot({path:path.join(process.argv[2],'writer'+width+'.png'),fullPage:true});
   await p.click('#home'); await p.click('#next');await p.click('#prev');
   await p.locator('#tape button').nth(7).click();
   assert.equal(await p.locator('#out span').first().textContent(),'8 / 24');
   await p.selectOption('#menu',{index:1});
   assert(await p.evaluate(()=>document.documentElement.scrollWidth<=innerWidth));
   await p.click('#bits button:nth-child(4)');await p.click('#home');await p.click('#end');
   assert.equal(await p.locator('#out span').nth(1).textContent(),'0');
  }
  console.log('Navigation, inputs, zero and D trials, layout at 320, 390, 820 and 1280 px passed.');
  const n=await p.evaluate(()=>{
   let n=0;
   for(let x=0;x<64;x++)for(let k=0;k<3;k++){
    inputs=x; $('menu').selectedIndex=k;seek(56);
    const z=k===2?x^(x&8?16:0)^(x&32?7:0):x^(x&8?7:0);
    let cells=[...$('out').querySelectorAll('span')].map(s=>s.textContent);
    if(cells[1]!==label(z&15)||cells[2]!==label(z&48))throw Error('end state');
    if(!document.querySelector('#clean strong:last-child').textContent.startsWith(label((x^(x&8?7:0))&15)+' ·')||
       !document.querySelector('#dirty strong:last-child').textContent.startsWith(label(x&15)+' ·'))throw Error('comparison');
    n++;
   }
   return n;
  });
  assert.equal(n,192);assert.deepEqual(errors,[]);
  console.log('All 192 program outputs and both writers checked in Chrome.');
 }finally{await browser.close()}
})().catch(e=>{console.error(e);process.exitCode=1});
