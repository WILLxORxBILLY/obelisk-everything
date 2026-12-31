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
const F=data.fold,C=data.clock,canon=F.canonical;
function clock(){
 let age=n('age'),j=Math.floor(age/6),k=n('cell')-1;
 let x=t=>90+t*61,y=s=>228-(s-.818)*106000,g='';
 for(let s of [.818,.8185,.819,.8195])g+=line(72,y(s),488,y(s))+txt(65,y(s)+4,(s*100).toFixed(2)+'%',S,14,450,'end');
 g+=line(72,y(9/11),488,y(9/11),R,2,'5 4')+txt(486,y(9/11)-7,'9/11',R,15,640,'end');
 C.success.forEach((a,i)=>{let v=y(frac(a));g+=rect(x(i)-12,v,24,y(9/11)-v,i===j?G:B,3)+txt(x(i),250,i,S)});
 draw('scores',264,g);wr('ag',age);wr('cv',k+1);
 wr('atage','Phase '+age%6+' · '+(j?'complete':'unfinished')+'. Joint success '+pc(frac(C.success[j]))+'. The wrong-site probability is '+pc(frac(C.siteLoss))+'.');
 let h=txt(10,25,'Exact upper bounds below zero',S,15,600,'start')+line(10,43,490,43,I,2);
 C.cells.forEach(([a,b,v],i)=>{let z=Math.log10(-frac(v));h+=rect(12+i*10.62,44,8,20+23*(z+6),i===k?R:G,1)});
 draw('dual',220,h);
 let [a,b,v]=C.cells[k];wr('witness','Unfinished effect trace from '+a+' to '+b+'. The certificate gives an upper bound of '+frac(v).toExponential(5)+' on a nonnegative sum.');
}
function grid(r,q,t){
 let a=Array.from({length:6},()=>Array(6).fill(0)),p=0;
 for(let i=0;i<6;i++)for(let j=i;j<6;j++)a[i][j]=data.mass[r][p++];
 a[5][5]+=q-21;let taps=[];
 for(let k=1;k<=t;k++){
   let b=a.map(row=>row.map(()=>0));
   for(let i=0;i<6;i++)for(let j=i;j<6;j++)for(let [u,v] of [[i+1,j],[i-1,j],[i,j+1],[i,j-1]]){
    if(u<0||v<0||u>5||v>5){u=i;v=j}
    b[Math.min(u,v)][Math.max(u,v)]+=a[i][j]
   }
   a=b;
   for(let c=0;c<3;c++)taps.push(a.reduce((s,row)=>s+row.slice(0,c+1).reduce((x,y)=>x+y,0),0)*4**(4-k))
 }
 return {a,taps}
}
function path(o){
 let t=data.policy,P=[];
 while(typeof t!=='number'){
    let [i,D]=t;P.push(i);t=D[o[i]-F.base[i]]
    if(t===undefined)throw Error('missing branch');
 }
 return {P,id:-t-1}
}
function board(a,x,y,w,ht,scale=1,sz=16){
 let g='',max=Math.max(...a.flat())*scale;
 for(let i=0;i<6;i++)for(let j=i;j<6;j++){
   let v=a[i][j]*scale,c=v/max;
   g+=rect(x+j*w,y+i*ht,w-2,ht-2,c>.62?G:c>.35?'#88c8ba':c>0?'#d0eae4':P,3)+txt(x+(j+.5)*w,y+(i+.5)*ht+4,v,c>.62?W:I,sz,580)
 }
 return g
}
function walk(){
 let r=Math.min(25531,Math.max(0,Math.floor(n('id')))),q=n('q'),t=n('tick'),a=grid(r,q,t).a;
 let o=grid(r,q,4).taps,m=$('how').selectedIndex,{P:route,id}=path(o),idx=[route,F.fixed,canon,[3,4,9]][m];
 if(id!==r)throw Error('bad policy');
 let g=board(a,65,42,68,44);
 for(let k=0;k<6;k++)g+=txt(98+k*68,30,k,k<3?G:S,16,640)+txt(43,68+k*44,k,S);
 g+=txt(32,224,'Denominator',S,15,500,'start')+txt(32,253,fmt(q*4**t),G,24,650,'start');
 draw('table',316,g);wr('tv',t);
 let p=[0,1,2].map(c=>a.reduce((s,row)=>s+row.slice(0,c+1).reduce((x,y)=>x+y,0),0));
 wr('sum','Current cumulative numerators · '+p.join(' / ')+'. All six rows and columns begin at index zero.');
 g='';
 for(let c=0;c<3;c++)g+=txt(145+c*131,30,'Cut '+c,S,16,620);
 for(let j=0;j<4;j++){
  g+=txt(37,84+j*62,'Tick '+(j+1),I,15,650);
  for(let c=0;c<3;c++){
    let i=3*j+c,k=idx.indexOf(i),hot=k>=0,x=83+131*c,y=48+j*62;
    g+=rect(x,y,124,55,hot?G:P,5)+txt(x+63,y+34,o[i],hot?W:S,17,600);
    if(hot)g+=txt(x+16,y+16,k+1,Y,13,680)
  }
 }
 draw('reads',304,g);
 let z=o.map((v,i)=>v-F.base[i]);let corner=z[9]-(z[3]+4*z[4])/16;
 wr('chosen',idx.length+' reads · '+(m===3?'Verdict '+(corner>0?'yes':'no')+'.':'Decoded table '+id+'.')+' Signed 04 prefix in lattice units = '+corner+'.');
}
function noise(){
 let a=n('o2'),b=n('o4'),e=n('eps'),[,,d,z,u,v]=F.prices[3*a+b],g=txt(237,22,'Omitted cut at tick four',S,16,600);
 for(let j=0;j<3;j++)g+=txt(147+121*j,56,j,S)+txt(55,105+j*61,'T2 · '+j,S,15,600);
 for(let [i,j,det,gap] of F.prices){
    let x=90+j*121,y=68+i*61;
    g+=rect(x,y,115,55,i===a&&j===b?I:gap===4?'#b5e0d6':'#fae3d6')+txt(x+58,y+34,gap,i===a&&j===b?W:I,22,670)
 }
 draw('grid',257,g);wr('v2',a);wr('v4',b);wr('ev',e);
 wr('det','Absolute determinant '+d+'. Guaranteed recovery requires a radius strictly below '+(z/2)+' units.');
 let A=grid(u,21,4).taps,D=grid(v,21,4).taps;
 let j=A.findIndex((x,i)=>i!==3+a&&i!==9+b&&Math.abs(x-D[i])===z),c=(A[j]+D[j])/2;
 g=txt(250,24,'Tick '+(1+Math.floor(j/3))+' · cut '+j%3+' · common scale',S,17,600);
 let x=w=>250+(w-c)*45;
 g+=line(250,44,250,225,S,1.7,'5 5');
 for(let [i,w] of [A[j],D[j]].entries()){
   let y=96+i*92;
   g+=txt(18,y-26,'Table '+[u,v][i],I,16,640,'start')+txt(472,y-26,'Raw '+w,I,16,600,'end');
   g+=line(x(w-e),y,x(w+e),y,i?B:G,14)+pt(x(w),y,I,6)
 }
 draw('boxes',229,g);wr('boundary',2*e>=z?'Overlap. Both preparations can send the same transcript. Even a binary verdict cannot beat 1/2 on this pair.':'Separated. Every compatible transcript identifies one table at this radius.');
 $('boundary').className='note'+(2*e>=z?' hot':'');
}
function bars(rows,max,color=G){
 let s='';
 rows.forEach(([name,value],i)=>{let y=24+58*i;
  s+=txt(7,y,name,I,16,560,'start')+txt(489,y,fmt(value),color,17,680,'end')+rect(8,y+8,477,16,P)+rect(8,y+8,477*value/max,16,color)
 });return s
}
function receipt(){
 let f=+$('fault').value,s=data.service,g='',vals=s.cubeStage;
 for(let k=1;k<=14;k++){
  let x=8+(k-1)%7*70,y=22+(k>7?1:0)*105;
  g+=rect(x,y,64,86,f===k?R:k<f||!f?G:P,6)+txt(x+32,y+23,k,f===k||k<f||!f?W:S,14)+txt(x+32,y+47,k===f?'Lost':s.paid[k]===s.paid[k-1]?'Fold':'Read',f===k||k<f||!f?W:I,14,680)+txt(x+32,y+69,fmt(vals[k]),f===k||k<f||!f?Y:S,14,600)
 }
 draw('stages',223,g+txt(9,13,'Opportunity · role · live prefix count',S,14,500,'start'));
 wr('verdict',f?'Rejected. Even perfect later packets can reach at most level 13. No complete 14-step answer is possible.':'Complete. Every sign string has its own final point. The 1,320 earlier points can all be reached on failed paths.');
 $('verdict').className='note'+(f?' hot':'');
 draw('bill',246,bars([['Only completion',15],['Clean 10-bit word',1024],['Word or rejection',2344],['Stage and live prefix at every cut',5759]],5759));
}
function undo(){
 let m=F.collisions[$('pair').selectedIndex],q=21+n('extra'),g='';
 let X=m.map(([t,r],i)=>{
  let a=grid(r,q,t).a;g+=txt(122+253*i,24,'ID '+r+' · tick '+t,I,16,620)+board(a,4+253*i,41,40,32,4**(4-t),13);
  return a.flat().map(v=>v*4**(4-t))
 });
 let d=Math.max(...X[0].map((a,i)=>Math.abs(a-X[1][i])));
 wr('exv',q-21);draw('compare',274,g+txt(250,262,'Shared denominator '+fmt(q*256),S));
 wr('alias',d?'Different physical ages are visible. Largest cell difference '+d+' units.':'Exactly equal tables. The two requested originals differ. Reversibility must preserve that distinction.');$('alias').className='note'+(d?'':' hot');
 let j=n('lost')-1,k=canon[j];g='';
 data.service.erased.forEach((a,i)=>{g+=rect(12+i*48,208-43*a,40,a*43,i===j?B:G,3)+txt(32+i*48,198-43*a,a,I,16,670)+txt(32+i*48,232,i+1,S,14)});
 draw('erase',252,g);wr('lv',j+1);wr('erased','Tick '+(1+Math.floor(k/3))+' · cut '+k%3+'. Largest remaining fibre '+data.service.erased[j]+'. Best worst success with unrestricted memory '+pc(1/data.service.erased[j])+'.');
 return d
}
function spin(){
 let l=n('left');$('ask').max=l;let r=n('ask'),p=(1+Math.sqrt(r/10))/2**r,q=(1+r/Math.sqrt(10*l))/2**r;
 wr('ls',l);wr('as',r);
 let g=bars([['Subset before read · %',100*p],['Subset after read · %',100*q],['Blind guess · %',100/2**r]],100*p);
 draw('spinchart',184,g);wr('sread','Guaranteed success '+pc(p)+' before and '+pc(q)+' after. The common late measurement can store '+fmt(2**l)+' possible classical answers.');
 let d=n('dim');wr('dv',d);
 let x=i=>59+421*i/1024,y=p=>231-191*p;
 g=txt(61,20,'Quantum',G,15,640,'start')+txt(475,20,'Classical',B,15,640,'end');
 for(let p of [0,.25,.5,.75,1])g+=line(59,y(p),480,y(p))+txt(53,y(p)+4,p*100+'%',S,13,510,'end');
 g+=line(59,y(0),480,y(1),G,3)+curve(Array.from({length:1024},(_,i)=>[x(i+1),y(1/Math.ceil(1024/(i+1)))]),B);
 g+=line(x(d),y(0),x(d),y(1),R,1.5,'4 4')+pt(x(d),y(d/1024),G,6)+pt(x(d),y(1/Math.ceil(1024/d)),B,5);
 for(let p of [1,256,512,768,1024])g+=txt(x(p),252,p,S,14);
 draw('stairs',262,g);wr('score','Quantum '+pc(d/1024)+' · classical '+pc(1/Math.ceil(1024/d))+'. At dimension 32 both reach 1/32. The constrained spin code reaches 1/512.');
}
for(let j=0;j<=14;j++)$('fault').add(new Option(j?'Lose verification at opportunity '+j:'All fourteen verified',j));
$('fault').value=6;
F.collisions.forEach((m,i)=>$('pair').add(new Option(m.map(([t,r])=>'#'+r+' at '+t).join(' versus '),i)));
const maps=data.carrier.map(g=>new Map(g.map(([c,v,d])=>[c+','+v,d]))),last=new Map();
function runCode(o){
 let j=0,c=0,res=[[0,'Start']];
 for(let i=1;i<=14;i++){
  if(data.service.paid[i]===j){res.push([c,'Fold']);continue}
  let k=canon[j],a=o[k],v=a-F.base[k],key=c+','+v;
  c=(j===9?last:maps[j]).get(key);
  if(c===undefined)throw Error('illegal word');
  res.push([c,'Read '+a]);j++
 }
 return res
}
for(let r=0;r<25532;r++){
 let o=grid(r,21,4).taps,c=0;
 for(let j=0;j<9;j++)c=maps[j].get(c+','+(o[canon[j]]-F.base[canon[j]]));
 last.set(c+','+(o[10]-F.base[10]),r)
}
if(last.size!==25532)throw Error('terminal collision');
function merge(){
 let t=n('slot'),r=Math.max(0,Math.min(25531,Math.floor(n('target')))),o=grid(r,21,4).taps,states=runCode(o);
 let {lower,widths}=data.transport,x=j=>58+j*30,y=v=>235-42*Math.log10(v);
 let g='',q='';
 for(let v of [1,10,100,1000,10000])g+=line(58,y(v),478,y(v))+txt(50,y(v)+4,fmt(v),S,13,460,'end');
 g+=line(x(t),36,x(t),239,R,1.5,'4 4');
 for(let [j,[a,c,d]] of [[F.stages,B,'All prefixes'],[widths,G,'Device'],[lower,R,'Suffix bound']].entries()){
  g+=txt(101+149*j,20,d,c,15,630)+curve(a.map((v,i)=>[x(i),y(v)]),c,j===2?1.3:3)+pt(x(t),y(a[t]),c,6-j)
 }
 for(let j=0;j<=14;j++){
  let l=4+(j%5)*99,h=4+Math.floor(j/5)*84,z=j===t;
  g+=txt(x(j),257,j,S,13);
  q+=rect(l,h,94,77,z?G:P)+txt(l+47,h+18,'Step '+j,z?W:S,13)+txt(l+47,h+39,states[j][1],z?W:S,13,540)+txt(l+47,h+64,fmt(states[j][0]),z?Y:I,17,680)
 }
 draw('growth',269,g);draw('track',269,q);wr('sn',t);
 wr('price','At this step '+fmt(F.stages[t])+' different prefixes use '+fmt(widths[t])+' points. A single common suffix forces at least '+fmt(lower[t])+'.');
 wr('here','Current point '+fmt(widths.slice(0,t).reduce((a,b)=>a+b,0)+states[t][0])+' in the whole register. Tiles show local indices. The last read decodes table '+fmt(states[14][0])+'.');
}
for(let [f,ids] of [[merge,'slot target'],[clock,'age cell'],[walk,'id tick how q'],[noise,'o2 o4 eps'],[receipt,'fault'],[undo,'lost pair extra'],[spin,'left ask dim']]){
 for(let i of ids.split(' '))$(i).oninput=f;
 f()
}
for(let [id,r] of [['fast',3567],['slow',0],['same',13174]])$(id).onclick=()=>{$('id').value=r;$('how').selectedIndex=0;walk()};
