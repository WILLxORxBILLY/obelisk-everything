const {chromium}=require(process.env.PW_PATH||'playwright'),{pathToFileURL}=require('url'),path=require('path');
(async()=>{
 const b=await chromium.launch({headless:true,executablePath:process.env.CHROMIUM||undefined})
 try {
  const page=await b.newPage({viewport:{width:1536,height:1260},deviceScaleFactor:5});
  await page.goto(pathToFileURL(path.resolve('Strength.html')).href)
  await page.addStyleTag({content:'#proof{display:none!important}'});await page.evaluate(()=>document.fonts.ready)
  await page.locator('#lab').screenshot({path:'plates/Overview-8K.png'})
 } finally {await b.close()}
})().catch(e=>{console.error(e);process.exit(1)})
