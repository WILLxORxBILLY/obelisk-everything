const {chromium}=require('playwright'),assert=require('assert').strict,{pathToFileURL}=require('url');
(async()=>{const b=await chromium.launch({executablePath:'/Applications/Google Chrome.app/Contents/MacOS/Google Chrome'});try{
for (let width of [736,320,1024]){
let p=await b.newPage({viewport:{width,height:1100},colorScheme:width===736?'dark':'light'}),errs=[];p.on('pageerror',e=>errs.push(e.message));await p.goto(pathToFileURL(__dirname+'/preview.html').href);
let f=p.frameLocator("iframe"),get=k=>f.locator("#nr"+k);
await get("oute").waitFor({timeout:5000});await p.waitForTimeout(200);
await get("oute").screenshot({path:'tmp/v'+width+'.png'});
assert.equal(await get('X').textContent(),'+0.50');
for(let [k,y] of [['Plus','+1.00'],['Minus','-1.00']]){await get(k).click();assert.equal(await get('X').textContent(),y);assert.equal(await get('Z').textContent(),'0.00')}
await get('Prob').press('End');assert.equal(await get('Z').textContent(),'+1.00');await get('Twirl').click();await p.waitForTimeout(420);assert.equal(await get('Z').textContent(),'0.00');
assert(await get('oute').evaluate(r=>r.scrollWidth<=r.clientWidth));assert.deepEqual(errs,[]);console.log(width,'passed');await p.close()
}
}finally{await b.close()}})()
