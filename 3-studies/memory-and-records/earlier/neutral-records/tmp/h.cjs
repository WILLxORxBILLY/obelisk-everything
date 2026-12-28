const {chromium}=require('playwright'),assert=require('assert').strict,{pathToFileURL}=require('url');
(async()=>{const b=await chromium.launch({executablePath:'/Applications/Google Chrome.app/Contents/MacOS/Google Chrome'});try{
for (let width of [736,320,1024]){
let p=await b.newPage({viewport:{width,height:1100},colorScheme:width===736?'dark':'light'}),errs=[];p.on('pageerror',e=>errs.push(e.message));await p.goto(pathToFileURL(__dirname+'/preview.html').href);
let f=p.frameLocator("iframe"),get=k=>f.locator("#ht"+k);
await get("urn").waitFor({timeout:5000});await p.waitForTimeout(200);
await get("urn").screenshot({path:'tmp/h'+width+'.png'});
await get("go").click();await p.waitForTimeout(1120);assert.equal(await get("deg").textContent(),"180°");await get("slider").press("Home");assert.equal(await get("deg").textContent(),"0°");
assert(await get('urn').evaluate(r=>r.scrollWidth<=r.clientWidth));assert.deepEqual(errs,[]);console.log(width,'passed');await p.close()
}
}finally{await b.close()}})()
