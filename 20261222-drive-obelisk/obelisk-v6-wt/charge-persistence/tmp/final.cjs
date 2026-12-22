const {chromium}=require('playwright'),assert=require('assert').strict,{pathToFileURL}=require('url');
(async()=>{let b=await chromium.launch({executablePath:'/Applications/Google Chrome.app/Contents/MacOS/Google Chrome'});try{
for (let width of [1100,320,736]){
let p=await b.newPage({viewport:{width,height:1000},deviceScaleFactor:width===1100?4:1}),errs=[];p.on('pageerror',e=>errs.push(e.message));await p.goto(pathToFileURL(process.cwd()+'/turns.html').href);
assert.equal(await p.locator('#m b').first().textContent(),'60.00%');
if(width===1100) await p.locator('main').screenshot({path:'joint-4x.png'});
await p.click('#fresh');await p.click('#back');assert.equal(await p.locator('#m b').first().textContent(),'42.00%');
for(let i=0;i<5;i++)await p.click('#next');
assert.equal(await p.locator('#m b').first().textContent(),'33.33%');await p.click('#keep');assert.equal(await p.locator('#m b').first().textContent(),'60.00%');
assert(await p.evaluate(()=>document.documentElement.scrollWidth<=innerWidth));assert.deepEqual(errs,[]);console.log(width,'passed');await p.close()
}
}finally{await b.close()}})()
