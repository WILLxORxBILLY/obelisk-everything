const {chromium}=require('playwright'),fs=require('fs'),p=require('path'),a=require('node:assert/strict');
(async()=>{
process.chdir(p.resolve(__dirname,'..'));fs.mkdirSync('output/pdf',{recursive:true});fs.mkdirSync('plates',{recursive:true});
let br=await chromium.launch({channel:'chrome',headless:true});
try{
let t=await br.newPage({viewport:{width:1330,height:970}}),err=[];
t.on('pageerror',e=>err.push(e.message));t.on('request',r=>{if(!/^(file|data|blob):/.test(r.url()))err.push(r.url())});
await t.goto('file://'+p.resolve('Read.html'));await t.waitForTimeout(160);a.deepEqual(err,[]);
await t.emulateMedia({media:'print'});
let bounds=await t.evaluate(()=>[...document.querySelectorAll('.page')].map(e=>Math.round(e.querySelector('footer').getBoundingClientRect().top-e.querySelector('footer').previousElementSibling.getBoundingClientRect().bottom)));
console.log('Clearance in print',bounds);
await t.pdf({path:'output/pdf/Foundations.pdf',printBackground:true,preferCSSPageSize:true,outline:true,tagged:true});
await t.emulateMedia({media:'screen'});
for(let w of [1260,820,600,390,320]){
 await t.setViewportSize({width:w,height:912});await t.waitForTimeout(90);
 let sz=await t.evaluate(()=>document.documentElement.scrollWidth);a.ok(sz<=w+1,JSON.stringify([w,sz]));
 for(let sel of ['#chargeButtons [data-v="2"]','#netButtons [data-m="41"]','#pButtons [data-v="2"]'])await t.locator(sel).click();
 a.ok((await t.innerText('#ns')).includes('Minimum cut 1'));a.ok((await t.innerText('#cs')).includes('Hold B'));a.ok((await t.innerText('#ps')).includes('Pairing 0'));
 await t.locator('#mode').selectOption("uniform");a.ok((await t.innerText('#ws')).includes('170 active'));
 await t.locator('#mode').selectOption("weighted");a.ok((await t.innerText('#ws')).includes('90 active'));
 await t.locator('#mode').selectOption("linear");a.ok((await t.innerText('#ws')).includes('64 active'));
 await t.locator('#mode').selectOption("free");a.ok((await t.innerText('#ws')).includes('84 active'));
 for(let id of ['charge','pet','words','net','tower','cross','survivors']){let plot=t.locator('#'+id),v=await plot.innerHTML();await plot.press('ArrowLeft');a.notEqual(await plot.innerHTML(),v);await plot.press('Home')}
 await t.locator('#gozero').click();a.ok((await t.innerText('#crossresult')).includes('16 classical'));
 await t.locator('#gosix').click();a.ok((await t.innerText('#crossresult')).includes('4 coherent'));
 await t.locator('#first').selectOption("73");a.equal(await t.locator('#second option').count(),84);
 await t.locator('#anchor').click();a.ok((await t.innerText('#outstatus')).includes('Classical labels'));
 await t.locator('#anchor').click();a.ok((await t.innerText('#outstatus')).includes('3 doublets'));
 let before=await t.innerText('#familyresult');await t.locator('#swap').click();
 a.notEqual(await t.innerText('#familyresult'),before);
 a.ok((await t.evaluate(()=>document.documentElement.scrollWidth))<=w+1);
 console.log('PASS width',w);
}
await t.setViewportSize({width:1250,height:960});await t.waitForTimeout(120);
console.log(await t.evaluate(()=>{
 function ok(c){if(!c)throw Error('data mismatch')}
 for(let m=0;m<64;m++){
  let st=graphStats(m),words=new Set();
  for(let x=0;x<16;x++)words.add(edges.map(([i,j],k)=>((m>>k)&1)&((x>>i)^(x>>j))).join(''));
  ok(words.size===st.size);mask=m;views.net.paint()
 }
 for(let m of ['linear','free','weighted','uniform']){
  let end=m==="linear"?5:m==="free"?43:1;
  for(let i=0;i<end;i++){choose(m,i);let t=tables(),points=new Set(t.flatMap(r=>r.slice(0,3)));ok(points.size===255);ok(t.every(([x,y,z])=>(x^y)===z));let k=t.filter(r=>B(r[0],r[1])).length;
   ok(k===(m==="linear"?[0,64,32,48,40][i]:m==="free"?2*i:m==="weighted"?90:170))
  }
 }
 for(let i=0;i<3;i++){phase=i;views.pet.paint();ok($("pet").querySelectorAll("line").length===15)}
 for(let i=0;i<16;i++)for(let j=0;j<16;j++)ok(B(i,j)===B(T(T(i)),T(j)))
 ok(inner.length===new Set(inner).size&&!inner.includes(-1));ok(outer.length===5);
 for(let j=0;j<120;j++){
  example=j;trio=j%85;views.tower.paint();ok($("tower").querySelectorAll("line").length===15);
  let payers=new Set();
  for(let block of partitions[j]){let q=blocks[block].flatMap(i=>triads[i]);ok(q.length===15&&q.every(x=>q.every(y=>!B(x,y))));for(let x of q)payers.add(x)}
  ok(payers.size===255);
 }
 for(let i=0;i<85;i++)ok(new Set(partitions.map((_,j)=>companionSet(j,i))).size===5);
 choosePair(0,6);
 let solved=0;
 for(let j=0;j<36;j++){
  $("testpair").selectedIndex=j;views.cross.paint();
  if($("recover").textContent.includes("All nine"))solved++;
  else ok($("recover").textContent.includes("Both zero and six"));
  ok($("cross").querySelectorAll('circle[stroke="'+gold+'"]').length===2)
 }
 ok(solved===27);$("testpair").selectedIndex=0;
 for(let n of [2,3,4])for(let extra of [false,true]){
   let [s,b]=survivorData(n,extra);ok(s.length===2**n&&b.length===(extra?2**n:[0,0,3,8,13][n]));
   legs=n;anchor=extra;views.survivors.paint();ok($('survivors').querySelectorAll('line').length===s.length-b.length)
 }
 legs=4;anchor=false;
 let count=[0,0];
 for(let i=0;i<85;i++)for(let j=i+1;j<85;j++){
  let t=comparisons(i,j),c=tabSize(t);ok(c===0||c===6);
  count[c/6]++;
  ok(t.every((row,k)=>row.every((b,l)=>b===t[0][(k+l)%3])));
 }
 ok(count.join()==="850,2720");choosePair(0,5);
 example=0;trio=5;$('config').value=1;
 axis=1;mask=63;phase=0;choose("free",42);
 for(let v of Object.values(views))v.reset();
 return 'PASS 64 graphs, 43 spreads, five linear families, two covers, three pencil states, 256 offsets, 120 regroupings, 3570 pairs, 36 readout choices and six outlet states'
}));
if(!process.env.QUICK){
for(let id of ['charge','net','words','pet','tower','cross','survivors']){
 let v=await t.evaluate(id=>views[id].vector(),id);
 a.ok(!/NaN|Infinity|undefined/.test(v));fs.writeFileSync('plates/'+id+'.svg',v);
 let r=await t.evaluate(async s=>{let img=new Image(),c=document.createElement('canvas');img.src=URL.createObjectURL(new Blob([s],{type:'image/svg+xml'}));await img.decode();c.width=img.naturalWidth;c.height=img.naturalHeight;c.getContext("2d").drawImage(img,0,0);return [c.width,c.height,c.toDataURL().split(',')[1]]},v);
 a.equal(r[0],8192);fs.writeFileSync('plates/'+id+'.png',Buffer.from(r[2],'base64'));console.log('Plate',id,r[0],r[1])
}
}
let f=await t.locator('a').evaluateAll(aa=>aa.map(r=>r.getAttribute('href')).filter(x=>!x.startsWith('#')));
for(let x of f)a.ok(fs.existsSync(decodeURIComponent(x.split('#')[0])),x);
a.deepEqual(err,[]);a.ok(bounds.every(x=>x>6));console.log("PASS print clearances, links and offline controls");
}finally{await br.close()}
})()
