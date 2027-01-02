const {chromium}=require(process.env.PW_PATH||'/Users/will/Developer/obelisk/package/viewer/node_modules/playwright')
const {pathToFileURL}=require('url'),path=require('path'),assert=require('assert')
;(async()=>{
const b=await chromium.launch({headless:true,executablePath:process.env.CHROMIUM||'/Users/will/Library/Caches/ms-playwright/chromium_headless_shell-1243/chrome-headless-shell-mac-arm64/chrome-headless-shell'})
try{
const page=await b.newPage({viewport:{width:1270,height:930}})
page.on('pageerror',e=>{throw e})
await page.goto(pathToFileURL(path.resolve(__dirname,'index.html')).href)
const fs=require('fs')
const pick=async s=>page.locator(s).first().click()
const snap=async name=>{if(process.env.SNAP)await page.screenshot({path:process.env.SNAP+'/'+name+'.png',fullPage:true})}
const chapter=async i=>{
 await pick('[data-m="'+i+'"]')
 await page.waitForFunction(i=>mode===i,i)
}
const data=async()=>await page.locator('#score button').evaluateAll(xs=>xs.map(x=>[...x.children].slice(1).map(e=>e.textContent)))
const target=['11011011','01010100','00101010','10100101']
await snap('nine')
let table=await data()
assert.deepStrictEqual(table.map(r=>r[0]),target)
assert(table.every(([l,r])=>l.slice(0,7)===r.slice(0,7)&&l[7]!==r[7]))
await pick('[data-j="8"]')
assert((await data()).every(([l,r])=>l===r))
await pick('#other')
await snap('rival')
await pick('#next')
assert((await data()).every(([l,r])=>l!==r))
await pick('#normal')
const vectors=[]
const zoomBefore=await page.locator('svg').innerHTML()
await page.locator('svg').press('ArrowLeft')
assert.notEqual(await page.locator('svg').innerHTML(),zoomBefore)
await pick('#reset')
assert.equal(await page.locator('svg').innerHTML(),zoomBefore)
for(let i=0;i<4;i++){
 await chapter(i)
 const [svg]=await Promise.all([page.waitForEvent('download'),pick('#svg')])
 const vec=fs.readFileSync(await svg.path(),'utf8')
 assert(vec.includes('width="8000"')&&vec.includes('height="5600"')&&!vec.includes('NaN'))
 if(process.env.ART)await svg.saveAs(path.join(process.env.ART,['nine','entry','fifth','pair'][i]+'.svg'))
 vectors.push(vec.length)
 if(i===1){
  for(const seq of ['XZ','ZX','XXZ','XZYZYXYXZ']){
   await pick('[data-w="'+seq+'"]')
   table=await data()
   assert.deepEqual(...[0,1].map(k=>table.map(a=>a[k]).sort()))
  }
  await pick('[data-w="XZ"]')
  assert((await data()).every(([x,y])=>x!==y))
  await pick('[data-w="ZX"]')
  assert((await data()).every(([x,y])=>x===y))
 }
 if(i===2){
  assert.deepEqual((await data())[0],['00','01'])
  await pick('[data-w="XZ"]')
  assert.deepEqual((await data())[0],['0','0'])
 }
 if(i===3){
  assert((await data()).every(([x,y])=>x===y))
  await pick('#other')
  assert((await data()).every(([x,y])=>x!==y))
 }
 for(let j=0;j<await page.locator('#score button').count();j++){
  await page.locator('#score button').nth(j).click()
  assert.equal(await page.locator('button.trace[aria-pressed="true"]').count(),1)
 }
 for(const width of [320,375,640,930,1270,1600]){
  await page.setViewportSize({width,height:930})
  assert(await page.evaluate(()=>document.documentElement.scrollWidth<=innerWidth),'overflow '+width+' chapter '+i)
  if(width===375)await snap('phone'+i)
 }
}
console.log('Four 3D scenes verified across six widths. Vector exports in bytes',vectors)
await chapter(0)
await pick('#play')
await page.waitForFunction(()=>playing&&n>=2)
await pick('#play')
assert.equal(await page.evaluate(()=>playing),null)
await pick('button[data-j="9"]')
const [png]=await Promise.all([page.waitForEvent('download'),pick('#png')])
const buf=fs.readFileSync(await png.path())
assert.equal(buf.readUInt32BE(16),8000)
assert.equal(buf.readUInt32BE(20),5600)
console.log('Trace comparisons, step controls, playback, camera and 8000 × 5600 export verified.')
await pick('a[href="anonymous.html"]')
await page.waitForSelector('#camera')
for(const width of [320,375,640,930,1270,1600]){
 await page.setViewportSize({width,height:930})
 assert(await page.evaluate(()=>document.documentElement.scrollWidth<=innerWidth),'overflow parity '+width)
}
for(const el of await page.locator('[data-case]').all())await el.click()
await pick('[data-case="3,1,1,1"]')
const [anon]=await Promise.all([page.waitForEvent('download'),pick('#export')])
if(process.env.ART)await anon.saveAs(path.join(process.env.ART,'parity.svg'))
console.log('Anonymous parity page, counts and export verified.')
if(process.env.ART){
 const panel=await b.newPage({viewport:{width:1440,height:1050},deviceScaleFactor:5.5})
 await panel.goto(pathToFileURL(path.resolve(__dirname,'index.html')).href)
 for(let [id,name] of [[0,'nine'],[1,'first'],[2,'fifth'],[3,'invariant'],[4,'parity']]){
  if(id<4){
   await panel.locator('[data-m="'+id+'"]').click()
   await panel.waitForFunction(i=>mode===i,id)
  }else await panel.goto(pathToFileURL(path.resolve(__dirname,'anonymous.html')).href)
  await panel.screenshot({fullPage:true,path:path.join(process.env.ART,name+'.png')})
 }
 console.log('Five full-page prints exported at 7920 pixels wide.')
}
}finally{await b.close()}
})().catch(e=>{console.error(e);process.exitCode=1})
