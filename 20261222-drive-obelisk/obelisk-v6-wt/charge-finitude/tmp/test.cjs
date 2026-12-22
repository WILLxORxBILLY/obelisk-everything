const {chromium}=require('playwright'),assert=require('assert').strict,{pathToFileURL}=require('url');
(async()=>{const b=await chromium.launch({executablePath:'/Applications/Google Chrome.app/Contents/MacOS/Google Chrome'});try{
for (let width of [736,320,1024]){
let p=await b.newPage({viewport:{width,height:1000},colorScheme:width===736?'dark':'light'}),errs=[];p.on('pageerror',e=>errs.push(e.message));await p.goto(pathToFileURL(__dirname+'/preview.html').href);
let f=p.frameLocator("iframe"),get=k=>f.locator("#c"+k);
await get("census").waitFor({timeout:5000});await p.waitForTimeout(200);
await get('census').screenshot({path:'tmp/p'+width+'.png'});
for(let k=0;k<15;k++){await get("Pair").selectOption({index:k});assert((await get("Hits").textContent()).startsWith("8 of 15"));assert.equal(await f.locator('line[data-tooltip*="Detected"]').count(),8)}
await get("Yaw").press("ArrowRight");assert.equal(await get("Deg").textContent(),"14°");assert(await get("census").evaluate(r=>r.scrollWidth<=r.clientWidth));assert.deepEqual(errs,[]);console.log(width,'passed');await p.close()
}
}finally{await b.close()}})()
