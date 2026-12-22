const {chromium}=require("playwright"),assert=require("assert").strict, path=require("path"),{pathToFileURL}=require("url");
(async()=>{
 const browser=await chromium.launch({executablePath:'/Applications/Google Chrome.app/Contents/MacOS/Google Chrome',headless:true});
 try{
 for(const width of [1024,740,320]){
 let page=await browser.newPage({viewport:{width,height:1400},colorScheme:width===740?'dark':'light'});let errors=[];
 page.on('pageerror',e=>errors.push(e.message));
 await page.goto(pathToFileURL(path.join(__dirname,"view.html")).href);
 let f=page.frameLocator('iframe');await f.locator('#gcRank').waitFor({timeout:5000});await page.waitForTimeout(320);
 let text=sel=>f.locator('#gc'+sel).textContent();
 console.log(width,await text('Rank'),await text('Totals'),await text('Verdict'),errors)
 await f.locator('#gc5').screenshot({path:'tmp/ss'+width+'.png'});
 assert.equal(await text('Rank'),'Rank 9 of 9');assert.equal(await text('Verdict'),'Different bits')
 assert.equal(await f.locator('#gc5').evaluate(r=>r.scrollWidth<=r.clientWidth),true)
 const val=[0,2,2,3,2,4,4,5,2,4,4,5,4,6,6,7,2,4,4,5,4,6,6,7,4,6,6,7,6,8,8,9]
 const ranks=await f.locator('#gcChoice').evaluate(root=>Array.from({length:32},(_,m)=>{
   [...root.querySelectorAll('input')].forEach((b,i)=>{if(b.checked!==!!(m&(1<<i)))b.click()})
   return Number(document.getElementById('gcRank').textContent.split(' ')[1])
 }));assert.deepEqual(val,ranks)
 await f.locator('#gcDither').click();assert.equal(await text('Totals'),'P 100.0% · Q 62.5%')
 await f.locator('#gcN').fill('1');assert.equal(await text('Totals'),'P 62.5% · Q 52.5%')
 await f.locator('#gc5').screenshot({path:'tmp/dr'+width+'.png'})
 await f.locator('#gcDither').click()
 await f.locator('#gcExtra').click();assert.equal(await text('Verdict'),'Same bit')
 await f.locator('#gcN').fill('8');assert.equal(await text('Totals'),'P 1.20 · Q 1.20')
 await f.locator('#gcTurn').click();await f.locator('#gcFront').click();
 assert.deepEqual(errors,[]);await page.close()
 }
 }finally{await browser.close()}
})()
