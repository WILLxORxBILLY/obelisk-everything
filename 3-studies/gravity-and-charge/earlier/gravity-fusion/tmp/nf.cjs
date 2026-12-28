const {chromium}=require("playwright"), assert=require("assert").strict,{pathToFileURL}=require("url");
(async()=>{
const b=await chromium.launch({executablePath:'/Applications/Google Chrome.app/Contents/MacOS/Google Chrome'});
try{
for (let w of [1024,736,320]){
let p=await b.newPage({viewport:{width:w,height:1200},colorScheme:w===736?'dark':'light'}),errs=[];
p.on('pageerror',e=>errs.push(e.message));await p.goto(pathToFileURL(__dirname+'/nf.html').href);
let f=p.frameLocator("iframe"),get=k=>f.locator("#nf"+k);
await get("4").waitFor({timeout:5000});await p.waitForTimeout(300)
await get('4').screenshot({path:'tmp/fusion'+w+'.png'})
assert.equal(await get('second').textContent(),'4');await get('shared').click();await get('rot').click()
assert.equal(await get('second').textContent(),'2');assert.equal(await get('4').evaluate(r=>r.scrollWidth<=r.clientWidth),true)
assert.deepEqual(errs,[]);console.log(w,'passed')
await p.close()
}
}finally{await b.close()}
})()
