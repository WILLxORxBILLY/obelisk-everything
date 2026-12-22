"use strict";
const $=id=>document.getElementById(id),navy="#0e2b38",mint="#5ce1ca",amber="#ffad72",white="#fffdf0",dim="#8baeb9",gold="#ffe690",slate="#3e6575";
function line(a,b,c,t=1.5,dash=""){return '<line x1="'+a[0]+'" y1="'+a[1]+'" x2="'+b[0]+'" y2="'+b[1]+'" stroke="'+c+'" stroke-width="'+t+'" '+(dash?'stroke-dasharray="'+dash+'"':'')+' stroke-linecap="round"/>'}
function dot([x,y],r,c,b=navy,w=1.5){return '<circle cx="'+x+'" cy="'+y+'" r="'+r+'" fill="'+c+'" stroke="'+b+'" stroke-width="'+w+'"/>'}
function diamond([x,y],s){return '<path d="M'+x+','+(y-s)+' l'+s+','+s+' '+(-s)+','+s+' '+(-s)+','+(-s)+' Z" fill="'+amber+'" stroke="'+navy+'"/>'}
function textAt([x,y],s,c=white,fs=16,align="middle",weight=530,bg=navy){return '<text x="'+x+'" y="'+(y+fs*.34)+'" font-size="'+fs+'" font-weight="'+weight+'" text-anchor="'+align+'" fill="'+c+'" stroke="'+bg+'" stroke-width="3" paint-order="stroke">'+s+'</text>'}
function projection(v,a,b){let [x,y,z]=v,X=x*Math.cos(a)-z*Math.sin(a),Z=z*Math.cos(a)+x*Math.sin(a);return [X,y*Math.cos(b)+Z*Math.sin(b),Z*Math.cos(b)-y*Math.sin(b)]}
function fit(pts,[a,b],w,h,padx=35,pady=32){
 let v=pts.map(p=>projection(p,a,b)),xs=v.map(p=>p[0]),ys=v.map(p=>p[1]),xm=Math.min(...xs),ym=Math.min(...ys),dx=Math.max(...xs)-xm,dy=Math.max(...ys)-ym;
 let k=Math.min((w-2*padx)/Math.max(.01,dx),(h-2*pady)/Math.max(.01,dy));
 return v.map(([x,y,z])=>[w/2+(x-xm-dx/2)*k,h/2+(y-ym-dy/2)*k,z])
}
const edges=[[0,1],[0,2],[0,3],[1,2],[1,3],[2,3]],names="ABCD",tetra=[[1,1,-1],[-1,-1,-1],[1,-1,1],[-1,1,1]];
let axis=1,mask=63,phase=0,mode="free",pick=42,focus=0;
const graphStats=m=>{
 let cc=[0,1,2,3],best=8,cut=0;
 edges.forEach(([i,j],k)=>{if((m>>k)&1){let x=cc[i],y=cc[j];cc=cc.map(u=>u===x?y:u)}});
 for(let c=1;c<=7;c++){let s=edges.reduce((t,[i,j],k)=>t+((m>>k)&1&((c>>i)^(c>>j))),0);if(s<best){best=s;cut=c}}
 let g=new Set(cc).size;return {g,cut,best,blocks:2**g,size:2**(4-g)}
};
function buttons(id,key,val){$(id).querySelectorAll('button').forEach(b=>b.setAttribute("aria-pressed",String(Number(b.dataset[key])===val)))}
function charge(w,h,rot){
 let strings=["000","011","101","110"],p=fit(strings.map(s=>[+s[0],-s[1],+s[2]]),rot,w,h,66,44),out="",swap=[1,2,3].filter(x=>x!==axis);
 edges.forEach(([i,j])=>{let live=i===swap[0]&&j===swap[1];out+=line(p[i],p[j],live?amber:i===0?slate:"#639da9",live?5:1.7,i===0?"5 6":"")});
 p.forEach((pt,i)=>{let c=i===0?dim:i===axis?mint:amber;out+=dot(pt,17,c)+textAt(pt,i===0?"0":names[i-1],navy,16,"middle",700,c)+textAt([pt[0],pt[1]+(pt[1]>h/2?34:-34)],strings[i],white,16)});
 buttons("chargeButtons","v",axis);$("cs").innerHTML="<b>Hold "+names[axis-1]+"</b><span>"+names[swap[0]-1]+" ↔ "+names[swap[1]-1]+"</span><span>Self-update → "+names[axis-1]+"</span><span>Self-XOR → 000</span>";return out
}
function net(w,h,rot){
 let p=fit(tetra,rot,w,h,46,36),out="",s=graphStats(mask);
 edges.forEach(([i,j],k)=>{let on=(mask>>k)&1,cross=((s.cut>>i)^(s.cut>>j))&1;if(on)out+=line(p[i],p[j],cross?amber:mint,cross?4:3);});
 p.forEach((pt,i)=>{let c=(s.cut>>i)&1?amber:mint;out+=dot(pt,18,c)+textAt(pt,names[i],navy,17,"middle",700,c)});
 buttons("netButtons","m",mask);$('edges').querySelectorAll("button").forEach((b,i)=>b.setAttribute("aria-pressed",String(!!(mask&(1<<i)))));
 $("ns").innerHTML="<b>"+s.g+" component"+(s.g===1?"":"s")+"</b><span>Minimum cut "+s.best+"</span><span>"+(s.best===0?"Disconnected":s.best===3?"Correct 1 error":"Correct 0 errors")+"</span><span>"+s.blocks+" sectors × "+s.size+" levels</span>";return out
}
const bits=x=>[(x&7)-3.5,((x>>3)&7)-3.5,((x>>6)-1.5)*1.75];
function B(x,y){let k=0;for(let i=0;i<8;i++)k^=(x>>i)&(y>>(i^1))&1;return k}
function tables(){return mode==="linear"?data.linear[pick].triples:mode==="free"?data.spreads[pick*2]:data[mode]}
function words(w,h,rot){
 const all=tables(),u=all[focus],a=all.filter(t=>B(t[0],t[1])),hi=new Set(u.slice(0,3)),s=new Set(a.flatMap(t=>t.slice(0,3)));
 const P=fit(Array.from({length:256},(_,i)=>bits(i)),rot,w,h,37,26);let out="";
 if(mode==="free"||mode==="linear"){
 for(let t of all)if(!B(t[0],t[1]))for(let i=0;i<3;i++)out+=line(P[t[i]],P[t[(i+1)%3]],"#956851",.85,"3 4")
 }
 let pts=Array.from({length:255},(_,i)=>i+1).sort((a,b)=>P[a][2]-P[b][2]);
 for(let x of pts){let r=3.1+.14*P[x][2];out+=s.has(x)?dot(P[x],r,mint,navy,.68):diamond(P[x],r+1.9)}
 for(let i=0;i<3;i++)out+=line(P[u[i]],P[u[(i+1)%3]],white,1.9);
 for(let i of hi){out+=dot(P[i],8.3,"none",white,2.6)}
 $("activeout").textContent=a.length;$("which").textContent=(focus+1)+" / "+all.length;$("focus").max=all.length;$("focus").value=focus+1;
 $("triple").textContent=u.slice(0,3).join(" ⊕ ")+" = 0";
 $('ws').innerHTML="<b>"+a.length+" active</b><span>"+(all.length-a.length)+" inactive</span><span>Selected pairing "+B(u[0],u[1])+"</span><span>"+(mode==="weighted"?"Probability 1/"+(u[3]==2?"85":"170"):mode==="uniform"?"Degree 2":mode==="linear"?"Polar rank "+2*pick:"255 words, each once")+"</span>";return out
}
function T(x){return ((x&3)<<2)^(x&12)^((x&12)>>2)}
const cover=data.petersen,adj=(i,j)=>i!==j&&cover.active[i].some(x=>cover.active[j].includes(x)),outer=["01","23","04","12","34"].map(v=>cover.active_vertex_pairs.findIndex(p=>p.join("")===v)),inner=outer.map(i=>cover.active.findIndex((t,j)=>!outer.includes(j)&&adj(i,j)));
function pet(w,h,rot){
 let tr=x=>phase===0?x:phase===1?T(x):T(T(x)),pp=[],out="";
 for(let i=0;i<5;i++){let t=-Math.PI/2+i*2*Math.PI/5;pp[outer[i]]=[1.5*Math.cos(t),Math.sin(t),.43];pp[inner[i]]=[.74*Math.cos(t),.49*Math.sin(t),-.43]}
 let p=fit(pp,rot,w,h,30,26),labels=[];
 for(let i=0;i<p.length;i++)for(let j=i+1;j<p.length;j++)if(adj(i,j)){
 let a=p[i],b=p[j],hi=i===0,c=hi?amber:"#72b3bd",num=tr(cover.active[i].find(x=>cover.active[j].includes(x)));
 out+=line(a,b,c,hi?3:1.8);let t=inner.includes(i)&&inner.includes(j)?.28:.5;
 labels.push(textAt([a[0]+(b[0]-a[0])*t,a[1]+(b[1]-a[1])*t],num,hi?amber:white,14,"middle",600))
 }
 out+=labels.join("");p.forEach((x,i)=>{out+=dot(x,i===0?9:6.4,i===0?amber:mint,navy,1.5)});
 buttons("pButtons","v",phase);$("ps").innerHTML="<b>"+["Original","Apply T","Apply T²"][phase]+"</b><span>{"+cover.active[0].map(tr).join(", ")+"}</span><span>Pairing "+B(tr(1),tr(2))+"</span><span>10 triples · 15 words</span>";return out
}
const views={};
function mount(id,fn,init){
 let s=$(id),r=init.slice(),hold=null;
 function paint(){let w=s.getBoundingClientRect().width<520?442:764,h=id==="words"||id==="pet"?357:292;
  s.setAttribute("viewBox","0 0 "+w+" "+h);s.innerHTML=fn(w,h,r)}
 s.tabIndex=0;s.onpointerdown=e=>{hold=[e.clientX,e.clientY,...r];s.setPointerCapture(e.pointerId)};
 s.onpointermove=e=>{if(!hold)return;r=[hold[2]+.009*(e.clientX-hold[0]),hold[3]+.009*(e.clientY-hold[1])];paint()};
 s.onpointerup=s.onlostpointercapture=()=>hold=null;
 s.onkeydown=e=>{if(e.key==="Home")r=init.slice();else if(e.key.startsWith("Arrow"))r[+(e.key==="ArrowUp"||e.key==="ArrowDown")]+=e.key==="ArrowUp"||e.key==="ArrowRight"?.12:-.12;else return;e.preventDefault();paint()};
 let action=s.closest(".vis").querySelector(".actions");
 function add(title,callback){let x=document.createElement("button");x.textContent=title;x.onclick=callback;action.appendChild(x)}
 function vector(){let v=s.cloneNode(true);v.setAttribute("width",8192);v.setAttribute("height",Math.round(8192*s.viewBox.baseVal.height/s.viewBox.baseVal.width));v.setAttribute("font-family","system-ui,sans-serif");v.insertAdjacentHTML("afterbegin",'<rect width="100%" height="100%" fill="'+navy+'"/>');return new XMLSerializer().serializeToString(v)}
 add("Reset view",()=>{r=init.slice();paint()});add("Save SVG",()=>{let a=document.createElement("a");a.href=URL.createObjectURL(new Blob([vector()],{type:"image/svg+xml"}));a.download=id+".svg";a.click();setTimeout(()=>URL.revokeObjectURL(a.href),5000)});
 views[id]={paint,vector,reset(){r=init.slice();paint()}};paint();
}
$("chargeButtons").onclick=e=>{if(e.target.dataset.v){axis=+e.target.dataset.v;views.charge.paint()}};
$("netButtons").onclick=e=>{if(e.target.dataset.m){mask=+e.target.dataset.m;views.net.paint()}};
edges.forEach(([i,j],k)=>{let b=document.createElement("button");b.textContent=names[i]+names[j];b.onclick=()=>{mask^=1<<k;views.net.paint()};$("edges").querySelector(".buttons").append(b)});
function choose(m,n){mode=m;pick=n;$("mode").value=m;$("pick").max=m==="linear"?4:42;$("pick").value=n;$("picklabel").style.display=m==="free"||m==="linear"?"flex":"none";focus=Math.max(0,tables().findIndex(t=>!B(t[0],t[1])));views.words.paint()}
$("mode").onchange=e=>choose(e.target.value,e.target.value==="linear"?1:42);
$("pick").oninput=e=>choose(mode,+e.target.value);$("focus").oninput=e=>{focus=+e.target.value-1;views.words.paint()};
$("pButtons").onclick=e=>{if(e.target.dataset.v){phase=+e.target.dataset.v;views.pet.paint()}};
mount("charge",charge,[.28,.24]);mount("net",net,[.22,-.32]);mount("words",words,[.57,.63]);mount("pet",pet,[.09,-.05]);choose("free",42);
window.onresize=()=>Object.values(views).forEach(v=>v.paint())

