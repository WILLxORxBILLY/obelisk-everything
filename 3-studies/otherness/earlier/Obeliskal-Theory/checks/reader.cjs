const {chromium}=require('playwright'),fs=require('fs'),path=require('path'),assert=require('node:assert/strict');
(async()=>{
process.chdir(path.resolve(__dirname,'..'));
const br=await chromium.launch({channel:'chrome',headless:true}),p=await br.newPage(),errors=[];
p.on('pageerror',e=>errors.push(e.message));p.on('request',r=>{if(!/^(file:|blob:|data:)/.test(r.url()))errors.push('external')});
try{
for (const file of ['Read.html','Companion.html','Atlas.html#4','Bearing.html','Verifier.html','Loop.html','Verification.html','Theorems.html']){
 await p.goto('file://'+process.cwd()+'/'+file);
 for (const width of [1440,820,390,320]){
  await p.setViewportSize({width,height:940});
  const [x,broken,eqs]=await p.evaluate(()=>[document.documentElement.scrollWidth,Array.from(document.images).filter(i=>!i.naturalWidth).length,document.querySelectorAll('math').length]);
  console.log(file,width,x,broken,eqs);
  if (x>width+1||broken)errors.push([file,width,x,broken]);
  if(file==='Theorems.html'){
   await p.evaluate(()=>new Promise(r=>requestAnimationFrame(()=>requestAnimationFrame(r))));
   assert.ok(await p.evaluate(()=>{const c=code.getBoundingClientRect(),b=code.querySelector('.current').getBoundingClientRect();return b.y>=c.y&&b.y<c.bottom}),'selected proof at '+width)
  }
  if (width===1440 && process.env.PLATE_PREVIEW)await p.screenshot({path:process.env.PLATE_PREVIEW+'/'+file.split('.')[0]+'.png'});
 }
 if(file==='Theorems.html'){
   const total=await p.evaluate(()=>{
    for(const b of document.querySelectorAll('.tabs button')){b.click();if($('name').textContent!==b.dataset.s)throw Error(b.dataset.s)}
    for(let i=0;i<rows.length;i++){
      show(i);
      const [p,l,name,d,r,n,h,line]=rows[i];
      let a=code.querySelector('.current b').textContent;
      if(!a.includes('theorem '+name.split('.').at(-1))||$('result').textContent!==line||$('name').textContent!==name)throw Error(name);
    }
    ax.value='none';display();if(list.children.length!==15)throw Error('unconditional');ax.value='any';qu.value='exact_threshold';display();if(list.children.length!==1)throw Error('query');
    qu.value='';display('Obeliskal.audit');return rows.length
   });assert.equal(total,254);console.log('All 254 Lean statement links and compiler reports match.');
 }
 if(file==='Verifier.html'){
  await p.evaluate(()=>{
   if(studies.length!==44)throw Error('size');
   for(let i=0;i<44;i++){C.value=i;for (let v of ['base','none','fix']){V.value=v;show();
    if(document.documentElement.scrollWidth>innerWidth)throw Error('overflow '+i);
    if(v==='fix'&&el('verdict').dataset.split==='true')throw Error('repair '+i)
    if(v==='none'&&el('rows').rows[0].cells[2].textContent!=studies[i].targets)throw Error('erase '+i)
   }}
  });
  console.log('All 132 support views pass.');
 }
 if (file==='Companion.html'){
  assert.ok(await p.locator('math').count()>1000);
  assert.equal(await p.locator('article').count(),10);
  assert.ok(!/EQREFZZ|\$\$/.test(await p.locator('body').innerText()));
  for(const s of await p.locator('nav a').all()){await s.click();assert.ok(await p.locator(new URL(p.url()).hash).count()===1);await p.goto('file://'+process.cwd()+'/'+file+'#top')}
 }
 if(['Read.html','Verification.html','Theorems.html','Companion.html','Loop.html','Atlas.html#4','Verifier.html','Bearing.html'].includes(file)){
  let links=await p.locator('a').evaluateAll(a=>a.map(x=>x.getAttribute('href').split('#')[0])); for(let u of links){if(!u||/^(https?:|codex:)/.test(u))continue;assert.ok(fs.existsSync(decodeURIComponent(u.replace('file://',''))),u)}
 }
 if(file==='Atlas.html#4'){
  for(let i=63;i>=0;--i){
   let m=await p.evaluate(i=>{S.value=i;render();return [...el('masks').children].reduce((k,b,n)=>k+(b.getAttribute('aria-pressed')==='true'?1<<n:0),0)},i);
   assert.equal(m,i);
  }
  await p.locator('#masks button').first().click();assert.equal(await p.locator('#s').inputValue(),'1');
  const downloaded=p.waitForEvent('download');await p.locator('#save').click();let d=await downloaded;let svg=fs.readFileSync(await d.path(),'utf8');assert.ok(svg.includes('width="8192"')&&svg.includes('circle'))
 }
}
console.log('Errors',errors);assert.deepEqual(errors,[])
}finally{await br.close()}
})().catch(e=>{console.error(e);process.exit(1)})
