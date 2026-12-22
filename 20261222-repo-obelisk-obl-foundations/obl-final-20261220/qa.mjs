import {chromium} from '/Users/will/.cache/codex-runtimes/codex-primary-runtime/dependencies/node/node_modules/playwright/index.mjs';
import {mkdtempSync,rmSync} from 'node:fs';
import {resolve} from 'node:path';
import {pathToFileURL} from 'node:url';
import assert from 'node:assert/strict';
assert.equal(process.env.HOME,'/Users/will');
const profile=mkdtempSync('/tmp/obl-review-');
let c;
try{
 c=await chromium.launchPersistentContext(profile,{headless:true,executablePath:'/Applications/Google Chrome.app/Contents/MacOS/Google Chrome',args:['--use-mock-keychain','--password-store=basic','--disable-background-networking','--disable-sync','--no-first-run'],viewport:{width:1280,height:800}});
 await c.setOffline(true)
 const p=await c.newPage()
 const errors=[]
 p.on('pageerror',e=>errors.push(String(e)))
 await p.goto(pathToFileURL(resolve('index.html')).href)
 const result=await p.evaluate(()=>{
  const r={future:[],tasks:0,worlds:0,strict:0,losses:0,links:0,sections:sections.length}
  for(let k=0;k<4;k++)r.future.push(future(k))
  future(0)
  for(let i=0;i<96;i++){
   swap(i);r.tasks++
   for(let k=1;k<=4;k++){
    el('capacity').value=k;if(privacyCurve()!==data.frontier[i][k-1])throw Error('wrong capacity')
    r.capacities=(r.capacities||0)+1
   }
   el('capacity').value=2
   for(let j=0;j<8;j++){
    el('world').value=j
    if(task()){
     if(!el('path').textContent.includes('World '+data.public[i].menu[j]+' · answer '+data.public[i].target[j]))throw Error('missing world '+i+'/'+j)
     r.worlds++
    }
   }
   if(data.public[i].best)r.strict++
  }
  swap(63)
  for(let i=1;i<=62;i++)for(let k of [0,1,2,20]){
   el('study').value=i;el('loss').value=k
   let [a,n]=storage()
   if(n!==({0:175,1:124,2:121,20:120})[k])throw Error('wrong recovery count')
   if(i===7&&a!==(k<2?2:5))throw Error('wrong erasure')
   r.losses++
  }
  el('study').value=7;el('loss').value=1;storage()
  const handoffs=[]
  for(let i=0;i<2;i++)for(let k=-1;k<4;k++)for(let j=0;j<4;j++){
   el('ans').value=i;el('label').value=k;el('edge').value=j
   const rows=resume()
   if(rows.length!==(k<0?4:1))throw Error('handoff')
   if(k>=0)handoffs.push([i,k,j,...rows[0]])
  }
  r.handoffs=handoffs
  el('ans').value=1;el('label').value=-1;el('edge').value=0;resume()
  for(let a of all('a[href^="#"]')){if(!el(a.hash.slice(1)))throw Error('missing '+a.hash);r.links++}
  return r
 })
 const answers=JSON.parse((await import('node:fs')).readFileSync('Handoff.json','utf8'))[1]
 const dec=answers.claims.at(-1).witness.decoder
 for(let [z,k,j,o,r,g,w] of result.handoffs){
  const req=[z,k&1,k>>1,...[0,1,2,3].map(i=>+(i===j))]
  const out=dec.find(([a])=>String(a)===String(req))[1]
  assert.equal(out[0],g);assert.equal(out.slice(1).reduce((a,b,i)=>a+(b<<i),0),w)
 }
 result.handoffs=result.handoffs.length
 console.log(result)
 assert.deepEqual(result.future,[2,1,1,0]);assert.equal(result.worlds,568);assert.equal(result.strict,26)
 for(let width of [1280,800,390,360,320]){
  await p.setViewportSize({width,height:840})
  await p.evaluate(()=>new Promise(done=>{window.scrollTo(0,0);requestAnimationFrame(()=>requestAnimationFrame(()=>done()))}))
  const dims=await p.evaluate(()=>[document.body.scrollWidth,document.documentElement.scrollWidth,document.querySelector('.route').scrollWidth,document.querySelector('.route').clientWidth])
  console.log(width,dims)
  assert.deepEqual(dims.slice(0,2),[width,width]);assert.equal(dims[2],dims[3])
  if(width===1280||width===390)await p.screenshot({path:'sample'+width+'.png'})
 }
 await p.locator('#menu').click();await p.locator('nav a[href="#task"]').click()
 await p.locator('button[data-task="85"]').click()
 assert.equal(await p.locator('#which').inputValue(),'85')
 await p.locator('[data-need="2"]').click()
 assert((await p.locator('#outcome').innerText()).startsWith('Only 2'))
 assert.deepEqual(errors,[]);console.log('PASS')
}finally{
 if(c)await c.close()
 rmSync(profile,{recursive:true,force:true})
}
