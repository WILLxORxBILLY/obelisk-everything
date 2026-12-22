const {chromium}=require(process.env.PW_PATH||'playwright');
const assert=require('node:assert/strict'),fs=require('node:fs'),{pathToFileURL}=require('node:url'),path=require('node:path');
(async()=>{
 const b=await chromium.launch({headless:true,executablePath:process.env.CHROMIUM});
 try{
 const p=await b.newPage({viewport:{width:1440,height:1080},acceptDownloads:true}),err=[];
 p.on('pageerror',e=>{console.log(e.message);err.push(e.message)});
 await p.goto(pathToFileURL(path.resolve('index.html')).href);
 const click=sel=>p.locator(sel).click();
 async function snap(id){
   if(process.env.SNAP)await p.locator('#stage').screenshot({path:'/tmp/ob-boundary-'+id+'.png'});
   if(process.env.EXPORT){
     fs.mkdirSync('plates',{recursive:true});
     for(const ext of ['svg','png']){
       const [dl]=await Promise.all([p.waitForEvent('download'),click('#'+ext)]);
       let f='plates/'+id+'.'+ext;await dl.saveAs(f);
       if(ext=='png'){let a=fs.readFileSync(f);assert.equal(a.readUInt32BE(16),8200);assert.equal(a.readUInt32BE(20),5860)}
     }
   }
 }
 for(let n of [3,4]){
   await click('#center');await click(n==3?'#three':'#four');
   let q=2**n,m=q*q,N=m-1-2*n;
   assert.equal(await p.textContent('#cost'),m+'');await snap('triples-'+n);
   await click('#omit');
   assert.equal(await p.textContent('#cost'),q+'');
   assert.equal(await p.evaluate(()=>{for(let i=0;i<current().lines.length;i++){
    const el=document.querySelector('#sel');el.value=i;el.dispatchEvent(new Event('change'));
    if(id!==i||!document.querySelector('#read').textContent.includes('−I'))return false}return true}),true);
   await click('#memory');assert.equal(await p.locator('#stage circle').count(),q);
   await snap('floor-'+n);await click('#full');assert.equal(await p.locator('#stage circle').count(),m);
   await snap('full-'+n);
   await click('#outside');assert.equal(await p.evaluate(()=>hits.length),n==3?259:5109);
   await snap('outside-'+n);
   await click('#cards button:nth-child(3)');assert.equal(await p.evaluate(()=>hits.length),n==3?46:1047);
   await click('#cards button:nth-child(3)');await click('#center');await click('#full');
   console.log(n,'cells, all',N,'selectors, dimension counts and outside filters passed')
 }
 await p.setViewportSize({width:390,height:875});
 assert(await p.evaluate(()=>document.documentElement.scrollWidth<=390));
 assert.deepEqual(err,[]);console.log('Mobile width and browser checks passed.')
 }finally{await b.close()}
})().catch(e=>{console.error(e);process.exitCode=1})
