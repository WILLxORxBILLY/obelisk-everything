const {chromium}=require(process.env.PW_PATH||'playwright'),{pathToFileURL}=require('url'),path=require('path'),fs=require('fs'),assert=require('assert');
(async()=>{
const b=await chromium.launch({headless:true,executablePath:process.env.CHROMIUM||undefined})
try {
 const p=await b.newPage({viewport:{width:1440,height:1100}}),errors=[];
 p.on('pageerror',e=>errors.push(e.message));
 await p.goto(pathToFileURL(path.resolve('Strength.html')).href)
 if(process.env.SNAP||process.env.EXPORT)await p.addStyleTag({content:'#proof{display:none!important}'});
 await p.evaluate(()=>document.fonts.ready)
 const click=async v=>{await p.click('[data-view="'+v+'"]');await p.waitForTimeout(60)}
 const value=async (id,n)=>{await p.evaluate(([id,v])=>{const el=document.getElementById(id);el.value=v;el.dispatchEvent(new Event('input'))},[id,n]);await p.waitForTimeout(100)}
 const text=id=>p.locator('#'+id).textContent();
 const shot=async name=>{if(process.env.SNAP)await p.locator('#lab').screenshot({path:path.join(process.env.SNAP,name+'.png')})}
 assert((await text('stats')).includes('66.67%'))
 for(let i=0;i<6;i++){
   await click(i);
   await shot('view'+i);
   console.log('View',i,await text('headline'));
   assert(!(await p.locator('#scene').innerHTML()).match(/NaN|undefined|Infinity/));
   if(process.env.EXPORT){
      
      const save=async (button,name)=>{
       const ev=p.waitForEvent('download',{timeout:20000});await p.click('#'+button);const d=await ev;await d.saveAs(path.join(process.env.EXPORT,name))
      }
      await save('vector','View'+i+'.svg')
      await save('raster','View'+i+'-8K.png')
      const bytes=fs.readFileSync(path.join(process.env.EXPORT,'View'+i+'-8K.png'))
      assert.equal(bytes.readUInt32BE(16),7680);console.log('Export',7680,bytes.readUInt32BE(20))
   }
 }
 await click(0)
 for(const w of [320,375,768,1024,1440]){
   await p.setViewportSize({width:w,height:970})
   for(const i of [0,1,2,3,4,5]){
      await click(i);assert(await p.evaluate(()=>document.documentElement.scrollWidth<=innerWidth))
      if(w===375&&i===0)await shot('mobile')
   }
   console.log('Responsive checks passed at',w);
 }
 await click(0);await p.click('#zero');assert((await text('legend')).endsWith('8'));
 await p.click('#faint');assert((await text('legend')).endsWith('16'));
 await value('measure',1);assert((await text('legend')).includes('bits'));
 await click(1);
 for(let i=4;i<=7;i++){await value('width',i);assert.equal(await p.locator('svg#scene circle').count(),255)}
 await p.click('#next');
 await click(2);await p.click('#fifth');assert((await text('legend')).includes('12 bits'));
 await value('store',2);assert((await text('legend')).includes('6 qubits'));
 await p.click('#base');assert((await text('legend')).includes('8 qubits'));
 await click(3);assert.equal(await p.locator('svg#scene circle').count(),255);
 await value('comp',1);assert((await text('stats')).includes('100.00%'))
 await click(4);await p.click('#sep');assert((await text('stats')).startsWith('0 bits'));
 await p.click('#perm');
 await click(5); assert.equal(await p.locator('svg#scene circle').count(),255);
 await value('outer',17);await value('inner',5);assert((await text('stats')).includes('85'));
 await click(2);await value('store',0);await p.click('#base');assert((await text('stats')).includes('7 / 7'));
 await click(5);
 assert.deepStrictEqual(await p.evaluate(()=>Array.from(document.querySelectorAll('a[href^="#"]')).map(a=>a.hash.slice(1)).filter(h=>!document.getElementById(h))),[]);
 assert(!((await text('proof')).includes('MATHSLOT')));
 const before=await p.locator('#scene').innerHTML()
 await p.locator('#scene').press('ArrowLeft');await p.waitForTimeout(70);
 assert((await p.locator('#scene').innerHTML())!==before)
 const headers=await p.locator('#proof h2').allTextContents();
 assert(headers.length===25);assert.equal(new Set(headers).size,headers.length);
 if(!process.env.SNAP&&!process.env.EXPORT)for(const id of ['Span','Tower','Block','Spread','Allocation','Schedule','Graph','Bent','Fibers','Ladder','Clock']){
  await p.evaluate(id=>document.getElementById(id).scrollIntoView(),id);await p.waitForTimeout(100);
  await p.evaluate(id=>document.getElementById(id).scrollIntoView(),id);await p.waitForTimeout(50);
  assert(await p.locator('#'+id).isVisible());
  console.log('Chapter',id,await text(id));
 }
 console.log('Rank, entropy, lines, storage, imperfect basis, allocation and rotation passed.')
 assert.deepStrictEqual(errors,[])
}finally{await b.close()}
})().catch(e=>{console.error(e);process.exit(1)})
