const { chromium } = require(process.env.PW_PATH || 'playwright')
const path = require('node:path'), fs = require('node:fs')
const assert = require('node:assert/strict'), { pathToFileURL } = require('node:url')
const pages=['boundary','mergers','index','ladder','names','depth','frontier','freedom']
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
   const svg=p.locator('#chart').first(), before=await svg.innerHTML()
   await svg.press('ArrowLeft')
   assert.notEqual(await svg.innerHTML(),before)
   await p.click('#home')
   assert.equal(await svg.innerHTML(),before)
   const get = k=>p.innerText('#'+k)
   const set = (k,v)=>p.locator('#'+k).evaluate((e,v)=>{e.value=v;e.dispatchEvent(new Event('input',{bubbles:true}))},v)
   if(id==='boundary'){
    for(const q of 'ZYX'){
     await p.click('#'+q)
     assert((await get('verdict')).includes(q+q))
     assert.match(await get('observed'),/11.*10/)
    }
   } else if(id==='mergers'){
    assert.match(await get('clash'),/conflict/)
    await p.click('#five')
    assert.match(await get('clash'),/Consistent/)
    await p.click('#four')
    assert.match(await get('clash'),/No mergers/)
    await p.click('#five')
    assert.match(await get('parts'),/XX, XXX/)
    await p.click('#four')
    assert.match(await get('clash'),/conflict/)
    await p.click('#begin')
    for(const q of 'ZYX')await p.click('#next')
    assert.match(await get('phase'),/1 versus 0/)
   } else if(id==='index'){
    assert.match(await get('headline'),/110/)
    await p.click('#future')
    await output('future')
    await p.click('[data-word="XXX"]')
    assert.match(await get('headline'),/00/)
    assert.match(await get('headline'),/01/)
    await p.click('#raw')
   } else if(id==='ladder'){
    for(let n=3;n<=12;n++){
     await set('n',n)
     assert.match(await get('paircount'),new RegExp('All '+(n+3)*(n+2)/2+' '))
     for(const k of ['chain','off','core']){
      await p.click('#'+k)
      if (await p.isEnabled('#finish'))await p.click('#finish')
      const r=await get('result')
      assert(r.includes('11')&&r.includes('10'),r)
     }
    }
   } else if(id==='names'){
    assert.match(await get('checks'),/8,730/)
    assert.match(await get('pair'),/X → E/)
    await p.click('[data-n="3"]')
    assert.doesNotMatch(await get('pair'),/→ E/)
    await p.click('[data-n="12"]')
    assert.match(await get('pair'),/Y → E/)
   } else if(id==='depth'){
    for(const m of [1,2,5,10]){
     await set('budget',m)
     assert.equal(+await get('states'),4*m+1)
     assert.equal(+await get('limit'),2*m+1)
     assert.equal(+await get('cost'),4*m)
     await p.click('#reset')
     if (await p.isEnabled('#finish'))await p.click('#finish')
     assert.match(await get('summary'),/4|[Aa]ll/)
     await p.click('#split')
     if(m===2)await output('split')
    }
   } else if(id==='frontier'){
    assert.match(await get('counts'),/2,304 laws.*minimum 6/s)
    assert.match(await get('verify'),/18,432/)
    await p.check('#repeat')
    assert.match(await get('counts'),/36 laws.*minimum 11/s)
    await output('repeat')
    await p.selectOption('#survival','2')
    assert.match(await get('counts'),/1 law.*minimum 14/s)
    await p.click('#clear')
    assert.match(await get('counts'),/2,304 laws/)
   } else if(id==='freedom'){
    assert.match(await get('result'),/A.*1.*B.*0/s)
    const tested=await p.evaluate(()=>{
     const histories=['']
     for(let t=1;t<=3;t++)histories.push(...histories.filter(x=>x.length===t-1).flatMap(x=>[...'XZY'].map(i=>x+i)))
     const old=[n,u,v]
     let cases=0
     for(n=4;n<=12;n++)for(u of histories)for(v of histories){
      const r=run(v)
      if(last(r.bits)!==+(u===v)||r.bits.length!==2*u.length+n+4)throw Error(u+' compared with '+v)
      for(let step of r.steps){
       const {h,q,bit,k,raw}=step
       if((k<=n&&bit!==raw)||read(h+q,q).bit!==bit)throw Error('repetition or baseline')
      }
      cases++
     }
     ;[n,u,v]=old
     return cases
    })
    assert.equal(tested,14400)
    await set('u','ZX')
    assert((await get('error')).length>0)
    await set('u','XYZXXYZZXZ')
    await set('v','YYYXZXYXZX')
    await p.setViewportSize({width:320,height:900})
    assert(await p.evaluate(()=>document.documentElement.scrollWidth<=innerWidth+1))
    await p.setViewportSize({width:1440,height:1080})
    await p.click('#example')
    await output('recognize-empty')
    await set('u','XYZXX')
    await set('n',8)
    if (await p.isEnabled('#finish'))await p.click('#finish')
    assert.match(await get('result'),/A.*1.*B.*0/s)
   }
   console.log('PASS',id,'responsive widths, rotation, reset, SVG and experiment controls')
  }
 } finally {await b.close()}
})().catch(e=>{console.error(e);process.exitCode=1})
