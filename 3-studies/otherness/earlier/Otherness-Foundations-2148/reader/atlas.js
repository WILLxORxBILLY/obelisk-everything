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

const seq=n=>Array.from({length:n},(_,i)=>i), violet="#c7adff";
const label=(p,l,c=mint,r=14)=>dot(p,r,c)+textAt(p,l,navy,r+1,"middle",700,c);
function info(id,...values){$(id+"Info").innerHTML=values.map((s,i)=>i?"<span>"+s+"</span>":"<b>"+s+"</b>").join("")}
function view(id,fn,init){
 mount(id,fn,init);
 $(id).closest(".vis").querySelectorAll("input,select").forEach(x=>x.oninput=()=>views[id].paint());
}
function halves(w,h,rot,xyz,draw){
 const pts=fit(xyz,rot,w/2,h-34,26,26);
 return [0,1].map(j=>draw(pts.map(([x,y,z])=>[x+j*w/2,y+32,z]),j,j*w/2+w/4)).join("")+line([w/2,12],[w/2,h-12],slate,1);
}
function pairs(n,k,en){return seq(n).flatMap(i=>seq(n).filter(j=>i<j&&(en||!i)&&i+j-1<=k).map(j=>[i,j]))}
function graph(w,h,rot){
 const n=+$("sites").value;
 $("steps").max=2*n-4;
 const k=+$("steps").value,u=Math.min(k+1,n-2);
 let counts=[],v=seq(n).map(i=>[Math.sin(2*Math.PI*i/n),-Math.cos(2*Math.PI*i/n),i%2?.39:-.39]);
 let out=halves(w,h,rot,v,(p,en,c)=>{
 let e=pairs(n,k,en),s=textAt([c,18],(en?"All controls":"First disabled")+"  ·  "+e.length,white,17);
 counts.push(e.length);
 for(let [a,b] of e.reverse())s+=line(p[a],p[b],a===0?mint:amber,a===0?3.5:2,a?"6 4":"");
 p.forEach((x,i)=>s+=label(x,i+1,i===0?gold:i<=k+1?mint:dim,n===8?12:14));return s});
 info("graph","Budget "+k,"Questions "+counts.join(" → "),"Both need "+(2**(u%2))+" flag value"+(u%2?"s":"")+" × "+(2**Math.floor(u/2))+" coherent level"+(u>1?"s":""));
 return out
}
function phase(w,h,rot){
 let m=+$("readout").value,c=[mint,amber,violet,gold],a=seq(16).map(i=>[i%4,i>>2]),v=a.map(([x,y])=>[x-1.5,-.88*((x+y)%4-1.5),y-1.5]);
 let p=fit(v,rot,w,h,39,32),s="",t=seq(16).sort((i,j)=>p[i][2]-p[j][2]),key=(x,y)=>m===2?(x+y)%2:(x%2)*2+y%2;
 for(let i of t)if((i%4)<2)s+=line(p[i],p[i+2],c[key(...a[i])],2.3,"6 4");
 for(let i of t){let [x,y]=a[i];s+=label(p[i],""+x+y,c[key(x,y)],15)}
 info("phase",["Local phases","Parities + total","Total alone"][m],["16","8","4"][m]+" distinct readouts",m===2?"2 comparison classes":"4 comparison classes");return s
}
function step(state,q,extra){return state===4?4:state===0?q:state===q?(extra?4:0):6-state-q}
function follow(start,v,extra){
 let a=start,ans=[];
 for(let q of [1,1,2,1].slice(0,v)){ans.push(+(a>0&&a<4&&a!==q));a=step(a,q,extra)}
 return [a,ans.slice(1).map((b,i)=>b^ans[i]).join("")||"–"]
}
function reset(w,h,rot){
 let k=+$("depth").value,xyz=[[0,-1.3,.1],[-1.18,-.12,-.38],[1.18,-.12,-.38],[0,.2,1.24],[0,1.26,-.65]],counts=[],changes=[];
 let s=halves(w,h,rot,xyz,(p,j,c)=>{
   let m=4+j,q=seq(m).map(i=>follow(i,k,j)[0]),a=follow(0,k,j);
   let z=textAt([c,18],m+" states   ·   "+new Set(q).size+" left",white,17);
   counts.push(new Set(q).size);changes.push(a[1]);
   for(let i=0;i<m;i++){
    let n=q.filter(o=>o===i).length;
    if(n)z+=dot(p[i],17+3*n,navy,i===a[0]?amber:mint,2.4);
    z+=label(p[i],"0XZYE"[i],i===a[0]?amber:n?mint:dim,14)
   }return z;
 });
 info("reset","Word "+("XXZX".slice(0,k)||"∅"),"Starts at 0 · changes "+changes.join(" / "),"Surviving states "+counts.join(" / "));return s
}
function conference(w,h,rot){
 const n=+$("size").value,t=(1+Math.sqrt(5))/2,u=1-t;
 const six=[[0,1,1,1,1,1],[-1,0,1,-1,-1,1],[-1,-1,0,t,u,0],[-1,1,-t,0,0,-u],[-1,1,-u,0,0,-t],[-1,-1,0,u,t,0]];
 const mat=n===6?six:seq(n).map(i=>seq(n).map(j=>i===j?0:!i?1:!j?-1:[1,2,4].includes((j-i+7)%7)?1:-1));
 let a=seq(n*n).map(x=>[x%n,Math.floor(x/n)]),v=a.flatMap(([x,z])=>[0,1].map(h=>[x,-1.26*h*mat[z][x],z])),p=fit(v,rot,w,h,31,24),s="";
 for(let i=0;i<n;i++)s+=line(p[2*i],p[2*(i+n*n-n)],slate,1)+line(p[2*i*n],p[2*(i*n+n-1)],slate,1);
 seq(n*n).sort((i,j)=>p[2*i][2]-p[2*j][2]).forEach(i=>{
   let [x,y]=a[i],z=mat[y][x],c=Math.abs(z)===1?(z>0?mint:amber):violet;
   if(z)s+=line(p[2*i],p[2*i+1],c,3)+dot(p[2*i+1],5.9,c,navy,1);
   else s+=dot(p[2*i],3.5,white)
 });
 info("conference",n+" × "+n,"AAᵀ = "+(n-1)+"I",n===6?"2 full rows at unit magnitude":"8 full rows at unit magnitude");return s
}
function wave(w,h,rot){
 let a=+$("weight").value/100,x=+$("lag").value,b=Math.sqrt(1-a),c=Math.sqrt(a);
 let v=[[0,0,0],[b,0,c],[0,-b,c],[0,b,c],[-b,0,c]];
 let p=fit(v,rot,w,h,92,45),s="";
 for(let i of [4,3,2,1]){
 let o=p[i],d=i===x+1&&x===1||x===2&&i===4?amber:i===1?gold:mint;
 let ox=o[0]<w/2?-1:1;
 s+=line(p[0],o,d,3.2)+dot(o,8,d)+textAt([o[0]+ox*17,o[1]],["","v(0)","v(1)","v(−1)","v(2)"][i],d,17,ox<0?"end":"start")
 }
 s+=dot(p[0],5,white);
 let R=4*a*(1-a),D=x===1?R/2:R,A=x===1?1-a*a:R;
 info("wave","h = "+a.toFixed(2),"D² = "+(D*D).toFixed(4),"A R = "+(R*A).toFixed(4),"R = "+R.toFixed(4));return s
}
function raw(w,h,rot){
 const f=[[4,7,8],[6,10,10],[9,12,14]],v=+$("shift").value/100,k=+$("anchors").value;
 let arr=seq(9).map(i=>[i%3,Math.floor(i/3)]),delta=(x,z)=>v*(k?(!x||!z?0:x===z?-.5:.5):(!x===!z?-.125:.125));
 let coord=arr.flatMap(([x,z])=>[0,1].map(b=>[x-1,-.19*(f[z][x]+b*delta(x,z)-9),z-1]));
 let p=fit(coord,rot,w,h,38,39),s="";
 for(let i=0;i<9;i++){
   for(let j of [i%3<2?i+1:-1,i+3])if(j>=0&&j<9)s+=line(p[2*i+1],p[2*j+1],slate,1.7);
 }
 arr.forEach(([x,z],i)=>{let a=p[2*i+1],d=delta(x,z),c=d<0?amber:d>0?mint:dim;
   s+=dot(a,6,c)+textAt([a[0],a[1]-19],Number((f[z][x]+d).toFixed(4)),c,16)});
 info("raw",k?"Five anchors fixed":"All nine adjustable","Largest change "+(v*(k?.5:.125)).toFixed(4),"det K = "+(1-v).toFixed(2));return s
}
view("graph",graph,[.13,-.04]);view("phase",phase,[.47,.41]);view("reset",reset,[.33,.55]);
view("conference",conference,[.68,.58]);view("wave",wave,[.56,.39]);view("raw",raw,[.15,-.89]);
for(let s of document.querySelectorAll("select"))s.addEventListener("change",()=>views[s.closest('.vis').querySelector('svg').id].paint())
const observe=new ResizeObserver(()=>Object.values(views).forEach(x=>x.paint()));
observe.observe(document.querySelector("main"));
function seeds(w,h,rot){
 const k=+$("epoch").value,m=polar[k],t=+$("ratio").value/1000;
 const out=halves(w,h,rot,seq(6).map(i=>[Math.sin(Math.PI*i/3),-Math.cos(Math.PI*i/3),.52*(i%2-.5)]),(p,j,c)=>{
   let s=textAt([c,18],"Seed "+(j+1)+"   ·   "+(100*(j?1-t:t)).toFixed(1)+"%",white,17);
   for(let [i,z] of pairs(6,k,1)){
    let v=m.Q[j][i][z];s+=line(p[i],p[z],v>0?mint:amber,.7+7*Math.abs(v),v>0?"":"5 4");
   }
   p.forEach((x,i)=>s+=label(x,i+1,white,13));return s;
 });
 let profile=m.profiles[0].map((a,i)=>a*t+(1-t)*m.profiles[1][i]);
 info("seeds","Worst "+Math.min(...profile).toFixed(6),"By orbit "+profile.map(x=>x.toFixed(4)).join(" · "),"Optimum "+m.upper.toFixed(6));return out
}
view("seeds",seeds,[.14,.13]);
$("best").onclick=$("epoch").onchange=()=>{$("ratio").value=1000*polar[$("epoch").value].mixture;views.seeds.paint()};
$("best").click();
function gauge(w,h,rot){
 let t=+$("move").value,xyz=[[1,1,-1],[-1,-1,-1],[1,-1,1],[-1,1,1]],names=["0","X","Z","Y"];
 const B=(x,y)=>(x&1)*(y>>1)^(y&1)*(x>>1);
 let s=halves(w,h,rot,xyz,(p,j,c)=>{
  let out=textAt([c,18],j?"After adding "+names[t]:"Original answers",white,17);
  for(let x=0;x<4;x++)for(let y=x+1;y<4;y++)if(B(x^(j*t),y^(j*t)))out+=line(p[x],p[y],mint,4);
  p.forEach((v,i)=>out+=label(v,names[i],B(i,t)?amber:white,16));return out;
 });
 info("gauge","Shift "+names[t],"Changed pairs "+(t?4:0)+" / 6","Changed rectangles 0 / 256");return s;
}
view("gauge",gauge,[.33,.21]);
