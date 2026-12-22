const { chromium } = require("playwright");
const {pathToFileURL}=require('node:url');
const path=require("node:path");
const assert=require('node:assert/strict');
(async()=>{
 const browser=await chromium.launch({headless:true,channel:process.env.TEST_CHANNEL || 'chrome'});
 try {
  const page=await browser.newPage({viewport:{width:1250,height:870}});
  const errors=[];
  page.on('pageerror',e=>errors.push(String(e)));
  await page.goto(pathToFileURL(path.join(__dirname,'index.html')).href);
  assert.deepEqual(await page.locator('.read').allTextContents(),['100 → 001','100 → 100']);
  for (const width of [1250,850,390,320]){
    await page.setViewportSize({width,height:875});
    await page.waitForTimeout(180); if (process.argv[2]) await page.screenshot({path:path.resolve(process.argv[2],'view-'+width+'.png')});
    assert(await page.evaluate(()=>document.documentElement.scrollWidth<=window.innerWidth));
    assert.equal(await page.locator('#matrix button').count(),56);
    assert.equal(await page.locator('#matrix .out').count(),28);
  }
  console.log('No page overflow at 1250, 850, 390, 320 pixels.');
  for (const n of [5,8,13]){
    await page.locator('[data-n="'+n+'"]').click();
    const check=await page.evaluate((n)=>{
     let found=new Map();
     for(let b of document.querySelectorAll('#matrix button')){
      let [g,r]=b.dataset.id.split('-').map(Number);
      b.click();
      let path=document.querySelector('#case code').textContent.split(' → ');
      if (path.length!==n+1||path.at(-1)!==b.textContent)throw Error('Path mismatch');
      let key=n===5?path.join(''):n===8?path[0]+path.at(-1):path[0]!==path.at(-1);
      let status=b.classList.contains('out');
      if(found.has(key)&&found.get(key)!==status)throw Error('Record fails');
      found.set(key,status);
     }
     return found.size;
    },n);
    assert.equal(check,({5:50,8:37,13:2})[n]);
    for (let x=0;x<16;x++){
      await page.selectOption('#input',String(x));
      assert.equal(await page.locator('.trace button').count(),2*(n+1));
      if(n===13){
        for(const id of ['#left','#right']){
          const [a,b]=(await page.locator(id+' .read').innerText()).split(' → ');
          const tag=await page.locator(id+' .verdict').innerText();
          assert.equal(a===b,tag==='Reproducible inside');
        }
      }
    }
  }
  await page.click('#reset');
  await page.locator('#left .trace button').nth(12).click();
  assert.equal(await page.locator('#turn').innerText(),'Turn 12 of 13');
  await page.click('#play');
  await page.waitForFunction(()=>document.querySelector('#turn').textContent==='Turn 13 of 13');
  for(const x of Array.from({length:16},(_,x)=>x)){
    await page.selectOption('#input', String(x));
    for (const button of ['flip','cut','flip','cut']){
      await page.click('#'+button);
      const ok=await page.evaluate(()=>{
         let flip=Number(document.querySelector('#flip').getAttribute('aria-pressed')==='true');
         let cut=document.querySelector('#cut').getAttribute('aria-pressed')==='true';
         return Array.from(document.querySelectorAll('#meterRows tr')).every((tr,i)=>{
           const [r,w,m,o]=Array.from(tr.querySelectorAll('td')).map(t=>t.textContent);
           const inside=document.querySelectorAll('.verdict')[i].textContent==='Reproducible inside';
           return r===document.querySelectorAll('.read')[i].textContent.slice(0,3) && +w===Number(!inside) && +m===(+w^flip) && +o===(cut?0:+m);
         });
      });
      assert(ok);
    }
  }
  await page.click('#original');
  assert.equal(await page.locator('#input').inputValue(),'9');
  assert.deepEqual(errors,[]);
  console.log('Passed all 128 memory interventions across the two displayed systems.');
  console.log("All 168 table entries, 48 program/input settings, reset, step and playback passed.");
 } finally {await browser.close()}
})().catch(e=>{console.error(e);process.exitCode=1});
