const { chromium } = require(process.env.PW_PATH || 'playwright')
const path = require('node:path'), fs = require('node:fs')
const assert = require('node:assert/strict'), { pathToFileURL } = require('node:url')
const pages=['fifth','index','charge','matching','fork','infinite']
const art=process.env.ART
if (art) fs.mkdirSync(art,{recursive:true})
;(async()=>{
 const b=await chromium.launch({headless:true,...(process.env.CHROMIUM?{executablePath:process.env.CHROMIUM}:{})})
 try{
  const p=await b.newPage()
  p.on('pageerror',e=>{throw e})
  p.setDefaultTimeout(8000)
  const output=async name=>{
   const [d] = await Promise.all([p.waitForEvent('download'),p.click('#export')])
   assert.equal(await d.failure(),null)
   const s=fs.readFileSync(await d.path(),'utf8')
   assert(await p.evaluate(src=>{
    const doc = new DOMParser().parseFromString(src,'image/svg+xml')
    return doc.documentElement.localName==='svg'&&!doc.querySelector('parsererror')&&doc.querySelectorAll('*').length>20
   },s))
   if(art)await d.saveAs(path.join(art,name+'.svg'))
  }
  for (const id of pages){
   const url=pathToFileURL(path.resolve(__dirname,id+'.html')).href
   await p.goto(url)
   for(const width of [320,390,768,1024,1440]){
    await p.setViewportSize({width,height:1080})
    await p.waitForTimeout(50)
    assert(await p.evaluate(()=>document.documentElement.scrollWidth<=innerWidth+1),id+' overflow '+width)
   }
   if(art){
    const page=await b.newPage({viewport:{width:1440,height:1080},deviceScaleFactor:5.5})
    await page.goto(url)
    await page.evaluate(()=>document.fonts.ready)
    const data=await page.screenshot({fullPage:true,path:path.join(art,id+'.png'),timeout:45000})
    assert.equal(data.readUInt32BE(16),7920)
    console.log(id,'print',7920,'×',data.readUInt32BE(20))
    await page.close()
   }
   await output(id)
   const svg=p.locator('svg[tabindex]').first(), before=await svg.innerHTML()
   await svg.press('ArrowLeft')
   assert.notEqual(await svg.innerHTML(),before)
   await p.click(id==='fifth'?'#home':'#reset')
   assert.equal(await svg.innerHTML(),before)
   if(id==='fifth'){
    assert.match(await p.innerText('#checks'),/121/)
    assert.match(await p.innerText('#tables'),/0001\s+001/)
    assert.match(await p.innerText('#tables'),/0000\s+000/)
    await p.click('[data-word="XZYX"]')
    assert.equal((await p.innerText('#tables')).match(/0100\s+110/g).length,2)
    await p.click('#prev')
    assert.match(await p.innerText('#meter'),/3 \/ 4/)
   }
   if(id==='index'){
    assert.equal(await p.locator('[data-trial]').count(),6)
    for(let a=0;a<6;a++){
     await p.click('[data-trial="'+a+'"]')
     for(let k of ['normal','flip']){
      await p.click('#'+k)
      assert.match(await p.innerText('#caption'),k==='normal'?/0100.*110/:/1011.*110/)
     }
    }
    await p.click('#fourth')
    assert.match(await p.innerText('#needed'),/impossible/)
    await p.click('#diff')
    await output('profile')
   }
   if(id==='charge'){
    assert.match(await p.innerText('#rows'),/0100\s+110/)
    assert.match(await p.innerText('#rows'),/1001\s+101/)
    for(let i=1;i<=3;i++){
     await p.click('[data-start="'+i+'"]')
     const bits=async s=>(await p.innerText(s)).match(/[01]{3}/g).map(x=>parseInt(x,2)).reduce((a,b)=>a^b)
     assert.equal(await bits('#before'),await bits('#after'))
     await p.click('[data-add="'+i+'"]')
     assert.equal(await bits('#before'),await bits('#after'))
    }
   }
   if(id==='matching'){
    assert.match(await p.innerText('#diagnostic'),/10\s+1\s+00\s+0/)
    await p.click('#all')
    await p.click('#step2')
    assert.equal(await p.locator('#resetRows tr').count(),4)
    await output('reset')
   }
   if(id==='fork'){
    for(let m=0;m<8;m++){
     await p.click('[data-code="'+m+'"]')
     assert.equal((await p.innerText('#verdict')).includes('fails'),[1,2,4].includes(m))
    }
    await p.click('[data-code="1"]')
    await p.click('#erase')
    assert.match(await p.innerText('#result'),/No future/)
   }
   if(id==='infinite'){
    assert.equal(await p.innerText('#pairNow'),'9 and 10')
    await p.click('#flat')
    assert.equal(await p.getAttribute('#flat','aria-pressed'),'true')
    await p.click('#erase')
    assert.equal(await p.innerText('#bound'),'12')
    assert.equal(await p.innerText('#pairNow'),'9 and 10')
    assert.match(await p.innerText('#summary'),/13 starts/)
   }
   console.log('PASS',id,'responsive widths, rotation, reset, SVG and experiment controls')
  }
 } finally {await b.close()}
})().catch(e=>{console.error(e);process.exitCode=1})
