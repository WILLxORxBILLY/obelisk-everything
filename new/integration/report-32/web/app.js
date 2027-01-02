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
const nbits=x=>Math.ceil(Math.log2(x)),B=data.bounds, G=data.triple, C=data.five.high.types;
let restricted=false;
function widths(){
 let t=val('T'),r=B.rates[t-1],low=restricted?r.upper:r.low;
 html('num',t);$('full').className=restricted?'':'active';$('restricted').className=restricted?'active':'';
 let region=(a,b)=>a===b?a:a+' – '+b,fmt=x=>x>10000000?'2<sup>'+Math.log2(x)+'</sup>':x.toLocaleString('en-US');
 stats('prices',[[4*t,'persistent qubits'],[region(fmt(low),fmt(r.upper)),'quantum dimension Q'],[region(nbits(low),nbits(r.upper)),'qubits sent']]);
 let s='',X=i=>47+i*41,Y=x=>285-8.75*x;
 for(let j=0;j<=30;j+=5)s+=line(40,Y(j),519,Y(j))+text(33,Y(j)+4,j,'end');
 if(t<=12)s+=rect(X(t-1)-13,20,26,265,'#c5dcd880');
 for(let i=0;i<12;i++){
  let a=B.rates[i],p=Y(nbits(a.upper)),z=restricted?p:Y(nbits(a.low)),x=X(i);
  s+=line(x-11,Y(nbits(a.old)),x+11,Y(nbits(a.old)),'#748b99',3)+line(x,p,x,z,ink,4)+dot(x,z,4,ink)+dot(x,p,5,green)+text(x,306,i+1);
 }
 html('price',s+text(272,331,'horizon T'));
 const labels=['Clifford extraction','Clifford extraction','seven-qubit construction','ordered Pauli list products'];
 html('status',restricted?'<strong>Conditional width.</strong> At T = '+t+' the selected contract uses '+(labels[t-1]||'right-product extensions of the fixed triple')+'. Exact within that contract. These are different restrictions across horizons.':'<strong>Unrestricted writer and sender.</strong> At T = '+t+', '+(low===r.upper?'the dimension is exact.':nbits(low)===nbits(r.upper)?'only the binary width is exact. The interval still contains '+(r.upper-low+1)+' integer dimensions.':'the interval is open. Passing a lower test does not give an implementation.'));
}
function changeK(){
 let o=B.exterior[val('small')];html('d',Object.keys(o).map(i=>opt(i)).join(''));$('d').value=val('small')===2?18:65;kTest()
}
function kTest(){
 let o=B.exterior[val('small')],d=val('d'),n=Object.keys(o).length,s='';
 Object.entries(o).forEach(([k,a],j)=>{
 let x=49+j*439/(n-1),y=155-a[3]*0.8;
 if(+k===d)s+=rect(x-22,11,44,180,'#dce4df');
 s+=rect(x-13,y,26,Math.max(2,155-y),a[4]?green:red)+text(x,y-7,a[3])+text(x,179,k);
 });
 let a=o[d];html('k',s+line(24,156,511,156)+text(265,214,'Retained rank ≥ '+a[0]+'   /   degree '+a[1])+text(265,245,a[4]?'Passes this test only':a[2].toLocaleString('en-US')+' ≡ '+a[3]+'  mod 256    Excluded','middle',a[4]?green:red,17));
}
on('T',widths);btn('two',()=>{$('T').value=2;widths()});btn('four',()=>{$('T').value=4;widths()});
btn('full',()=>{restricted=false;widths()});btn('restricted',()=>{restricted=true;widths()});on('small',changeK);on('d',kTest);widths();changeK();
const parity=x=>x.toString(2).split('1').length%2^1;
function coeff([x,y]){
 let a=0,p=0;for(let i=0;i<5;i++)for(let j=i+1;j<5;j++)a+=(((x>>i&y>>j)^(x>>j&y>>i))&1)<<p++;return a;
}
html('type',C.map((t,i)=>opt(i,t.rad+' radical · '+t.ones+' charged')).join(''));$('type').value=1;
function obstruction(){
 const a=C[val('type')],L=a.cycle,vec=L.map(coeff),m=val('pair'),fail=vec.filter(x=>!parity(x&m)).length;html('mask',m);
 stats('cfacts',[[a.forms.toLocaleString('en-US'),'tables of this type'],[L.length,'selected planes'],[fail,'failed demands']]);
 let s=text(10,22,'u, v, u⊕v','start')+text(490,22,'g(u,v)');
 let pts=[...new Set(L.flat())].sort((a,b)=>a-b);
 const pos=x=>[270+131*Math.sin(2*Math.PI*pts.indexOf(x)/pts.length),164-131*Math.cos(2*Math.PI*pts.indexOf(x)/pts.length)];
 let geom='';
 L.forEach((row,i)=>{
 let z=vec[i],y=50+27*i,c=parity(z&m)?green:red;
 s+=text(10,y+15,row.join(' '),'start')+rect(481,y,20,20,c)+text(491,y+15,parity(z&m),'middle','white');
 for(let j=0;j<10;j++)s+=rect(131+32*j,y,28,20,(z>>j&1)?green:'#dce4df');
 for(let j=0;j<3;j++)geom+=line(...pos(row[j]),...pos(row[(j+1)%3]),c,2);
 });
 pts.forEach(p=>geom+=dot(...pos(p),15,paper,ink,1)+text(pos(p)[0],pos(p)[1]+5,p));
 for(let j=0;j<10;j++)s+=text(144+32*j,34,(m>>j)&1,'middle',blue)+text(144+32*j,271,0);
 html('parity',s+text(15,271,'XOR','start')+text(492,271,0)+text(265,310,'Demand XOR = 1      Actual XOR = 0','middle',red));html('geometry',geom);
 html('cstatus','<strong>Impossible at mask '+m+'.</strong> Every alternating pairing fails at least one row. All 32,768 five-bit refinements have a certificate. The controlled search in four bits leaves 903 of 1,024 tables without this obstruction.');
}
on('type',obstruction);on('pair',obstruction);btn('best',()=>{let scores=Array.from({length:1024},(_,i)=>C[val('type')].cycle.filter(r=>!parity(coeff(r)&i)).length);$('pair').value=scores.indexOf(Math.min(...scores));obstruction()});obstruction();
let bad=false;for(let i of 'abc'){html(i,list(16,j=>opt(j)));on(i,grid)}
$('a').value=1;$('b').value=5;$('c').value=9;
function grid(){
 const idx=[val('a'),val('b'),val('c')],P=[G.pauli[0],G.pauli[1],G.pauli[bad?0:2]],addr=([x,z])=>x+128*z;
 let h=new Uint8Array(16384);
 for(let a of P[0])for(let b of P[1])for(let c of P[2])h[addr(a)^addr(b)^addr(c)]++;
 let n=h.filter(x=>x).length,words=idx.map((x,i)=>P[i][x]),x=0,z=0,r=0;
 for(let [u,v] of words){r^=parity(u&z);x^=u;z^=v}
 let key=x+128*z;
 stats('packFacts',[[n.toLocaleString('en-US'),'distinct product labels'],[h[key],'selected fibre size'],[Math.max(...h),'largest fibre']]);
 let s=text(177,25,'Shift X')+text(385,25,'Sign Z');
 [...words,[x,z]].forEach(([a,b],i)=>{
 let y=50+i*55+(i===3?18:0);s+=text(9,y+21,i===3?'XOR':(i===2&&bad?'A':'ABC'[i])+' '+idx[i],'start');
 [a,b].forEach((k,j)=>{for(let m=0;m<7;m++){let bit=k>>m&1,u=78+j*210+m*28;s+=rect(u,y,25,31,bit?(j?blue:green):'#dee6e5')+text(u+12,y+21,bit,'middle',bit?'white':ink)}})});
 html('work',s+line(12,206,516,206)+text(264,292,'phase '+(r?'−1':'+1')+'    /    shift '+x+'    /    sign '+z));
 let p='';
 for(let j=0;j<h.length;j++)if(h[j])p+=rect(132+2.15*(j%128),12+2.15*(j>>7),2.15,2.15,h[j]===1?green:red);
 html('field',p+dot(133+2.15*x,13+2.15*z,6,'none',gold,3)+text(268,310,'Shift →       Sign ↓'));
 html('pstatus',bad?'<b class="red">Least twin 0 and 257.</b> At the zero label, 16 histories share one address. Keeping this interface costs four extra repair bits.':'<strong>All triples separated.</strong> The 4,096 words have 16,777,216 ordered differences. They cover all 16,384 Pauli directions. The rarest occur 768 times.');
}
btn('collision',()=>{bad=true;for(let i of 'abc')$(i).value=0;grid()});btn('repair',()=>{bad=false;grid()});grid();
const W=data.checks.walsh;
html('sample',W.map((v,i)=>opt(i,i?'Control '+i:'Partial tag')).join(''));
function test(){
 const j=val('sample'),r=W[j],m=r.moments;let s='',Y=z=>255-z/170;
 stats('wstats',[[r.missing.toLocaleString('en-US'),'uncovered probes'],[r.collisions.toLocaleString('en-US'),'ordered collisions'],['1,408','universal lower bound on misses']]);
 for(let i=0;i<=4;i++)s+=line(66,Y(i*10000),508,Y(i*10000))+text(60,Y(i*10000)+4,i*10000,'end');
 s+=line(66,Y(1408),508,Y(1408),red,2)+text(75,Y(1408)-6,'proved floor','start',red);
 W.forEach((k,i)=>s+=dot(78+13*i,Y(k.missing),i===j?7:4,i===j?gold:green,i===j?ink:green,1,'fixture '+i));
 html('plot',s+text(285,284,'Fixture index   0 — 32'));
 let a=text(33,40,'Index','start')+text(33,110,'Naive','start')+text(33,184,'Repaired','start');
 data.audit.naive.forEach((q,i)=>{let x=121+25*i;a+=text(x+10,40,i)+rect(x,86,22,38,i===0?gray:q?green:red)+rect(x,160,22,38,i===0?gray:green)+text(x+11,111,q,'middle',paper)+text(x+11,185,+(i>0),'middle',paper)});
 html('tags',a+text(270,238,'0 = positive square    1 = negative square')+text(270,272,'Only index 0 is the identity'));
 html('wstatus','<strong>Fixture '+j+'.</strong> Sum of charge defects = '+r.mass.toLocaleString('en-US')+' over all probes. The proof forces at least 22,528. The nine-qubit construction works at four writes. An unrestricted eight-qubit construction remains open.');
}
on('sample',test);btn('closest',()=>{$('sample').value=W.map(t=>t.missing).indexOf(Math.min(...W.map(t=>t.missing)));test()});btn('original',()=>{$('sample').value=0;test()});test();
btn('dl',()=>{let a=document.createElement('a');a.download='Integration32.json';a.href=URL.createObjectURL(new Blob([JSON.stringify(data,null,1)],{type:'application/json'}));a.click();setTimeout(()=>URL.revokeObjectURL(a.href),2000)});
