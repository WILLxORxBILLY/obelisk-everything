const {chromium}=require(process.env.PW_PATH||'playwright'),{pathToFileURL}=require('url'),path=require('path'),fs=require('fs'),assert=require('assert');
(async()=>{
const b=await chromium.launch({headless:true,executablePath:process.env.CHROMIUM||undefined})
try {
 const p=await b.newPage({viewport:{width:1440,height:1100}}),errors=[];
 p.on('pageerror',e=>errors.push(e.message));
 await p.goto(pathToFileURL(path.resolve('Delay.html')).href)
 if(process.env.SNAP||process.env.EXPORT)await p.addStyleTag({content:'#proof{display:none!important}'});
 await p.evaluate(()=>document.fonts.ready)
 const click=async v=>{await p.click('[data-view="'+v+'"]');await p.waitForTimeout(60)}
 const value=async (id,n)=>{await p.evaluate(([id,v])=>{const el=document.getElementById(id);el.value=v;el.dispatchEvent(new Event('input'))},[id,n]);await p.waitForTimeout(100)}
 const text=id=>p.locator('#'+id).textContent();
 const shot=async name=>{if(process.env.SNAP)await p.locator('#lab').screenshot({path:path.join(process.env.SNAP,name+'.png')})}
 assert((await text('stats')).includes('16 bits'))
 for(let i=0;i<5;i++){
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
   for(const i of [0,1,2,3,4]){
      await click(i);assert(await p.evaluate(()=>document.documentElement.scrollWidth<=innerWidth))
      if(w===375&&i===0)await shot('mobile')
   }
   console.log('Responsive checks passed at',w);
 }
 await click(0);await p.click('#few');assert((await text('stats')).includes('9 bits'));await value('unit',175927);
 assert((await text('stats')).includes('879,635'));
 await click(1);await value('offset',254);await p.click('#next');await p.waitForTimeout(80);assert.equal(await text('offsetout'),'1');
 await p.click('#play');await p.waitForTimeout(800);await p.click('#play');assert.notEqual(await text('offsetout'),'1');
 await value('menu',8);assert((await text('stats')).includes('0.3922%'));
 await click(2);assert.equal(await p.locator('svg#scene circle').count(),261);
 await value('setting',85);await value('shade','parity');assert((await text('legend')).includes('128'));
 await click(3);assert((await text('stats')).includes('63 / 255'));await p.click('#every');assert((await text('stats')).startsWith('0 / 255'));assert((await text('stats')).includes('2.528508 ppm'));
 await click(4);assert((await text('stats')).startsWith('1 qubit'));
 await p.click('#low');assert((await text('stats')).startsWith('4 qubits'));
 await p.click('#high');assert((await text('stats')).startsWith('0 qubits'));
 assert.deepStrictEqual(await p.evaluate(()=>Array.from(document.querySelectorAll('a[href^="#"]')).map(a=>a.hash.slice(1)).filter(h=>!document.getElementById(h))),[]);
 assert(!((await text('proof')).includes('MATHSLOT')));
 const before=await p.locator('#scene').innerHTML()
 await p.locator('#scene').press('ArrowLeft');await p.waitForTimeout(70);
 assert((await p.locator('#scene').innerHTML())!==before)
 const headers=await p.locator('#proof h2').allTextContents();
 assert(headers.length>=15);assert.equal(new Set(headers).size,headers.length);
 if(!process.env.SNAP&&!process.env.EXPORT)for(const id of ['Reader','Tail','Quarter','Lock','Labels','Clock','Ladder']){
  await p.evaluate(id=>document.getElementById(id).scrollIntoView(),id);await p.waitForTimeout(100);
  await p.evaluate(id=>document.getElementById(id).scrollIntoView(),id);await p.waitForTimeout(50);
  assert(await p.locator('#'+id).isVisible());
  console.log('Chapter',id,await text(id));
 }
 console.log('Tariff, memory, schedule, settings, signal and rotation passed.')
 assert.deepStrictEqual(errors,[])
}finally{await b.close()}
})().catch(e=>{console.error(e);process.exit(1)})
