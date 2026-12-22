const {chromium}=require('playwright'),assert=require('assert').strict,{pathToFileURL}=require('url');
(async()=>{const b=await chromium.launch({executablePath:'/Applications/Google Chrome.app/Contents/MacOS/Google Chrome'});try{
for (let width of [736,320,1024]){
let p=await b.newPage({viewport:{width,height:1100},colorScheme:width===736?'dark':'light'}),errs=[];p.on('pageerror',e=>errs.push(e.message));await p.goto(pathToFileURL(__dirname+'/preview.html').href);
let f=p.frameLocator("iframe"),get=k=>f.locator("#cs"+k);
await get("relay").waitFor({timeout:5000});await p.waitForTimeout(200);
await get("relay").screenshot({path:'tmp/start'+width+'.png'});
for(let k=1;k<10;k++){await get('next').click();assert.equal(await get('num').textContent(),String(k));if(k===5)await get('relay').screenshot({path:'tmp/middle'+width+'.png'});assert(await get('relay').evaluate(r=>r.scrollWidth<=r.clientWidth))}
assert.equal(await get('joint').textContent(),'None');
assert((await f.locator('svg.csfigure').getAttribute('aria-label')).includes('Destination XYZ +0.67  −0.33  +0.67'))
await get('play').click();await p.waitForTimeout(1050);await get("play").click();assert.equal(await get("num").textContent(),"1");
assert.deepEqual(errs,[]);console.log(width,'passed');await p.close()
}
}finally{await b.close()}})()
