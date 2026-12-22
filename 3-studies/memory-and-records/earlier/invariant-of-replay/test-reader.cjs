const {chromium}=require(process.env.PW_PATH||'playwright')
const assert=require('assert').strict,path=require('path'),fs=require('fs'),{pathToFileURL}=require('url')
const file=id=>pathToFileURL(path.resolve(__dirname,id+'.html')).href,art=process.env.ART
if(art)fs.mkdirSync(art,{recursive:true})
;(async()=>{
 const b=await chromium.launch({headless:true,...process.env.CHROMIUM?{executablePath:process.env.CHROMIUM}:{}})
 try{
  const p=await b.newPage()
  p.setDefaultTimeout(6000)
  p.on('pageerror',e=>{throw e})
  const capture=async id=>{if(process.env.SNAP)await p.screenshot({path:path.join(process.env.SNAP,id+'.png'),fullPage:true})}
  const exportOne=async(id,kind='svg')=>{
    const [d]=await Promise.all([p.waitForEvent('download'),p.click(kind==='svg'?'#export':'#png')])
    assert.equal(await d.failure(),null)
    const data=fs.readFileSync(await d.path())
    if(kind==='svg')assert(await p.evaluate(s=>{const doc=new DOMParser().parseFromString(s,'image/svg+xml');return doc.documentElement.localName==='svg'&&!doc.querySelector('parsererror')&&doc.querySelectorAll('*').length>14},data.toString()))
    else {assert.equal(data.readUInt32BE(16),8000);assert.equal(data.readUInt32BE(20),5103)}
    if(art)await d.saveAs(path.join(art,id+'.'+kind))
  }
  const pages=['cut','index','lift','root','depth','calibration']
  for(const id of pages){
    await p.goto(file(id))
    for(const width of [320,390,768,1024,1440]){
      await p.setViewportSize({width,height:1100})
      await p.waitForTimeout(70)
      const extra=await p.evaluate(()=>document.documentElement.scrollWidth-innerWidth)
      assert(extra<2,id+' overflow '+extra+' at '+width)
    }
    await capture(id)
    await exportOne(id)
    if(id==='index'||id==='lift'||id==='cut'){
      await exportOne(id,'png')
      const svg=await p.innerHTML('#scene')
      await p.locator('#scene').press('ArrowLeft')
      assert.notEqual(svg,await p.innerHTML('#scene'))
      await p.click('#reset')
      assert.equal(svg,await p.innerHTML('#scene'))
    }
    if(id==='cut'){
      assert.equal(await p.innerText('#count'),'4')
      await p.click('[data-pick="1"]')
      assert.equal(await p.innerText('#bits'),'1')
      await exportOne('flag');await capture('flag')
      await p.click('[data-pick="3"]')
      assert.equal(await p.innerText('#count'),'2')
      await p.click('[data-t="7"]')
      assert.equal(await p.getAttribute('#binary','aria-pressed'),'true')
      await p.click('[data-c="2"]')
      assert.equal(await p.innerText('#bits'),'0')
      assert.equal(await p.evaluate(()=>{
        let count=0
        for(let m=0;m<128;m++){
          const xs=all.filter(i=>i&&((m>>(i-1))&1)),{span,classes,tests}=compute(xs,all)
          if(tests.length+1!==classes.length)throw Error('count')
          for(const a of all)for(const b of all){
            if(tests.every(t=>read(t,a)===read(t,b))!==span.includes(a^b))throw Error('separation')
            count++
          }
        }
        return count
      }),8192)
      console.log('All 8192 collision-set and history pair cases passed.')
    }
    if(id==='index'){
      assert.equal(await p.innerText('#old'),'011')
      assert.equal(await p.innerText('#new'),'011')
      await p.click('[data-b="1"]')
      assert.equal(await p.innerText('#new'),'000')
      await p.click('[data-mode="1"]')
      assert.equal(await p.innerText('#new'),await p.innerText('#old'))
      assert((await p.innerText('#reason')).includes('complements'))
      await capture('complement');await exportOne('complement')
      await p.click('#run');await p.click('#undo')
      await p.click('[data-edit="1"]')
      await p.click('#match')
      assert.equal(await p.innerText('#new'),await p.innerText('#old'))
      assert.equal(await p.evaluate(()=>{
        let n=0
        for(let mask=0;mask<64;mask++){
          let count=0;E=Array.from({length:9},(_,i)=>i%4===0?0:mask>>count++&1).join('')
          for(qa of ids)for(qb of ids){
            const d=xor(profile(E,a),profile(E,b)),v=xor(profile(E,a.concat(qa)),profile(E,b.concat(qb)))
            const dif=xor(col(E,qa),col(E,qb))
            if((xyz(d)===xyz(v))!==dif.every(x=>x===dif[0]))throw Error('column check')
            n++
          }
        }
        return n
      }),576)
      console.log('576 ordered pairs of actions checked across all tables.')
    }
    if(id==='lift'){
      assert.equal(await p.innerText('#raw'),'24')
      assert.equal(await p.innerText('#visible'),'4')
      assert.equal(await p.innerText('#verdict'),'Same future. Opposite answers.')
      await p.click('#begin')
      for(let i=3;i<=8;i++){await p.click('#next');assert.equal(await p.inputValue('#scrub'),String(i))}
      await p.click('[data-mode="0"]')
      assert.equal(await p.innerText('#raw'),'4')
      const hist=await p.evaluate(()=>{
        let hist={}
        for(let mask=0;mask<64;mask++){
          let count=0,e=Array.from({length:9},(_,i)=>i%4===0?0:mask>>count++&1).join('')
          const {list,trail,stacks,odd}=explore(e)
          const k=stacks.length+','+list.length;hist[k]=(hist[k]||0)+1
          const g=trail[2],v=trail[8]
          if(floor(g)!==floor(v)||xor(answer(g),answer(v)).some(x=>x!==odd))throw Error('loop')
          for(const f of stacks)if(list.filter(p=>floor(p)===f).length*stacks.length!==list.length)throw Error('size')
        }
        return hist
      })
      assert.deepEqual(hist,{'1,1':1,'2,2':6,'2,4':3,'2,12':12,'4,4':16,'4,8':6,'4,24':20})
      console.log('64 closure counts matched the independent minimization. All hidden loops checked.')
    }
    console.log(id+' passed at widths 320 to 1440 with valid SVG.')
  }
  if(art){
    const panel=await b.newPage({viewport:{width:1440,height:1100},deviceScaleFactor:5.5})
    for(const id of pages){
      await panel.goto(file(id));await panel.waitForTimeout(220)
      await panel.screenshot({path:path.join(art,id+'-page.png'),fullPage:true})
      console.log(id+' exported at 7920 px wide.')
    }
  }
 }finally{await b.close()}
})().catch(e=>{console.error(e);process.exitCode=1})
