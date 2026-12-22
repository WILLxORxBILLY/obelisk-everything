const {chromium}=require(process.env.PW_PATH || 'playwright')
const {pathToFileURL}=require('url'),path=require('path'),assert=require('node:assert/strict'),fs=require('fs')
const local=f=>pathToFileURL(path.resolve(__dirname,f+'.html')).href
const art=process.env.ART
if(art)fs.mkdirSync(art,{recursive:true})
;(async()=>{
const b=await chromium.launch({headless:true,...(process.env.CHROMIUM?{executablePath:process.env.CHROMIUM}:{})})
try{
 const page=await b.newPage({viewport:{width:1270,height:930}})
 page.setDefaultTimeout(7500)
 page.on('pageerror',e=>{throw e})
 const save=async(selector,name,kind='svg')=>{
   const [d]=await Promise.all([page.waitForEvent('download'),page.locator(selector).click()])
   assert.equal(await d.failure(),null)
   const blob=fs.readFileSync(await d.path())
   if(kind==='svg'){
     assert(await page.evaluate(s=>{
       let doc=new DOMParser().parseFromString(s,'image/svg+xml')
       return doc.documentElement.localName==='svg'&&!doc.querySelector('parsererror')&&doc.querySelectorAll('*').length>18
     },blob.toString()))
   }else{
     assert.equal(blob.readUInt32BE(16),8000)
     assert.equal(blob.readUInt32BE(20),2868)
   }
   if(art) await d.saveAs(path.join(art,name+'.'+kind))
 }
 for(const f of ['index','replay','witness','growth','names','horizon']){
   await page.goto(local(f))
   for(const width of [320,390,768,1024,1440]){
     await page.setViewportSize({width,height:1024})
     await page.waitForTimeout(130)
     const excess=await page.evaluate(()=>document.documentElement.scrollWidth-innerWidth)
     assert(excess<=1,f+' overflow '+excess+' at '+width)
   }
   if(process.env.SNAP)await page.screenshot({path:path.join(process.env.SNAP,f+'.png'),fullPage:true})
   if(f==='index'){
     await save('#save','step-2')
     for(let q=1;q<=3;q++){
       await page.click('[data-q="'+q+'"]')
       for(let k=1;k<=3;k++){
         await page.click('[data-step="'+k+'"]')
         const a=await page.evaluate(()=>['a','b'].map(id=>[...document.getElementById(id+'Info').children].map(c=>c.lastChild.textContent)))
         const p=['0','X','Z','Y'][q],r=['X','Z','Y'][q%3]
         for(let i=0;i<2;i++){
           assert.equal(a[i][0],(['0',p,i?p:'0',i?p:r]).slice(0,k+1).join('→'))
           assert.equal(a[i][1],(i?'001':'000').slice(0,k))
           if(k>1)assert.equal(a[i][2],(i?'01':'00').slice(0,k-1))
         }
       }
     }
     await page.click('[data-q="1"]')
     await save('#save','step-3')
     await save('#png','step-3','png')
     const first=await page.locator('#b').innerHTML()
     await page.locator('#a').press('ArrowRight')
     assert.notEqual(first,await page.locator('#b').innerHTML())
     await page.click('#reset')
     assert.equal(first,await page.locator('#b').innerHTML())
     await page.click('#advance')
     assert.equal(await page.getAttribute('[data-step="1"]','aria-pressed'),'true')
     console.log('All 18 displayed traces, replay, linked rotation, reset, both vector exports and 8000 x 2868 PNG passed.')
   }else await save('#export',f)
   if(f==='replay'){
     assert.equal(await page.innerText('#point'),'C = 000')
     await page.click('#entry')
     assert.equal(await page.innerText('#start'),'100')
     assert.equal(await page.innerText('#end'),'101')
     await save('#export','entry')
     await page.click('#next')
     assert.equal(await page.innerText('#point'),'C = 000')
     await page.click('#native')
     await page.click('[data-q="3"]')
     assert.equal(await page.innerText('#end'),'000')
     await page.click('#undo')
     await page.click('#begin')
     for(const c of ['101','011','110','000']){
       await page.click('#next')
       assert.equal(await page.innerText('#point'),'C = '+c)
     }
     await page.click('#clock')
     assert.equal(await page.innerText('#endHint'),'Counter 4')
     const count=await page.evaluate(()=>{
       let total=0
       function probe(prefix){
         if(prefix.length){
           word=prefix
           for(const name of ['clock','native','entry']){
             mode=name
             const run=trail()
             if(run.at(-1)!==(mode==='entry'&&word[0]===1?1:0))throw Error('replay')
             total++
           }
         }
         if(prefix.length<8)for(let i=1;i<=3;i++)probe(prefix.concat(i))
       }
       probe([])
       for(const p of [0,1,2,3,4]){
         if(check(p)!==(p!==4))throw Error('triangle')
         for(const i of Q)for(const j of Q){
           if(test(p,i,j)[2]!==Number(i!==j))throw Error('outer')
           if(p!==4)for(const k of Q){
             if((C(p,j,k)^C(ask(p,i)[1],j,k))!==(Number(j!==i)^Number(k!==i)))throw Error('advance')
           }
         }
       }
       return total
     })
     assert.equal(count,29520)
     console.log(count+' replay examples passed, along with the triangle, increment, counter and entry controls.')
   }
   if(f==='witness'){
     for(let i=0;i<8;i++){
       await page.locator('[data-m="'+i+'"] circle').first().click({force:true})
       assert.equal(await page.innerText('#pairline'),i===1?'0 → X only':i===2?'X → 0 only':'Neither route exists')
       assert.equal(await page.innerText('#seen'),[1,2,5,6].includes(i)?'Yes':'No')
     }
     await page.click('#example')
     await page.click('#swap')
     assert.equal(await page.innerText('#pairline'),'X → 0 only')
     await page.click('#erase')
     assert.equal(await page.innerText('#pairline'),'Neither route exists')
     await page.click('#force')
     assert.equal(await page.innerText('#pairline'),'0 → X only')
     assert.equal(await page.innerText('#seen'),'Absent')
     console.log('All eight comparison tables, swapping, deleting Z and imposing a direction passed.')
   }
   console.log(f+' passed at 320, 390, 768, 1024 and 1440 px. SVG parsed.')
 }
 if(art){
   const panel=await b.newPage({viewport:{width:1440,height:1080},deviceScaleFactor:5.5})
   for(let f of ['index','replay','witness','growth','names','horizon']){
     await panel.goto(local(f))
     await panel.waitForTimeout(250)
     await panel.screenshot({fullPage:true,path:path.join(art,f+'.png')})
     console.log(f+' full view exported at 7920 px wide.')
   }
 }
}finally{await b.close()}
})().catch(e=>{console.error(e);process.exitCode=1})
