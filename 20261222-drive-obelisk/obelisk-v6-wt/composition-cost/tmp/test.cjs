const {chromium}=require('playwright'),assert=require('assert').strict,{pathToFileURL}=require('url');
(async()=>{const b=await chromium.launch({executablePath:'/Applications/Google Chrome.app/Contents/MacOS/Google Chrome'});try{
for (let width of [736,320,1024]){
let p=await b.newPage({viewport:{width,height:1100},colorScheme:width===736?'dark':'light'}),errs=[];p.on('pageerror',e=>errs.push(e.message));await p.goto(pathToFileURL(__dirname+'/preview.html').href);
let f=p.frameLocator("iframe"),get=k=>f.locator("#cc"+k);
await get("ube").waitFor({timeout:5000});await p.waitForTimeout(200);
for(let k=0;k<6;k++){if(k)await get('next').click();assert.equal(await get('fid').textContent(),['50%','25%','12.5%','25%','50%','100%'][k]);if(k===5||k===3)await get('ube').screenshot({path:'tmp/p'+k+'w'+width+'.png'});assert(await get('ube').evaluate(r=>r.scrollWidth<=r.clientWidth))}
await get('go').click();await p.waitForTimeout(1080);await get('go').click();assert.equal(await get("num").textContent(),'1');
assert.deepEqual(errs,[]);console.log(width,'passed');await p.close()
}
}finally{await b.close()}})()