const triads=data.groups.flat(),{partitions,blocks}=data.packings;
let example=0,trio=5;
function companionSet(index,i){
 return blocks[partitions[index].find(k=>blocks[k].includes(i))]
}
function tower(w,h,rot){
 const P=fit(Array.from({length:256},(_,i)=>bits(i)),rot,w,h,38,24),selected=triads[trio],others=companionSet(example,trio).filter(k=>k!==trio);
 let out="",pts=Array.from({length:255},(_,i)=>i+1);
 for(let x of pts)out+=dot(P[x],1.95+P[x][2]*.1,"#537887",navy,.3)
 const colours=["#79d3ff","#eea9fb","#67efd3","#f0df87",amber];
 for(let [i,k] of others.concat(trio).entries()){
  let r=triads[k];
  for(let j=0;j<3;j++)out+=line(P[r[j]],P[r[(j+1)%3]],colours[i],i===4?2.6:1.5,i===4?"":"6 3")
 }
 for(let [i,k] of others.entries())for(let x of triads[k])out+=dot(P[x],5.1,colours[i],navy,1.2);
 for(let x of selected)out+=dot(P[x],7,amber,white,2.4);
 $("configout").textContent=(example+1)+" / 120";$("triout").textContent=(trio+1)+" / 85";
 $("familyresult").innerHTML="<b>{"+selected.join(", ")+"}</b><span>"+others.map(k=>"{"+triads[k].join(", ")+"}").join(" &nbsp; ")+"</span>";
 return out
}
$("config").oninput=e=>{example=+e.target.value-1;views.tower.paint()};
$("tri").oninput=e=>{trio=+e.target.value-1;views.tower.paint()};
$("swap").onclick=()=>{
 let original=companionSet(example,trio);
 do{example=(example+1)%120}while(companionSet(example,trio)===original);
 $("config").value=example+1;views.tower.paint()
};
mount("tower",tower,[-.32,.53]);
const J0=x=>((x&51)<<2)^(x&204)^((x&204)>>2);
const triples=triads.map(([x])=>[x,J0(x),J0(J0(x))]);
const comparisons=(i,j)=>triples[i].map(x=>triples[j].map(y=>B(x,y)));
const tabSize=t=>t.flat().reduce((a,b)=>a+b,0);
const typeAt=k=>(Math.floor(k/3)+k%3)%3;
const cellName=k=>"( "+(Math.floor(k/3)+1)+", "+(k%3+1)+" )";
for(let i=0;i<9;i++)for(let j=i+1;j<9;j++)$("testpair").add(new Option(cellName(i)+" + "+cellName(j),[i,j].join(",")));
$("testpair").onchange=()=>views.cross.paint();
function cross(w,h,rot){
 const sel=$("testpair").value.split(",").map(Number);

 const i=+$('first').value,j=+$('second').value,A=triples[i],Z=triples[j],M=comparisons(i,j),total=tabSize(M);
 let w0=w*.52,t=w<500?33:47,cx=(w+w0)*.5+10,cy=h/2+15,sz=w<500?16:19,part="";
 const coords=[-1,1].flatMap(s=>[-1,0,1].map(k=>[1.56*s,1.53*k,.65*(1-2*Math.abs(k))*s]));
 const pts=fit(coords,rot,w0,h,36,45);
 for(let u=0;u<3;u++)for(let v=0;v<3;v++){
  let on=M[u][v],x=cx+(v-1)*t,y=cy+(u-1)*t;
  if(on)part+=line(pts[u],pts[v+3],white,2.1);
  part+=dot([x,y],t*.35,on?"#247967":"#1b4353",sel.includes(3*u+v)?gold:navy,2.4);
  part+=textAt([x,y],on,white,sz,"middle",600,on?"#247967":"#1b4353");
 }
 for(let u=0;u<3;u++){
  part+=textAt([cx-t*2.02,cy+(u-1)*t],A[u],mint,sz)+textAt([cx+(u-1)*t,cy-1.99*t],Z[u],amber,sz);
 }
 for(let k of [0,1,2,3,4,5].sort((a,b)=>pts[a][2]-pts[b][2])){
  part+=dot(pts[k],w<500?18:22,k<3?mint:amber,navy,2);
  part+=textAt(pts[k],A.concat(Z)[k],navy,sz,'middle',620,k<3?mint:amber);
 }
 let known=sel.map(k=>M.flat()[k]);
 $("recover").textContent=known.join(" · ")+"   /   "+(typeAt(sel[0])!==typeAt(sel[1])?"All nine entries determined":known[0]?"Six positives certain, positions ambiguous":"Both zero and six positives possible");
 $('crossresult').innerHTML="<b>"+total+" of 9 positive</b><span>p = "+M[0][0]+" &nbsp; q = "+M[0][1]+"</span><span>"+(total?"4 coherent levels · 1 sector":"16 classical labels · 16 sectors")+"</span>";
 return part;
}
function options(omit=-1){return triples.map((r,i)=>i===omit?"":'<option value="'+i+'">'+r.join(" · ")+'</option>').join("")}
function choosePair(i,j){
 $("first").value=i;$("second").innerHTML=options(i);$("second").value=j===i?(i+1)%85:j;
 if(views.cross)views.cross.paint()
}
$("first").innerHTML=options();choosePair(0,5);
$("first").onchange=()=>choosePair(+$("first").value,+$("second").value);
$("second").onchange=()=>views.cross.paint();
for(let n of [0,6])$(n?"gosix":"gozero").onclick=()=>{
 let i=+$("first").value,j=+$("second").value;
 do{j=(j+1)%85}while(j===i||tabSize(comparisons(i,j))!==n)
 choosePair(i,j)
};
mount("cross",cross,[-.2,.09]);

