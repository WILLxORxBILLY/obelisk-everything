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
const m=await p.evaluate(()=>{
let n=0,bad=[],links=new Set()
for (let d of data) {
 history.replaceState(null,'','#'+d.id);view()
 for(let a of el('article').querySelectorAll('a[href]')) if(a.protocol==='file:'&&a.pathname!==location.pathname)links.add(decodeURIComponent(a.pathname))
 if(!el('article').innerText.trim()||el('article').querySelectorAll('details').length!==Object.keys(d.code).length)bad.push(d.id);n++
}
return [n,bad,[...links]]})
assert.deepEqual(m[1],[]);let links=m.pop();console.log('checked',links.length,'missing',links.filter(x=>!fs.existsSync(x)).slice(0,25))
for(let [kind,n] of [['Codex',150],['Hermes',4],['Letta',9]]){
 await p.selectOption('#kind',kind)
 assert.equal(await p.locator('nav a').count(),n)
}
await p.setViewportSize({width:390,height:810})
await p.click('button');await p.locator('nav a').first().click()
assert.equal(await p.locator('aside').isVisible(),false)
assert(!errors.length)
console.log('chapters, empty or missing sections, JS errors',m,errors)
}finally{await ctx.close();fs.rmSync(temp,{recursive:true,force:true})}
})().catch(e=>{console.error(e);process.exit(1)})
