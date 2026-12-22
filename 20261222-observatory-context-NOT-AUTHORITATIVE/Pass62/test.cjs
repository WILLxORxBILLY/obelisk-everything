const fs=require('fs'),{chromium}=require('/Users/will/.codex/visualizations/2026/12/11/01a266ca-f048-7343-bc42-1cba1c37cadf/.preview/node_modules/playwright-core')
const assert=require('node:assert/strict')
const path=require('node:path')
;(async()=>{
assert.equal(process.env.HOME,'/Users/will')
const temp=fs.mkdtempSync('/tmp/obelisk-research-')
const ctx=await chromium.launchPersistentContext(temp,{executablePath:'/Applications/Google Chrome.app/Contents/MacOS/Google Chrome',headless:true,args:['--use-mock-keychain','--password-store=basic','--disable-background-networking','--no-first-run']})
try{
const p=await ctx.newPage(),errors=[]
p.on('pageerror',x=>errors.push(x.message))
await p.goto('file://'+path.resolve('index.html'))
assert.match(await p.locator('article').innerText(),/encounter/)
const keys=await p.evaluate(()=>Object.keys(D))
for(let k of keys){
 await p.evaluate(k=>location.hash='read/'+k,k)
 await p.waitForFunction(k=>document.querySelector('article .over a')?.getAttribute('href')===D[k].file,k,{timeout:2500})
 if(/^S[0-9]+$/.test(k)){
   const ok=await p.evaluate(()=>{let block=document.querySelector('.status').parentNode,inputs=[...block.querySelectorAll('input')],n=Number(location.hash.split('/S')[1]),z=L.records[n-1].repair
   if(!block.querySelector('.status').innerText.includes('Cases'))return false
   inputs.forEach(x=>x.checked=true)
   if(!decodeRows(block,n).includes('Every retained')) return false
   for(let b of inputs.slice(-z.width)){b.checked=false;if(!decodeRows(block,n).includes('Cases'))return false;b.checked=true}
   return true})
   assert(ok,k)
 }
 let missing=await p.evaluate(()=>[...document.querySelectorAll('article a')].map(a=>a.getAttribute('href')||'').filter(a=>a.startsWith('#read/')&&!D[a.slice(6)]))
 if(missing.length)console.log(k,'missing',missing.slice(0,2))
 let bad=await p.locator('.katex-error').allTextContents()
 if(bad.length)console.log(k,bad.length,bad[0].slice(0,100))
}
await p.evaluate(()=>location.hash='desk')
await p.waitForSelector('#filter')
assert.equal(await p.locator('section .hit').count(),62)
await p.fill('#filter','01a29203')
assert.equal(await p.locator('section .hit').count(),1)
await p.locator('section .hit a').first().click()
await p.waitForSelector('article .stack')
assert.match(await p.locator('article').innerText(),/native judgments/i)
await p.locator('.stack input[type=checkbox]').last().check()
assert.match(await p.locator('.status').innerText(),/Every retained/)
await p.locator('.stack input[type=checkbox]').last().uncheck()
assert.match(await p.locator('.status').innerText(),/Cases/)
await p.evaluate(()=>location.hash='session/01a29203/m164')
await p.waitForSelector('.message')
assert.match(await p.locator('article .hit').first().innerText(),/01a29203/)
await p.evaluate(()=>location.hash='lab')
await p.waitForSelector('select');assert.match(await p.locator('section').innerText(),/81 possible/)
await p.locator('select').first().selectOption('?')
assert.match(await p.locator('section').innerText(),/27 possible/)
await p.evaluate(()=>location.hash='session/01a29203')
await p.waitForSelector('.message');assert.match(await p.locator('article').innerText(),/162 inherited/)
await p.evaluate(()=>location.hash='find/otherness')
await p.waitForFunction(()=>document.querySelector('article h1')?.textContent.includes('matching messages'),null,{timeout:20000})
console.log(keys.length,await p.locator('h1').first().innerText(),await p.evaluate(()=>Object.keys(cache).length),errors)
assert(!errors.length)
}finally{await ctx.close();fs.rmSync(temp,{recursive:true,force:true})}
})().catch(e=>{console.error(e);process.exit(1)})
