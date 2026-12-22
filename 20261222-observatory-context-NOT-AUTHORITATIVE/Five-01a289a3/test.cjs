const {chromium}=require(process.env.HOME+'/.cache/codex-runtimes/codex-primary-runtime/dependencies/node/node_modules/playwright'),assert=require('node:assert/strict')
;(async()=>{const browser=await chromium.launch({channel:'chrome',headless:true})
try{
for(let width of [1280,390]){
 const p=await browser.newPage({viewport:{width,height:870}}),err=[]
 p.on('pageerror',e=>err.push(e.message))
 await p.goto('file://'+process.cwd()+'/Reader.html')
 const q=s=>p.locator(s),check=async()=>assert(await p.evaluate(()=>document.documentElement.scrollWidth<=innerWidth+1))
 await check()
 await p.screenshot({path:'review-'+width+'.png'})
 await q('nav [data-page=lab]').click()
 assert((await q('#stats').textContent()).includes('2,183,441'))
 await q('#T').fill('20');assert((await q('#stats').textContent()).includes('3,219,740,635'))
 await q('#gate').selectOption('1111');await q('#T').fill('8');assert((await q('#stats').textContent()).includes('2,048'))
 await check()
 await q('#lab [data-doc=Copy]').click();assert((await q('#book').innerText()).includes('286'))
 await check()
 for(const b of await q('#books button').all()){await b.click();assert((await q('#book').innerText()).length>1200);await check()}
 await q('nav [data-page=ledger]').click()
 assert.equal(await q('.entry').count(),243)
 for(let [k,n] of Object.entries({X:38,J:64,O:59,B:13,C:33,P:36})){
  await q('#which').selectOption(k);assert.equal(await q('.entry').count(),n)
  let id=k+String(n).padStart(3,'0')
  await q('#'+id+' > summary').click();await q('#'+id+' details summary').click()
  await q("#"+id+" pre").first().waitFor({state:"attached",timeout:3500});await check()
 }
 await q('#clear').click();await q('#search').fill('common quadratic quotient');assert(await q('#X038').count())
 await q('nav [data-page=report]').click()
 await q('#report a[href="#X012"]').first().click();assert(await q('#X012').evaluate(e=>e.open))
 assert.deepEqual(err,[]);console.log(width,'all tabs, all 14 readings, 243 entries, last messages, chart, search, links passed')
 await p.close()
}
}finally{await browser.close()}})().catch(e=>{console.error(e);process.exit(1)})
