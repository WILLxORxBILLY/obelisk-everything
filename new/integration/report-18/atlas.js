"use strict";
const $=id=>document.getElementById(id), wr=(id,s)=>$(id).textContent=s;
const I='#102c3d',S='#456271',G='#08776d',B='#355eb0',R='#b0401c',L='#c8d7d6',P='#edf3f1',W='#fff',Y='#ffdc92';
const line=(x,y,u,v,c=L,k=1,d='')=>'<line x1="'+x+'" y1="'+y+'" x2="'+u+'" y2="'+v+'" stroke="'+c+'" stroke-width="'+k+'" stroke-dasharray="'+d+'"/>';
const txt=(x,y,s,c=I,size=15,w=475,a='middle')=>'<text x="'+x+'" y="'+y+'" fill="'+c+'" font-size="'+size+'" font-weight="'+w+'" text-anchor="'+a+'">'+s+'</text>';
const rect=(x,y,w,h,c=P,r=5)=>'<rect x="'+x+'" y="'+y+'" rx="'+r+'" width="'+w+'" height="'+h+'" fill="'+c+'"/>';
const pt=(x,y,c=G,r=5,s=W)=>'<circle cx="'+x+'" cy="'+y+'" r="'+r+'" fill="'+c+'" stroke="'+s+'" stroke-width="1.6"/>';
const draw=(id,h,s)=>$(id).innerHTML='<svg role="img" aria-label="'+$(id).closest('article').querySelector('h3').textContent+'" viewBox="0 0 500 '+h+'">'+s+'</svg>';
const curve=(a,c,k=3)=>'<polyline stroke-width="'+k+'" stroke="'+c+'" fill="none" points="'+a.map(x=>x.join(',')).join(' ')+'"/>';
$('export').href=URL.createObjectURL(new Blob([JSON.stringify(data,null,1)],{type:"application/json"}));
const n=id=>Number($(id).value),frac=f=>{let [a,b=1]=f.split('/').map(Number);return a/b},pc=v=>(v*100).toFixed(4)+'%',fmt=v=>v.toLocaleString('en-US');
const gold='#ac6516',range=m=>Array.from({length:m},(_,k)=>k),gcd=(a,b)=>b?gcd(b,a%b):a,
rat=(p,q)=>q===gcd(p,q)?String(p/q):(p/gcd(p,q))+'/'+(q/gcd(p,q)),
pair=v=>v.split('/').length===1?[Number(v),1]:v.split('/').map(Number),
compare=(x,y)=>x[0]*y[1]-x[1]*y[0];
function notice(id,s,hot){wr(id,s);$(id).classList.toggle('hot',!!hot)}
function pilot(){
 let r=n('rank'),u=n('arm'),route=$('route').value,j=$('direction');
 j.max=r-1;let idx=n('direction'),A=data.echo[r/2-3],D=A.details[u],F=D.frame,V=[...F];
 if(route==='swap')V.splice(r-2,2,V[r-1],V[r-2]);if(route==='blank')V.fill(0);
 let B0=(x,y)=>range(r).reduce((s,i)=>s^((x>>i&1)*range(r).reduce((w,k)=>w^((A.B[i]&y)>>k&1),0)),0);
 let T=(x,y)=>y^(B0(x,y)*x),run=(x,y)=>F.reduce((z,v,i)=>z^T(V[i],T(x,T(v,y)))^y,0);
 let d=A.panelY.map((y,k)=>run(A.t,y)^run(0,y)^(B0((1<<r)-1,y)*A.t)^(1<<k));
 let misses=0,g='',t=run(16,32),val=B0(A.probe[2],t);
 let x=[36,114,202,296,383,463];
 ['Lane','Actor','First','Middle','Last','Return'].forEach((w,i)=>g+=txt(x[i],20,w,S,14,640));
 F.forEach((v,i)=>{
   let a=T(v,32),b=T(16,a),c=T(V[i],b),y=47+32*i;
   [i+1,v,a,b,c,route==='copy'&&!i?'copy':V[i]].forEach((w,k)=>{
      let bad=k===5&&(V[i]!==v||(!i&&route==='copy')),hit=k>=2&&k<=4&&w!==[32,a,b][k-2];
      g+=rect(x[k]-31,y-16,62,29,bad?R:hit?G:P)+txt(x[k],y+4,w,bad||hit?W:I,16,630)
   });
 });
 draw('lines',36+32*r,g);
 let h='',c=310/r,X=i=>99+i*c,Y=i=>40+i*c;
 for(let i=0;i<r;i++){
   h+=txt(X(i)+c/2,27,i+1,i===idx?B:S,16,640)+txt(76,Y(i)+c/2+4,i+1,S,16,500);
   for(let l=0;l<r;l++){
    let skip=l===(i+1)%r,v=d[i]>>l&1;
    misses+=!skip&&v?1:0;
    h+=rect(X(i),Y(l),c-3,c-3,skip?'#dce3e9':v?R:i===idx?B:G,4)+txt(X(i)+(c-3)/2,Y(l)+c/2+4,skip?'·':v,skip?S:W,17,660)
   }
 }
 draw('matrix',356,h);
 wr('bitraw',val+' · '+(val===u?'correct':'wrong'));wr('expected','Expected '+u+' from the honest bank');
 wr('wrong',fmt(D.silent)+' / '+(r===6?'719':'40,319'));wr('verdict',misses?'Reject':'Pass');wr('panelcount',misses+' discrepancies in '+r*(r-1)+' paired bits');
 wr('which',idx+1);
 notice('lineNote','Highlighted registers changed on the live path. Aggregate difference '+t+', read by '+A.probe[2]+'. '+(route==='copy'?'The copied actor is a distinct token with an identical comparison row.':'The final column identifies the last actor by profile.'),route==='copy');
 notice('panelNote','Launch '+A.panelY[idx]+', middle '+A.t+' and zero. Residual mask '+d[idx]+'. '+(misses?'At least one retained bit disagrees.':route==='copy'?'Profile equality leaves this copy unresolved.':'Every retained comparison passes.'),misses||route==='copy');
 return [val,misses]
}
function fork(){
 let k=n('fork'),z=n('depth'),D=data.forest[k],g='',h='',bad=k===0;
 let pts=[[[48,156]],[[166,85],[166,231]],[[302,42],[302,124],[302,206],[302,288]],[[444,42],[444,124],[444,206],[444,288]]];
 let labs=[['•'],['0','1'],['0a','0b','1a','1b'],['0ax','0bx','1ay',k?'1by':'1bx']];
 pts.forEach((row,i)=>row.forEach(([x,y],j)=>{
  if(i){let prev=pts[i-1][i===3?j:j>>1];g+=line(...prev,x,y,L,2.6)}
 }));
 pts.forEach((row,i)=>row.forEach(([x,y],j)=>{
  let col=i===1&&z>=2?B:i===2&&(j%2===0||z>=3)?G:i===3&&j%2&&z>=4?(bad?R:G):I;
  g+=rect(x-30,y-18,60,36,col,9)+txt(x,y+5,labs[i][j],W,16,630)
 }));
 draw('tree',324,g);wr('dd',z);
 let rows=[['Try merging','0a','1a'],['Pull back a','0','1'],['Apply b','0b','1b'],[bad?'Apply x':'Different replies','0bx',k?'1by':'1bx']];
 rows.forEach(([s,a,b],i)=>{
   let y=43+78*i,active=z>i,col=i===3&&bad?R:i===1?B:G;
   h+=txt(7,y+6,s,active?I:S,16,590,'start')+rect(176,y-22,101,44,active?col:P)+rect(376,y-22,101,44,active?col:P)+txt(226,y+6,a,active?W:S,18,650)+txt(426,y+6,b,active?W:S,18,650)+txt(326,y+7,active?(i===3?(bad?'×':'≠'):'='):'·',col,27,640)
 });
 draw('prop',324,h);wr('treeNote','Full transcript costs '+D.total+' points. Minimum over all compatible mergers is '+D.price+' points. Each leaf must be identified.');
 notice('propNote',z<4?'Follow the implications of the same fixed letter, including pullback by reversibility.':bad?'The common x would identify distinct final names. The proposed merger is impossible.':'No common final input remains. All three mergers can be made together.',z===4&&bad)
}
let eps=[1,3];
const table=(m,b)=>data.price.prices[(m-1)*24+b-1][2].map(pair);
function charge(m,b,t,e){
 let [a,d]=e,plain=2*m*b-t.filter(x=>compare(x,e)<=0).length;
 let K=d-2*a===0?Infinity:Math.floor(d/(2*d-4*a));
 let best=m===1||b===1?plain:m!==2?null:K===0?4*b:2*b+Math.ceil(b/K);
 return [d===2*a?m*b:2*m*b,plain,best];
}
function price(){
 let m=n('m'),b=n('b'),L=n('L'),T=table(m,b),v=eps[0]/eps[1],bill=d=>b+L*d+2*m*b,values=charge(m,b,T,eps);
 for(let [i,u] of ['dc','dq','dp'].entries())wr(u,values[i]===null?'Open':fmt(bill(values[i])));
 wr('conditional',values[2]===null?'Protected optimum width unresolved':'Minimum matched leakage imposed');
 wr('mv',m);wr('bv',b);wr('lv',L);wr('ev',rat(...eps));
 wr('sum','Quantum cost · '+b+' blank + '+L+' × '+values[1]+' live + '+(2*m*b)+' final = '+bill(values[1])+'. '+(v<.5?'The receiver must distinguish signs before the last reply.':'The sign interrupt may guess blindly.'));
 let X=u=>72+808*u,Y=d=>215-183*(d-m*b)/(m*b),g='';
 for(let i=0;i<=4;i++){
   let j=m*b*(1+i/4);g+=line(72,Y(j),476,Y(j))+txt(64,Y(j)+5,+j.toFixed(2),S,14,520,'end')
 }
 for(let i=0;i<=5;i++)g+=txt(X(i/10),241,(i/10).toFixed(1),S,14);
 g+=line(X(0),Y(2*m*b),X(.5),Y(m*b),S,2,'4 4');
 let points=[[0,1],...T,[1,2]];
 if(m===2)range(b).forEach(k=>points.push([2*k+1,4*(k+1)]));
 points.sort(compare);
 for(let i of [2,1]){
   if(values[i]===null)continue;
   let path=[],old=2*m*b;
   for(let p of points){
      let y=charge(m,b,T,p)[i],x=X(p[0]/p[1]);
      path.push([x,Y(old)],[x,Y(y)]);old=y
   }
   g+=curve(path,i===2?gold:B,i===2?7:3.4)
 }
 g+=line(X(v),12,X(v),225,I,1.6,'3 3')+pt(X(v),Y(values[1]),B,6);
 if(values[2]!=null&&values[2]!=values[1])g+=pt(X(v),Y(values[2]),gold,6);
 draw('stairs',255,g);
 let next=T.find(a=>compare(a,eps)>0);
 wr('levels','Error on the horizontal axis. '+(next?'Next quantum saving at '+rat(...next)+'. ':'No lower width remains. ')+'At this setting the live trace bound is '+(2*m*b*(1-v)).toFixed(3)+'.');
 return values
}
$('err').oninput=()=>{eps=[n('err'),600];price()};
function seterr(p){eps=p;$('err').value=Math.round(600*p[0]/p[1]);price()}
$('base').onclick=()=>{$('m').value=2;$('b').value=3;$('L').value=1;seterr([1,3])};
$('jump').onclick=()=>seterr(table(n('m'),n('b')).find(a=>compare(a,eps)>0)||[1,2]);
$('half').onclick=()=>seterr([1,2]);
const leak=(m,e)=>{let p=Math.min(m*e,.5);return 1-(1+2*Math.sqrt(p*(1-p)))/(2*m)};
function reference(){
 let m=n('hist'),v=n('noise')/600,b=n('chain'),k=n('lim'),r=Math.ceil(b/k);
 wr('hv',m);wr('nv',rat(n('noise'),600));wr('chainv',b);wr('limv',k);
 let X=x=>59+830*x,Y=y=>239-213*y,g='',h='';
 for(let i=0;i<5;i++)g+=line(59,Y(i/4),475,Y(i/4))+txt(53,Y(i/4)+4,25*i+'%',S,14,500,'end');
 for(let i=0;i<6;i++)g+=txt(X(i/10),263,(i/10).toFixed(1),S,14);
 for(let [a,col] of [[1,S],[m,G]])g+=curve(range(301).map(j=>[X(j/600),Y(leak(a,j/600))]),col,3)+pt(X(v),Y(leak(a,v)),col,6);
 draw('curve',278,g);
 wr('leakNote','Green · historical command required, loss '+pc(leak(m,v))+'. Grey · only the sign required, loss '+pc(leak(1,v))+'. Error runs from 0 to ½.');
 let pitch=444/b,rad=Math.min(18,pitch*.35);
 for(let i=0;i<b;i++){
   let x=28+pitch*(i+.5),t=i%k,l=Math.min(b-i+t,k),u=(2*t+1)/(2*l),y=201-u*160;
   if(t)h+=line(x-pitch,y+160/l,x,y,B,3);
   h+=pt(x,y,G,rad)+txt(x,y+5,i+1,W,14,640)+txt(x,234,rat(2*t+1,2*l),S,Math.min(15,pitch*.37),550);
 }
 h+=txt(16,18,'Eigenvalues of the wrong-plus effect',S,15,600,'start')+line(24,210,476,210,L,1.5);
 draw('links',276,h);
 wr('linkNote','At error '+rat(2*k-1,4*k)+', '+r+' chains carry '+b+' payload directions. Optimal width '+(2*b+r)+' = twice the payload plus one private endpoint cost per chain.');
}
function mode(){
 let j=n('name'),s=j>>1,k=n('input'),Z=data.extremal,Q=Z.isometries[s][j%2];
 let X=220,h='',g='',err=0,len=0;
 let cv=x=>frac(x.replace(/sqrt\((\d+)\)/,(_,v)=>Math.sqrt(+v)));
 ['A₁','A₂','B₁','B₂','+₁','+₂','−₁','−₂'].forEach((a,i)=>{
  let f=Q[i][k],v=cv(f),y=52+i*33,t=frac(Z.effect[i][i]);
  len+=v*v;err+=v*v*(s?1-t:t);
  h+=txt(19,y+5,a,S,16,660,'start')+line(X,y-15,X,y+15,I,1.1)+rect(X+Math.min(v*155,0),y-8,155*Math.abs(v),16,v<0?R:G,2)+txt(478,y+5,f.replace('sqrt','√'),S,15,600,'end')
 });
 h+=txt(65,21,'−1',R,15)+txt(X,21,'0',S,15)+txt(375,21,'+1',G,15);
 draw('amp',309,h);
 wr('ampnote','Amplitude norm squared '+len.toFixed(4)+'. Sign error '+pc(err)+'. A and B are shared planes. The last four directions are private.');
 let rows=[['Sign on interruption',2/3,G,'2/3'],['Whole name on interruption',16/25,B,'16/25'],['Whole name after reply',1,G,'1'],['Matched survival · 8',(2+Math.sqrt(3))/8,R,'46.65%'],['Matched survival · 9',.5,gold,'50%']];
 rows.forEach(([q,v,c,f],i)=>{let y=26+i*70;g+=txt(17,y,q,I,16,600,'start')+txt(482,y,f,c,16,670,'end')+rect(17,y+11,465,19,P,3)+rect(17,y+11,465*v,19,c,3)});
 draw('games',355,g);
 return Math.abs(err-1/3)+Math.abs(len-1)
}
for(let [ids,f] of [['rank arm route direction',pilot],['fork depth',fork],['m b L',price],['hist noise chain lim',reference],['name input',mode]]){
 for(let id of ids.split(' '))$(id).addEventListener('input',f);f()
}
function rootreset(mode){
 let A=data.adaptive[n('rn')],k=A.n;
 window.routing=range(k).map(i=>mode===2||mode===1&&n('rf')?0:(1<<i)^(mode===1&&i===0?6:0));
 return rootdraw()
}
function flip(i,j){window.routing[i]^=1<<j;return rootdraw()}
function rootdraw(){
 let A=data.adaptive[n('rn')],k=A.n,r=window.routing,side=n('rf'),m=k*k;
 wr('fixpaid',m+1);wr('adaptpaid',m);wr('mempaid',A.price);
 let fields=range(k),grid=$('rack');
 grid.style.cssText='display:grid;gap:3px;grid-template-columns:repeat('+k+',1fr);max-width:350px;margin:auto';
 grid.innerHTML=fields.map(i=>fields.map(j=>{
  let v=(r[i]>>j)&1;
  return '<button aria-label="From '+(j+1)+' to '+(i+1)+'" aria-pressed="'+!!v+'" onclick="flip('+i+','+j+')" style="padding:0;aspect-ratio:1;border:0;font-weight:750;background:'+(i===j?v?G:R:v?B:P)+';color:'+(i===j||v?W:S)+'">'+v+'</button>'
 }).join('')).join('');
 let dot=(a,b)=>fields.reduce((s,i)=>s^((a&b)>>i&1),0),
 co=x=>side?A.frame.reduce((s,v,i)=>s|(dot(x,v)<<i),0):x,
 ask=([p,y,c])=>fields.reduce((s,i)=>s^((co(p)&co(c))>>i&1)&dot(r[i],co(y)),0);
 let j=A.common.findIndex(t=>ask(t)),v=ask(A.pivot),w=ask(A.finals[v]),ok=j<0&&v!==w;
 let rows=[['Common panel',j<0?'All '+(m-2)+' replies are 0':'Call '+(j+1)+' fails',j<0?G:R],
 ['Pivot · '+A.physical[m-2].join(' / '),j<0?'Bit '+v+' selects '+(v?'U':'E'):'Zero probe',j<0?B:S],
 ['Last · '+(j<0?A.physical[m-1+v].join(' / '):'idle'),j<0?'Bit '+w+' · need '+(1-v):'Zero probe',j<0?w!==v?G:R:S],
 ['Diagnosis',ok?'Accept '+(v?'U':'E'):'Misrouted',ok?G:R]];
 let h='';rows.forEach(([a,e,c],i)=>{let y=12+i*78;
 h+=rect(12,y,475,60,P,6)+rect(12,y,6,60,c,3)+txt(28,y+36,a,I,16,620,'start')+txt(472,y+36,e,c,16,680,'end');
 if(i<3)h+=line(250,y+60,250,y+78,L,2)});
 draw('rtrace',325,h);
 notice('rnote',j>=0?'The first discrepancy ends eligibility before the pivot.':ok?'Both the full-rank equations and rival exclusion pass.':v!==side?'The pivot points to the other frame. The last probe rules out this wrong identification.':'The pivot looks genuine. The final equation detects bad parity.',!ok);
 return ok===r.every((v,i)=>v===1<<i)&&(!ok||v===side)
}
for(let id of ['rn','rf'])$(id).oninput=()=>rootreset(1);
['rvalid','rspoof','rmiss'].forEach((id,i)=>$(id).onclick=()=>rootreset(i));rootreset(1)
