const {chromium}=require('playwright'),fs=require('fs'),p=require('path'),a=require('node:assert/strict');
(async()=>{
process.chdir(__dirname);if(!process.env.D){process.env.D=require('os').tmpdir();fs.mkdirSync(process.env.D+'/work',{recursive:true})}let br=await chromium.launch({channel:'chrome',headless:true});
try{
let tab=await br.newPage({viewport:{width:1450,height:1120}}),errors=[];
tab.on('pageerror',e=>errors.push(e.message));tab.on('request',r=>{if(!(r.url().startsWith('file:')||r.url().startsWith('data:')||r.url().startsWith('blob:')))errors.push(r.url())})
await tab.goto('file://'+p.resolve('Read.html'))
await tab.waitForTimeout(160)
a.deepEqual(errors,[])
for(let name of ['field','pairs']){let z=tab.locator('#'+name);await z.screenshot({path:process.env.D+'/work/'+name+'.png'})}
for(let spec of [['field',11],['field',12],['pairs',1],['pairs',127]]){
 const [id,n]=spec,fn='plates/'+id+'-'+n;
 const svg=await tab.evaluate(([id,n])=>{if(id=='field'){showOrder(n);return fieldView.exportSVG()}choose(n);return pairView.exportSVG()},spec)
 a.ok(svg.includes('8192')&&!/NaN|Infinity/.test(svg));fs.writeFileSync(fn+'.svg',svg)
 const encoded=await tab.evaluate(async svg=>{let im=new Image(),can=document.createElement('canvas');im.src=URL.createObjectURL(new Blob([svg],{type:'image/svg+xml'}));await im.decode();can.width=8192;can.height=im.naturalHeight;can.getContext('2d').drawImage(im,0,0);return can.toDataURL().split(',')[1]},svg)
 fs.writeFileSync(fn+'.png',Buffer.from(encoded,'base64'))
}
for(let w of [1440,821,740,390,320]){
 await tab.setViewportSize({width:w,height:960}); await tab.waitForTimeout(70)
 const width=await tab.evaluate(()=>document.documentElement.scrollWidth);a.ok(width<=w+1,JSON.stringify([w,width]))
 a.equal(await tab.locator('#pairs circle').count(),8)
 await tab.locator('#one').click();a.equal(await tab.innerText('#need'),'1 bit');await tab.locator('#two').click();a.equal(await tab.innerText('#both'),'0 bits')
 await tab.locator('#all').click();a.equal(await tab.innerText('#need'),'3 bits')
 await tab.locator('#last').click();a.equal(await tab.innerText('#signal'),'0 exactly')
 await tab.locator('#reveal').click();a.equal(await tab.innerText('#rank'),'110 / 110')
 console.log('PASS',w)
}
const cases=await tab.evaluate(()=>{
 let hist={}
 for(let m=1;m<=127;m++){
  choose(m);let k=m.toString(2).split('1').length-1,active=edges.filter(e=>m>>e[2]&1),p=assign(active)
  if(active.some(([x,y])=>p[x]==p[y])||active.length!=4*k)throw Error('coloring')
  let z=k+'-'+(Math.max(...p)+1);hist[z]=(hist[z]||0)+1
 }
 let designs=0
 for(index=0;index<data.length;index++){
  for(let j=0;j<=index+4;j++){
   showOrder(j);if(($('signal').textContent=='0 exactly')!=(j<index+4))throw Error('trigger')
   if($('field').querySelectorAll('g').length!=data[index].sites.length)throw Error('sites')
   designs++
  }
 }
 return [hist,designs]
})
a.deepEqual(cases[0],{'1-2':7,'2-2':21,'3-3':35,'4-3':21,'4-4':14,'5-4':21,'6-4':7,'7-8':1})
console.log('All menus and field projections checked',cases)
a.deepEqual(errors,[])
let files=await tab.locator('a').evaluateAll(s=>s.map(u=>u.getAttribute('href')).filter(x=>!x.startsWith('#')))
for(let x of files)a.ok(fs.existsSync(decodeURIComponent(x)),x)
console.log('Offline interaction tests passed')
}finally{await br.close()}
})()
