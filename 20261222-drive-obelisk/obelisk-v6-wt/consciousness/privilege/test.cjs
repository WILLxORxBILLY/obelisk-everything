const {chromium}=require('playwright'),assert=require('node:assert/strict'),path=require('node:path')
const {pathToFileURL}=require('node:url')
;(async()=>{
 const b=await chromium.launch({channel:'chrome',headless:true})
 try{
  const p=await b.newPage(),err=[]
  p.on('pageerror',e=>err.push(e.message))
  await p.goto(pathToFileURL(path.join(__dirname,'index.html')).href)
  for(let width of [320,390,820,1280]){
   await p.setViewportSize({width,height:940})
   for(const [id,n] of [['none',0],['mixed',3],['all',6]]){
    await p.click('#'+id)
    assert.equal(parseInt(await p.innerText('#total')),n)
    assert(await p.evaluate(()=>document.documentElement.scrollWidth<=innerWidth))
   }
   await p.locator('.line button').first().click()
   assert.equal(await p.locator('output').first().textContent(),'(A, B) → (Z, Z) → (Z, Z) → (Z, Z)')
  }
  const hist=await p.evaluate(()=>{
   const h=[0,0,0]
   for(let i=0;i<64;i++){set(i);h[parseInt(el('total').textContent)/3]++}
   return h
  })
  assert.deepEqual(hist,[49,14,1]);assert.deepEqual(err,[])
  console.log('All 64 policies verified. Buttons, paths and layout passed at 320, 390, 820 and 1280 px.')
 }finally{await b.close()}
})().catch(err=>{console.error(err);process.exitCode=1})