let legs=4,anchor=false;
function survivorData(n,extra){
 const arr=Array.from({length:1<<n},(_,i)=>Array.from({length:n},(_,j)=>((i>>j)&1)?1:-1));
 const classes=new Map();
 arr.forEach((s,i)=>{
  let key=[s.reduce((a,b)=>a+b,0),...s.slice(1).map(v=>v*s[0]),extra?s[0]:0].join();
  if(!classes.has(key))classes.set(key,[]);classes.get(key).push(i);
 });
 return [arr,[...classes.values()]]
}
function survivors(w,h,rot){
 const [S,blocks]=survivorData(legs,anchor),pairs=blocks.filter(g=>g.length===2),index=S.map((_,i)=>pairs.findIndex(g=>g.includes(i)));
 const P=fit(S.map(s=>[s[0],s[1],legs===4?2*s[2]+s[3]:legs===3?s[2]:0]),rot,w,h,52,39);
 let out="",cs=[amber,mint,"#c193fa"],font=w<500?14:16;
 for(let [i,[x,y]] of pairs.entries())out+=line(P[x],P[y],cs[i],2.4);
 for(let i of S.map((_,i)=>i).sort((a,b)=>P[a][2]-P[b][2])){
  const c=index[i]<0?"#457081":cs[index[i]],p=P[i],r=legs*font*.4+5;
  out+='<rect x="'+(p[0]-r)+'" y="'+(p[1]-14)+'" width="'+(2*r)+'" height="28" rx="14" fill="'+c+'" stroke="'+navy+'" stroke-width="1.3"/>';
  out+=textAt(p,S[i].map(x=>x===1?"+":"−").join(""),index[i]<0?white:navy,font,"middle",600,c)
 }
 for(let b of $("legs").querySelectorAll('button'))b.setAttribute('aria-pressed',+b.dataset.n===legs);
 $("anchor").setAttribute('aria-pressed',anchor);
 $("outstatus").innerHTML="<b>"+blocks.length+" distinct reports</b><span>"+(blocks.length-pairs.length)+" singletons</span><span>"+pairs.length+" doublet"+(pairs.length===1?"":"s")+"</span><span>"+(pairs.length?"Minimum coherent size 2":"Classical labels suffice")+"</span>";
 return out
}
$("legs").onclick=e=>{if(e.target.dataset.n){legs=+e.target.dataset.n;views.survivors.paint()}};
$("anchor").onclick=()=>{anchor=!anchor;views.survivors.paint()};
mount("survivors",survivors,[-.59,.16]);
