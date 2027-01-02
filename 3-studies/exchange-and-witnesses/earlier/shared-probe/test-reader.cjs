const {chromium}=require(process.env.PW_PATH||'/Users/will/Developer/obelisk/package/viewer/node_modules/playwright')
const {pathToFileURL}=require('url'),path=require('path'),assert=require('assert')
;(async()=>{
const b=await chromium.launch({headless:true,executablePath:process.env.CHROMIUM||'/Users/will/Library/Caches/ms-playwright/chromium_headless_shell-1243/chrome-headless-shell-mac-arm64/chrome-headless-shell'})
try{
const page=await b.newPage({viewport:{width:1270,height:930}})
page.on('pageerror',e=>{throw e})
await page.goto(pathToFileURL(path.resolve(__dirname,'index.html')).href)
await page.waitForSelector('.board',{timeout:5000})
for (const width of [1270,375]){
 await page.setViewportSize({width,height:930})
 assert(await page.evaluate(()=>document.documentElement.scrollWidth<=innerWidth))
 if(process.env.SNAP)await page.screenshot({path:process.env.SNAP+'/preview-'+width+'.png'})
 console.log('Width',width,'passed')
}
await page.setViewportSize({width:1270,height:930})
for(let i=0;i<12;i++){
 await page.locator('.matrix button').nth(i).click()
 assert.deepEqual(await page.locator('.rate strong').allTextContents(),['40%','40%','40%'])
 assert.deepEqual(await page.locator('.board h3').allTextContents(),[5,1,0].map(n=>n+' of 5 probes match'))
 assert.equal(await page.locator('button[aria-pressed=true]').count(),2)
 await page.locator('#toggle').click()
 const t=await page.locator('.outputs').allTextContents()
 assert.equal(new Set(t).size,1)
 await page.locator('#toggle').click()
}
console.log('All 12 histograms and source counts passed')
}finally{await b.close()}
})().catch(e=>{console.error(e);process.exitCode=1})
