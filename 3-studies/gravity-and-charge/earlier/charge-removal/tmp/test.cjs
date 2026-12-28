const {chromium}=require('playwright'),assert=require('assert').strict,{pathToFileURL}=require('url');
(async()=>{const b=await chromium.launch({executablePath:'/Applications/Google Chrome.app/Contents/MacOS/Google Chrome'});try{
for (let width of [736,320,1024]){
let p=await b.newPage({viewport:{width,height:1100},colorScheme:width===736?'dark':'light'}),errs=[];p.on('pageerror',e=>errs.push(e.message));await p.goto(pathToFileURL(__dirname+'/preview.html').href);
let f=p.frameLocator("iframe"),get=k=>f.locator("#br"+k);
await get("flow").waitFor({timeout:5000});await p.waitForTimeout(200);
await get("flow").screenshot({path:'tmp/v'+width+'.png'});
assert.equal(await get("dist").textContent(),"0.500");await get("which").click();await p.waitForTimeout(480);assert.equal(await get("dist").textContent(),"0.000");await get("only").click();await p.waitForTimeout(480);assert.equal(await get("mean").textContent(),"+1.00");await get("u").press("End");assert.equal(await get("dist").textContent(),"0.000");
assert(await get('flow').evaluate(r=>r.scrollWidth<=r.clientWidth));assert.deepEqual(errs,[]);console.log(width,'passed');await p.close()
}
}finally{await b.close()}})()
