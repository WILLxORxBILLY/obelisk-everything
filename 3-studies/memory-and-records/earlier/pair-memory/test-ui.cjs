const {chromium}=require(process.env.PW_PATH || '/Users/will/Developer/obelisk/package/viewer/node_modules/playwright');
const {pathToFileURL}=require('url'),path=require('path'),assert=require('assert');
(async()=>{
 const browser=await chromium.launch({headless:true,executablePath:process.env.CHROMIUM||'/Users/will/Library/Caches/ms-playwright/chromium_headless_shell-1243/chrome-headless-shell-mac-arm64/chrome-headless-shell'});
 try {
 const page=await browser.newPage(), errors=[];page.on('pageerror',e=>errors.push(String(e)));
 await page.goto(pathToFileURL(path.resolve(__dirname,'index.html')).href);
 for(const width of [1250,375]){
 await page.setViewportSize({width,height:930});
 assert(await page.evaluate(()=>document.documentElement.scrollWidth<=innerWidth));
 assert.equal(await page.locator('.line').count(),15);
 assert.equal(await page.locator('.bad').count(),3);
 assert.equal(await page.locator('#error').textContent(),'6.67%');
 await page.locator('.line').first().click();
 await page.locator('#signs button').first().click();
 assert.equal(await page.locator('.bad').count(),6);
 await page.locator('#copy').click();assert.equal(await page.locator('.bad').count(),0);
 await page.locator('#bell').click();await page.locator('#reset').click();
 assert.equal(await page.locator('.bad').count(),3);console.log(width,'px controls and sizing passed');
 }
 const result=await page.evaluate(()=>{let min=16,count=0;for(let i=0;i<32768;i++){for(let k=1;k<16;k++)signs[k]=(i>>(k-1))&1?-1:1;const v=triples.filter(neg).length;if(v<min){min=v;count=0}if(v===min)count++}return [min,count]});
 assert.deepEqual(result,[3,640]);assert.deepEqual(errors,[]);console.log('All sign choices verified, min and multiplicity',result)
 } finally {await browser.close()}
})().catch(e=>{console.error(e);process.exitCode=1})
