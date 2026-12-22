const { chromium } = require('playwright');
const {pathToFileURL}=require('url');
const assert=require('assert');
(async()=>{
 const b=await chromium.launch({executablePath:'/Applications/Google Chrome.app/Contents/MacOS/Google Chrome',headless:true});
 try{
 let p=await b.newPage(),errors=[];p.on('pageerror',e=>errors.push(e.message));
 await p.goto(pathToFileURL(process.cwd()+'/Index.html').href);
 for (let width of [1300,390]){
 await p.setViewportSize({width,height:870});
 assert.equal(await p.locator('article').count(),38);
 assert(await p.evaluate(()=>document.documentElement.scrollWidth<=innerWidth));
 for(let [i,k] of [11,3,3,7].entries()){
 await p.locator('#preset button').nth(i).click();assert.equal(await p.locator('#stats b').last().textContent(),String(k))
 }
 await p.locator('#q').fill('Petersen');assert.equal(await p.locator('article').count(),1);await p.locator('#q').fill('');
 await p.selectOption('#topic','Exchange');assert(await p.locator('article').count()>=5);await p.selectOption('#topic','');
 console.log('Passed width',width,'presets, filtering, no overflow, register');
 }
 let valid=await p.evaluate(()=>{let n=0;for(let i=0;i<128;i++){
 menu=new Set([...Array(7)].map((_,k)=>k+1).filter((_,k)=>i>>k&1));render();
 if([...menu].reduce((a,b)=>a|b,0)!=7){if($('stats').querySelector('b'))throw Error('Missing coverage');continue}
 let [h,z,w,k]=[...$('stats').querySelectorAll('b')].map(a=>Number(a.textContent));if(h+z!=3||w<2||w>2*h||k!=2*w-1)throw Error('price');n++}return n});
 assert.equal(valid,109);assert(!errors.length);console.log('128 configurations,',valid,'covering menus, 0 page errors')
 }finally{await b.close()}
})().catch(e=>{console.error(e);process.exit(1)})
