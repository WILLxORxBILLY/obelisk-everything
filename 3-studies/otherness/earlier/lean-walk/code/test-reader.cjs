const {chromium}=require(process.env.PW_PATH||'/Users/will/Developer/obelisk/package/viewer/node_modules/playwright')
const {pathToFileURL}=require('url'),path=require('path'),assert=require('assert')
;(async()=>{
const browser=await chromium.launch({headless:true,executablePath:process.env.CHROMIUM||'/Users/will/Library/Caches/ms-playwright/chromium_headless_shell-1243/chrome-headless-shell-mac-arm64/chrome-headless-shell'})
try{
const page=await browser.newPage({viewport:{width:1350,height:960}})
page.on('pageerror',e=>{throw e})
await page.goto(pathToFileURL(path.resolve(__dirname,'../index.html')).href)
await page.waitForSelector('details[open]',{timeout:7000})
assert((await page.locator('details[open] summary').innerText()).includes('Anon.Population.criterion'))
for (const width of [1350,390]){
 await page.setViewportSize({width,height:960})
 assert(await page.evaluate(()=>document.documentElement.scrollWidth<=innerWidth))
 if (process.env.SNAP)await page.screenshot({path:process.env.SNAP+'/'+width+'.png'})
 console.log('No horizontal overflow at',width)
}
await page.getByRole('button',{name:/Failed deletions/}).click()
assert.equal(await page.locator('details').count(),7)
await page.getByRole('button',{name:/Five inputs/}).click()
assert.equal(await page.locator('details').count(),5)
await page.getByRole('button',{name:/Removed negatives/}).click()
assert.equal(await page.locator('details').count(),11)
await page.locator('#q').fill('0 ∉ A')
assert.equal(await page.locator('details').count(),2)
await page.getByRole('button',{name:/External inputs/}).click()
assert.equal(await page.locator('#count').innerText(),'82 ENTRIES')
await page.locator('#next').click()
assert.equal(await page.locator('#page').innerText(),'Page 2 of 4')
await page.getByRole('button',{name:/Trust checks/}).click()
assert.equal(await page.locator('details').count(),5)
for(const [v,s] of [[-100,'0.501302'],[0,'0.500000'],[50,'0.500868'],[100,'0.501302']]){
 await page.locator('#angle').evaluate((e,v)=>{e.value=v;e.dispatchEvent(new Event('input'))},v)
 const r=await page.locator('#rates').innerText()
 assert(r.endsWith(s),r)
}
console.log('PASS search, filters, pagination, angle display and criterion')
} finally {await browser.close()}
})().catch(e=>{console.error(e);process.exitCode=1})
