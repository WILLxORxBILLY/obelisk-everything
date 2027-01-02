'use strict';
const $=k=>document.getElementById(k), html=(k,x)=>$(k).innerHTML=x, val=k=>+$(k).value, on=(k,f)=>$(k).oninput=f, btn=(k,f)=>$(k).onclick=f;
const ink='#102f3c',green='#00796e',red='#bd4427',gold='#d69524',gray='#bfd0ce',blue='#4279a7',paper='#fbf9f2';
const text=(x,y,t,a='middle',c=ink,s=14)=>'<text x="'+x+'" y="'+y+'" text-anchor="'+a+'" fill="'+c+'" font-size="'+s+'">'+t+'</text>';
const line=(x,y,a,b,c=gray,w=1)=>'<line x1="'+x+'" y1="'+y+'" x2="'+a+'" y2="'+b+'" stroke="'+c+'" stroke-width="'+w+'"/>';
const rect=(x,y,w,h,c)=>'<rect x="'+x+'" y="'+y+'" width="'+w+'" height="'+h+'" fill="'+c+'"/>';
const dot=(x,y,r,c,s=c,w=1,tip='')=>'<circle cx="'+x+'" cy="'+y+'" r="'+r+'" fill="'+c+'" stroke="'+s+'" stroke-width="'+w+'"><title>'+tip+'</title></circle>';
const list=(n,f)=>Array.from({length:n},(_,i)=>f(i)).join(''), opt=(v,t=v)=>'<option value="'+v+'">'+t+'</option>';
const stats=(id,arr)=>html(id,arr.map(([v,k])=>'<div><b>'+v+'</b>'+k+'</div>').join(''));
const pc=x=>(x*100).toFixed(4)+'%',ratio=t=>t.split('/').reduce((a,b)=>a/b),round=x=>Number(x.toFixed(5));
const D=data.measure,Y=data.rays,Qd=data.source.Q,B=(x,y)=>Qd[x]^Qd[y]^Qd[x^y],hot=Qd.flatMap((x,i)=>x?[i]:[]);
html('actor',hot.map(a=>opt(a)).join(''));$('actor').value=12;
let move=true;
function source(){
 const a=val('actor'),turn=x=>x^(a*B(x,a)),probes=D.read.map(x=>move?turn(x):x),rows=D.p.map(turn),rec=rows.map(x=>2*B(x,probes[1])+B(x,probes[2])),bits=rows.map(x=>B(x,probes[0]));
 let h=Array.from({length:4},()=>[0,0]);rec.forEach((r,i)=>h[r][bits[i]]+=D.mult[i]);
 const d=h.reduce((a,[x,y])=>a+x-y,0)/588,u=h.reduce((a,[x,y])=>a+4*x*y/(x+y||1),0)/588;
 $('move').className=move?'active':'';$('detach').className=move?'':'active';
 html('probe','g · a · b &nbsp; '+probes.join(' / '));stats('countStats',[[round(d),'d · sign mean'],[round(u),'U · lost squared norm'],[round(d*d+u),'r² · cone coordinate']]);
 let s='';D.blocks.forEach((block,k)=>{
 let cx=134+271*k,xy=i=>[cx+95*Math.sin(i*1.256637),154-90*Math.cos(i*1.256637)];
 for(let i=0;i<5;i++)for(let j=0;j<i;j++)s+=line(...xy(i),...xy(j),gray,2);
 block.forEach((p,i)=>{let [x,y]=xy(i),c=bits[p]?red:green;
 s+=dot(x,y,32,paper,h[rec[p]][0]*h[rec[p]][1]?gold:c,3,'Case '+p+' · record '+rec[p])+text(x,y-2,rows[p],'middle',c,17)+text(x,y+16,'×'+D.mult[p],'middle',ink,13)});
 s+=text(cx,302,'BLOCK '+(k?'B':'A')+'  /  '+block.reduce((z,i)=>z+D.mult[i],0)+' hits')});
 html('blocks',s);
 let X=x=>266+x*212,Z=y=>272-888*y;s='';
 for(let j=0;j<5;j++){let z=j/16;s+=line(54,Z(z),478,Z(z))+text(53,Z(z)+5,z,'end',ink,12)+text(X(8*z-1),295,8*z-1)}
 s+=text(28,21,'U')+text(500,295,'d');
 let curve=x=>((8-Math.sqrt(64-12*x*x))/(2*Math.sqrt(3)))**2;
 s+=list(140,i=>{let x=(i-70)/70,y=x+1/70;return line(X(x),Z(curve(x)),X(y),Z(curve(y)),green,2)});
 D.defect.forEach(([a,t])=>s+=dot(X(+ratio(t[0])),Z(+ratio(t[1])),4,'none',red,1,'turn '+a));
 let x=X(6/7),y=Z(4/147);s+=line(x-11,y,x+11,y,ink,2)+line(x,y-11,x,y+11,ink,2)+dot(X(d),Z(u),7,gold,ink,2)+text(258,328,'120 turns   /   91 displaced when detached');
 html('scatter',s);html('audit',(Math.abs(d-6/7)+Math.abs(u-4/147)<1e-10?'<strong>Crossing preserved.</strong>':'<b class="red">Crossing lost.</b>')+' Positive / negative counts by occupied record &nbsp; '+h.filter(([x,y])=>x+y).map(t=>t.join(' / ')).join(' &nbsp; · &nbsp; ')+' &nbsp; | &nbsp; 12,096 supports → 483,840 weighted charts.');
}
on('actor',source);btn('move',()=>{move=true;source()});btn('detach',()=>{move=false;source()});source();
const fmt=n=>n<10000000n?n.toLocaleString('en-US'):(Number(n)/10**(n.toString().length-1)).toFixed(4)+' × 10<sup>'+(n.toString().length-1)+'</sup>';
function tape(){
 const T=val('T'),b=$('guard').checked?240:120,t=Math.floor(T/2),u=Math.min(val('u'),t),D=BigInt(b)**BigInt(T),Q=BigInt(b)**BigInt(u),a=D/(Q*Q),M=(BigInt(val('cov'))*a+99n)/100n;
 html('u',list(t+1,i=>opt(i)));$('u').value=u;html('Tn',T);
 stats('slotStats',[[fmt(D),'persistent D · '+b+'ᵀ'],[fmt(Q),'Q · dimension sent'],[pc(Number(M)/Number(a)),'guaranteed fidelity']]);
 let s=text(21,27,'Path control   →   '+T+' unitary writes','start'),w=498/T;
 for(let i=0;i<T;i++){let c=i<u?green:i<2*u?blue:gold;s+=rect(21+w*i,52,w-3,63,c)+text(19+w*(i+.5),89,i+1,'middle','white')}
 let names=['Send one half','Align to fixed pair','Read classical index'];
 [u,u,T-2*u].forEach((n,i)=>{s+=rect(22,151+i*47,16,16,[green,blue,gold][i])+text(50,165+i*47,n+' slots  /  '+names[i],'start',ink,16)});
 html('slots',s);html('slotLabel','M = '+M.toLocaleString('en-US')+' labels cover '+pc(Number(M)/Number(a))+' of '+a.toLocaleString('en-US')+' residual indices. Powers above use rounded mantissas.');
 let l=Math.log2(b),x=z=>57+430*z/(T*l/2),y=z=>260-216*z/(T*l);s='';
 for(let i=0;i<5;i++){let v=T*l*i/4;s+=line(57,y(v),487,y(v))+text(49,y(v)+5,v.toFixed(1),'end')+text(x(v/2),282,(v/2).toFixed(1))}
 s+=line(x(0),y(T*l),x(T*l/2),y(0),ink,2)+text(57,22,'log₂ M','start')+text(267,305,'log₂ Q');
 for(let i=0;i<=t;i++)s+=dot(x(l*i),y(l*(T-2*i)),6,green);
 s+=dot(x(u*l),y(Math.log2(Number(M))),9,gold,ink,2);html('bound',s);
 html('slotsFoot','Exact D = '+D.toLocaleString('en-US')+'. &nbsp; Recovery score = min(1, M Q² / D). &nbsp; Each slot holds 120 character coordinates'+(b===240?' and a destination bit.':' without a destination bit.'));
}
$('u').innerHTML=opt(2);for(let k of ['u','cov','T','guard'])on(k,tape);tape();
const choices=(id,a)=>html(id,a.map(v=>opt(v,Number(ratio(v)).toFixed(4)+'  ·  '+v)).join(''));
choices('sg',['2.14','9/4','12/5','3','4','16','128','254','255','256']);choices('sb',['32/15','2','3/2','254/253','256/255','1.002','1']);
const star=32/15,P=(g,b)=>(star-b)/(g-b);
function rates(){
 let g=+ratio($('sg').value),b=+ratio($('sb').value),p=P(g,b),lo=P(g,b===1.002?256/255:b),c=Math.log2(256/g),R=Math.log2(256/b);
 stats('rateStats',[[R.toFixed(5),'R · persistent bits / write'],[c.toFixed(5),'c · classical + 2 × quantum'],[pc(p),'fidelity upper bound']]);
 let X=x=>62+(x-2.14)*443/1.86,Z=y=>259-(y-1.004)*218/(star-1.004);
 let s='',color=f=>'rgb('+[232-224*f,237-133*f,216-110*f].map(x=>Math.round(x)).join(',')+')';
 for(let i=0;i<64;i++)for(let j=0;j<32;j++)s+=rect(62+i*443/64,41+j*218/32,7.2,7.1,color(P(2.14+(i+.5)*1.86/64,star-(j+.5)*(star-1.004)/32)));
 [2.14,2.5,3,3.5,4].forEach(v=>s+=text(X(v),281,v));[1.004,1.5,2,star].forEach(v=>s+=text(55,Z(v)+4,round(v),'end',ink,12));
 s+=text(62,24,'sᵦ','start')+text(313,281,'','start')+text(521,281,'sᵍ');
 if(g<=4&&b>=1.004)s+=dot(X(g),Z(b),7,'white',ink,2);
 else s+=rect(135,109,300,34,ink)+text(285,131,'Selection outside detail view','middle','white');
 for(let i=0;i<100;i++)s+=rect(130+i*3,303,3.1,12,color(i/99));
 html('map',s+text(119,314,'0%','end')+text(440,314,'100%','start'));
 s=text(22,32,'BRANCH WEIGHT','start')+rect(22,54,496*p,51,green)+rect(22+496*p,54,496*(1-p),51,blue)+text(22,133,pc(p)+'  cheap','start',green)+text(518,133,pc(1-p)+'  other','end',blue);
 for(let [i,v] of [g,b,star].entries())s+=text(22,184+44*i,['Cheap false return','Other false return','Joint false return'][i],'start',[green,blue,ink][i],16)+text(518,184+44*i,pc((v-1)/255),'end',ink,18);
 html('blend',s+line(20,246,520,246));html('gap',b===1.002?'<b class="red">Open strip.</b> Achievable '+pc(lo)+' versus upper '+pc(p)+'. This pair cannot be built by the proposed tight sums.':'<strong>Sharp in the stated rate model.</strong> Attainable '+pc(lo)+'. Zero quantum rate may use sublinear qubits. Add one to both R and c for a hidden origin.');
}
const pick=(g,b)=>{$('sg').value=g;$('sb').value=b;rates()};btn('thin',()=>pick('256','1.002'));btn('endpoint',()=>pick('256','1'));btn('interior',()=>pick('12/5','3/2'));on('sg',rates);on('sb',rates);pick('12/5','3/2');
let v=Y.examples[3],conj=true;
const mult=(m,v)=>m.map(row=>row.reduce((a,t,j)=>a+t*v[j],0));
const ip=(u,w)=>u.reduce((a,t,i)=>a+t*w[i],0);
function ray(){
 const x=v.slice(0,8),y=v.slice(8),a=mult(Y.J,x),b=mult(Y.J,y).map(t=>conj?-t:t),n=ip(v,v),re=ip(x,a)+ip(y,b),im=ip(x,b)-ip(y,a);
 let s='';['x','y','Re z','Im z','Re J','Im J'].forEach((t,j)=>{s+=text(51+j*87,24,t);for(let i=0;i<8;i++){let h=[x,y,x,y,a,b][j][i];s+=rect(21+j*87,38+i*31,61,28,h>0?green:h<0?red:'#e8ebe6')+text(51+j*87,58+i*31,h>0?'+1':h<0?'−1':'0','middle',h?'white':ink)}});
 html('pencil',s+text(270,310,'v² = '+n+'     Gram off-diagonal = ('+re+' + '+im+'i) / '+(2*n)));
 let d=val('depth'),h=Y.future[d];
 stats('rayStats',[[h[0],'available coefficients'],[h[1].toLocaleString('en-US'),'continuation records'],[h[2].toLocaleString('en-US'),'largest fibre']]);
 s=text(14,29,'Turns','start')+text(99,29,'Classes / 4,320','start')+text(515,29,'Max fibre','end');
 Y.future.forEach(([l,c,m],i)=>{let j=48+i*53;s+=rect(8,j,523,45,d===i?'#d9e6df':paper)+text(37,j+28,i)+rect(99,j+7,270,31,'#dee5e6')+rect(99,j+7,270*c/4320,31,d===i?green:blue)+text(361,j+28,c,'end',c>2800?'white':ink,16)+text(514,j+28,m,'end',ink,16)});
 html('hist',s);
 html('rayFoot',conj?'<strong>Remainder fixed for all 4,320 rays.</strong> Q = 8, M = 1. The ruler uses exact integer inner products.':'<b class="red">Invalid map.</b> 480 rays fail and the complex extension loses isometry. '+(re||im?'This ray fails.':'This ray alone misses the error.'));
 html('conj',conj?'Remove conjugation':'Restore conjugation');
}
for(let [i,row] of Y.turns.entries()){
 let el=document.createElement('button');el.textContent=1<<i;el.onclick=()=>{let z=row.map((k,j)=>v[j]+Math.sign(k)*v[Math.abs(k)-1]);v=z.map(h=>h/Math.max(...z.map(Math.abs)));ray()};$('turns').append(el)
}
btn('root',()=>{v=Y.root;ray()});btn('fail',()=>{v=Array.from({length:16},(_,i)=>+(i===0||i===9));ray()});btn('conj',()=>{conj=!conj;ray()});on('depth',ray);ray();
btn('dl',()=>{let a=document.createElement('a');a.download='Obelisk-31-data.json';a.href=URL.createObjectURL(new Blob([JSON.stringify(data,null,1)],{type:'application/json'}));a.click();setTimeout(()=>URL.revokeObjectURL(a.href),3000)});
let duplicate=false;
function pack(){
 let t=val('h'),k=Math.min(t,Math.max(1,val('k'))),q=7+4*Math.floor((k-1)/2),m=4*(t-k),P=data.clifford.P,H=duplicate?P:data.clifford.P2;
 html('k',list(t,i=>opt(i+1)));$('k').value=k;
 let cells=P.flatMap(([a,b])=>H.map(([x,y])=>[a^x,b^y])), keys=cells.map(r=>r.join(' / ')),n=new Set(keys).size;
 let s=text(29,21,'G ↓       H →','start')+text(339,108,n+' / 256','start',n===256?green:red,26)+text(339,137,'distinct labels','start')+text(339,210,'15 squares','start')+text(339,236,'105 signs','start');
 cells.forEach(([a,b],i)=>{let x=30+17*(i%16),y=35+17*Math.floor(i/16);
 s+='<g><title>Shift / phase '+keys[i]+'</title>'+rect(x,y,16,16,'hsl('+(163+a*0.47)+' 55% '+(29+b*0.36)+'%)')+(keys.indexOf(keys[i])!==keys.lastIndexOf(keys[i])?dot(x+8,y+8,5,paper,red,2):'')+'</g>'});
 html('labels',s);
 let X=x=>60+430*x/(4*t),Z=y=>264-225*y/(2*t+7);
 s=text(55,19,'qubits','start')+text(283,314,'classical bits');
 for(let i=0;i<=4;i++)s+=line(60,Z(i*t/2),490,Z(i*t/2))+text(50,Z(i*t/2)+5,i*t/2,'end')+text(X(i*t),287,i*t);
 s+=line(X(0),Z(2*t),X(4*t),Z(0),red,3);
 for(let i=2;i<=t;i+=2)s+=dot(X(4*(t-i)),Z(2*i+3),4,green);
 html('qline',s+dot(X(m),Z(q),7,gold,ink,2));
 let invalid=duplicate&&k%2===0;
 stats('packStats',[[t,'real input slots'],[invalid?'—':m,'classical bits'],[invalid?'—':q,'qubits transmitted']]);
 html('packNote',invalid?'<b class="red">Collision.</b> Sending one list twice loses the ordering of the first two slots in the product labels. This isometry fails.':'<strong>Exact protocol.</strong> '+(k%2?'Odd k uses one initial list. ':'Even k uses both lists. ')+q+' qubits + '+m+' classical bits. Dimension lower bound at this budget is '+2*k+' qubits. No advance shared Bell state.');
 html('same',duplicate?'Use distinct lists':'Duplicate first list');
}
$('k').innerHTML=opt(10);on('h',pack);on('k',pack);btn('same',()=>{duplicate=!duplicate;pack()});btn('endQ',()=>{$('k').value=val('h');pack()});btn('endC',()=>{$('k').value=2;pack()});pack();
