const {chromium}=require("playwright"), assert=require("assert").strict,{pathToFileURL}=require("url");
(async()=>{
const b=await chromium.launch({executablePath:'/Applications/Google Chrome.app/Contents/MacOS/Google Chrome'});
try{
for (let w of [1024,736,320]){
let p=await b.newPage({viewport:{width:w,height:1200},colorScheme:w===736?'dark':'light'}),errs=[];
p.on('pageerror',e=>errs.push(e.message));await p.goto(pathToFileURL(__dirname+'/preview.html').href);
let f=p.frameLocator("iframe"),get=k=>f.locator("#oe"+k);
await get("66").waitFor({timeout:5000});await p.waitForTimeout(300)
await get('66').screenshot({path:'tmp/look'+w+'.png'})
assert.equal(await get('Match').textContent(),'Different bits')
assert.equal(await get('66').evaluate(r=>r.scrollWidth<=r.clientWidth),true)
const val=await get('E').textContent();
await get('Turn').click();await get('A').fill('90')
assert.equal(await get('Match').textContent(),'Different bits');assert.equal(await get('E').textContent(),val)
await get('K').click();assert.equal(await get('Match').textContent(),'Same bit')
assert.deepEqual(errs,[]);console.log(w,'passed')
await p.close()
}
}finally{await b.close()}
})()
