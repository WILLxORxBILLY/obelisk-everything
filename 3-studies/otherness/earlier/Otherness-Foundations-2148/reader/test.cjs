const {chromium}=require('playwright'),fs=require('fs'),p=require('path'),a=require('node:assert/strict');
(async()=>{
process.chdir(p.resolve(__dirname,'..'));fs.mkdirSync('output/pdf',{recursive:true});fs.mkdirSync('plates',{recursive:true});
let br=await chromium.launch({channel:'chrome',headless:true});
try{
let t=await br.newPage({viewport:{width:1330,height:970}}),err=[];
t.on('pageerror',e=>err.push(e.message));t.on('request',r=>{if(!/^(file|data|blob):/.test(r.url()))err.push(r.url())});
await t.goto('file://'+p.resolve('Read.html'));await t.waitForTimeout(160);a.deepEqual(err,[]);
await t.emulateMedia({media:'print'});
let bounds=await t.evaluate(()=>[...document.querySelectorAll('.page')].map(e=>Math.round(e.querySelector('footer').getBoundingClientRect().top-Math.max(...[...e.children].filter(x=>x.tagName!=='FOOTER').map(x=>x.getBoundingClientRect().bottom)))));
console.log('Clearance in print',bounds);
await t.pdf({path:'output/pdf/Foundations.pdf',printBackground:true,preferCSSPageSize:true,outline:true,tagged:true});
await t.emulateMedia({media:'screen'});
const ids=["graph","gauge","reset","phase","seeds","conference","wave","raw"];
for(let w of [1260,820,600,390,320]){
 await t.setViewportSize({width:w,height:912});await t.waitForTimeout(110);
 let sz=await t.evaluate(()=>document.documentElement.scrollWidth);a.ok(sz<=w+1,JSON.stringify([w,sz]));
 for(let id of ids){
  let v=t.locator("#"+id),s=await v.innerHTML();await v.press("ArrowUp");a.notEqual(s,await v.innerHTML());await v.press("Home");
 }
 await t.selectOption("#sites","8");await t.selectOption("#epoch","7");await t.selectOption("#anchors","1");
 a.ok((await t.innerText("#seedsInfo")).includes("0.433611"));a.ok((await t.innerText("#rawInfo")).includes("0.5000"));
 await t.selectOption("#sites","6");await t.selectOption("#epoch","6");await t.selectOption("#anchors","0");
}
await t.setViewportSize({width:1290,height:950});await t.waitForTimeout(120);
console.log(await t.evaluate(()=>{
 const ok=(t,m)=>{if(!t)throw Error(m)};
 for(let i of [0,2,3,1]){
   $("move").value=i;views.gauge.paint();ok($("gauge").querySelectorAll("line").length===7,"gauge");
 }
 for(let i=0;i<9;i++){
  $("steps").value=i;views.graph.paint();ok($("graphInfo").textContent.includes("→ "+[1,2,4,6,9,11,13,14,15][i]),"counts");
 }
 for(let j=0;j<5;j++){
   $("depth").value=j;views.reset.paint();
   ok($("resetInfo").textContent.includes("4 / "+[5,4,3,2,1][j]),"reset count");
 }
 ok($("resetInfo").textContent.includes("001 / 000"),"reset split");
 for(let j of [6,7]){
  $("epoch").value=j;$("best").click();
  ok(Math.abs(+$("seedsInfo").querySelector("b").textContent.split(" ")[1]-polar[j].upper)<1e-6,"mixture");
  for(let stop of [0,1000]){$("ratio").value=stop;views.seeds.paint();ok(+$("seedsInfo").querySelector("b").textContent.split(" ")[1]<polar[j].upper,"one seed")}
 }
 $("epoch").value=6;$("best").click();
 for(let v of Object.values(views))v.reset();
 return "PASS reachable questions, reset, optimum and both extreme mixtures"
}));
if(!process.env.QUICK){
for(let id of ids){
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
