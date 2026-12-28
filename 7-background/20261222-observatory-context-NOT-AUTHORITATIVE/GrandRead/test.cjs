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
const m=await p.evaluate(async()=>{
let n=0,bad=[],links=new Set()
for (let d of data) {
 history.replaceState(null,'','#'+d.id);view()
 for(let a of el('article').querySelectorAll('a[href]')) if(a.protocol==='file:'&&a.pathname!==location.pathname)links.add(decodeURIComponent(a.pathname))
 if(!el('article').innerText.trim()||el('article .katex-error')||d.raw&&(await loadTexts(d)).length!==d.count)bad.push(d.id);n++
}
return [n,bad,[...links]]})
console.log(m[1]);assert.deepEqual(m[1],[])
await p.evaluate(()=>{location.hash='Return'})
await p.waitForSelector('#chords')
assert.equal(await p.locator('#matches button').count(),8)
let results=[]
for(let k=0;k<8;k++){
 await p.locator('#matches button').nth(k).click()
 results.push([await p.innerText('#powers'),await p.innerText('#triads')])
}
assert.equal(new Set(results.map(x=>x[0])).size,3)
assert.equal(new Set(results.map(x=>x[1])).size,8)
await p.evaluate(()=>{location.hash='Downloads'})
await p.waitForSelector('#seq')
await p.selectOption('#seq',{index:1})
await p.locator('#step').focus()
await p.keyboard.press('End')
assert((await p.innerText('article output')).includes('474 of 474'))
await p.selectOption('#seq',{index:0})
await p.locator('#step').focus()
await p.keyboard.press('End')
assert((await p.innerText('article output')).includes('96 of 96'))
await p.evaluate(()=>{location.hash='Duties'})
await p.waitForSelector('#permission')
assert((await p.innerText('#answer')).includes('Return by 7'))
await p.selectOption('#permission',{index:1})
assert((await p.innerText('#answer')).includes('Return by 6'))
await p.selectOption('#permission',{index:2})
assert((await p.innerText('#answer')).includes('distinguishing'))
await p.evaluate(()=>{location.hash='Inquiry'})
await p.waitForSelector('#world')
for(let g=0;g<3;g++)for(let w=0;w<8;w++){await p.selectOption('#world',{index:w});await p.selectOption('#promise',{index:g})}
await p.evaluate(()=>{location.hash='5'})
await p.locator('summary').first().click()
await p.waitForFunction(()=>document.querySelector('article select').options.length===426)
;let links=m.pop();console.log('checked',links.length,'missing',links.filter(x=>!fs.existsSync(x)).slice(0,25))
if(!process.env.PREVIEW)for(let [kind,n] of [['Codex',150],['Hermes',4],['Letta',24],['Downloads',48]]){
 await p.selectOption('#kind',kind)
 assert.equal(await p.locator('nav a').count(),n)
}
await p.setViewportSize({width:390,height:810})
await p.click('button');await p.locator('nav a').first().click()
await p.locator('aside').waitFor({state:'hidden',timeout:5000});assert.equal(await p.locator('aside').isVisible(),false)
assert(!errors.length)
console.log('chapters, empty or missing sections, JS errors',m,errors)
}finally{await ctx.close();fs.rmSync(temp,{recursive:true,force:true})}
})().catch(e=>{console.error(e);process.exit(1)})
