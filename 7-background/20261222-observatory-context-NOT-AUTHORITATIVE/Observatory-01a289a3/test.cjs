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
 let missing=await p.evaluate(()=>[...document.querySelectorAll('article a')].map(a=>a.getAttribute('href')||'').filter(a=>a.startsWith('#read/')&&!D[a.slice(6)]))
 if(missing.length)console.log(k,'missing',missing.slice(0,2))
 let bad=await p.locator('.katex-error').allTextContents()
 if(bad.length)console.log(k,bad.length,bad[0].slice(0,100))
}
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
