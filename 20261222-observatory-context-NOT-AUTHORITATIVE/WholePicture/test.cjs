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
if(errors.length)throw Error(JSON.stringify(errors))
await p.setViewportSize({width:1260,height:890})
await p.screenshot({path:'preview.png'})
const sizes=[1280,390]
for(const width of sizes){
 await p.setViewportSize({width,height:900})
 const r=await p.evaluate(()=>{
  let report=[],external=new Set(),bad=[]
  for(let [id,title] of items){
   render(id)
   for(let a of el('essay').querySelectorAll('a[href]')){
    if(a.protocol==='file:'&&a.pathname!==location.pathname)external.add(decodeURIComponent(a.pathname))
    if(a.hash&&a.pathname===location.pathname&&!items.some(x=>'#'+x[0]===a.hash))bad.push(a.href)
   }
   let nodes=document.querySelectorAll('.notes')
   report.push([id,el('essay').innerText.length,document.documentElement.scrollWidth,nodes.length])
  }
  return [report,[...external],bad]
 })
 console.log(width,r[0])
 let missing=r[1].filter(x=>!fs.existsSync(x))
 console.log({missing,bad:r[2]})
 assert.deepEqual(missing,[]);assert.deepEqual(r[2],[])
 assert(r[0].every(([id,n,w,count])=>n>200&&w<=width&&(id!=='v'||count===46)&&(id!=='u'||count===58)))
}
const count=await p.evaluate(()=>{
 let total=0
 for(let k of ['R','P']){
  for(let t of coverage[k].turns){
   show(k+t.lo,'time')
   let body=el('messages').querySelectorAll('.msg')
   if(body.length!==t.hi-t.lo+1)throw Error('length mismatch')
   for(let i=t.lo;i<=t.hi;i++){
    let s=el('m'+i).querySelector('.original').textContent
    if(s!==book[k][i-1].s.replaceAll('\r\n','\n'))throw Error('text mismatch '+k+i)
    total++
   }
   el('reader').close()
  }
 }
 render('e0');return total
})
console.log('Verified transcript',count)
assert.equal(count,800)
assert.equal(await p.locator('.pin').count(),12)
await p.locator('.pin').nth(5).click()
assert((await p.innerText('#caption')).includes('ideal'))
await p.locator('#newNote').click()
await p.evaluate(()=>show('R162'))
await p.click('#messages [data-message="P163"]');assert(await p.locator('#m163').count()===1)
await p.selectOption('#mode','wave');assert.equal(await p.inputValue('#turn'),'23')
await p.click('#next');assert.equal(await p.inputValue('#turn'),'24')
await p.selectOption('#thread','R');assert.equal(await p.inputValue('#turn'),'29')
await p.fill('#find','P420');await p.press('#find','Enter');assert((await p.innerText('#m420')).includes('memory'))
await p.click('#shut')
await p.evaluate(()=>render('e3'))
for(let i=0;i<4;i++)for(let val of ['1','3']){
 await p.selectOption('#adr',String(i));await p.selectOption('#cell',val)
 for(let s=0;s<5;s++){
  await p.locator('#stage button').nth(s).click()
  assert.equal(await p.locator('.game:not(.out)').count(),[2,2,1,1,0][s])
  assert(fs.existsSync(path.resolve(await p.locator('#live a').first().getAttribute('href'))))
 }
}
const visual=await p.evaluate(()=>{
 let n=0
 render('e4')
 for(let i=0;i<=15;i++){
  el('depth').value=i;el('depth').oninput()
  if(el('reply').textContent.includes('Refused')!==(i===15))throw Error('depth')
 }
 render('e5')
 for(let b of el('squares').querySelectorAll('button')){
  b.click()
  if(el('which').textContent.includes('Different answers'))n++
 }
 render('e0')
 for(let b of document.querySelectorAll('.pin')){
  b.click()
  if(el('caption').querySelector('h3').textContent!==b.title)throw Error('pin')
 }
 return n
})
assert.equal(visual,8)
console.log('Depth 0–15, all 81 pairs, 8 separators')
console.log('Checked 40 choices, 12 captions, both thread orders, search, source text, widths.',errors)
assert.deepEqual(errors,[])
}finally{await ctx.close();fs.rmSync(temp,{recursive:true,force:true})}
})().catch(e=>{console.error(e);process.exit(1)})
