'use strict'
const $=s=>document.getElementById(s),n=s=>Number($(s).value),set=(s,v)=>$(s).innerHTML=v,data=JSON.parse($('store').textContent),seq=k=>Array.from({length:k},(_,i)=>i)
const ink='#102d3f',green='#007970',orange='#ad4613',violet='#5856ae',grid='#d6e0e5',soft='#4b6776',cream='#e1f5f4',gold='#ffc674',mint='#53e2c3',peach='#ff9569',pi=Math.PI,deg=pi/180
const log=Math.log2,cos=Math.cos,sin=Math.sin,sqrt=Math.sqrt
const label=(x,y,s,c=ink,f=15,a='start',w=400)=>'<text x="'+x+'" y="'+y+'" fill="'+c+'" text-anchor="'+a+'" font-size="'+f+'" font-weight="'+w+'">'+s+'</text>'
const rect=(x,y,w,h,c,r=0)=>'<rect x="'+x+'" y="'+y+'" width="'+w+'" height="'+h+'" fill="'+c+'" rx="'+r+'"/>'
const line=(x,y,a,b,c=grid,w=1,d='')=>'<line x1="'+x+'" y1="'+y+'" x2="'+a+'" y2="'+b+'" stroke="'+c+'" stroke-width="'+w+'" stroke-dasharray="'+d+'"/>'
const dot=(x,y,r,c)=>'<circle cx="'+x+'" cy="'+y+'" r="'+r+'" fill="'+c+'"/>'
const path=(arr,c,w=2,d='',fill='none')=>'<polyline points="'+arr.map(x=>x.join(',')).join(' ')+'" fill="'+fill+'" stroke-width="'+w+'" stroke="'+c+'" stroke-linejoin="round" stroke-dasharray="'+d+'"/>'
const chart=(id,width,height,name,s)=>set(id,'<svg viewBox="0 0 '+width+' '+height+'" role="img" aria-label="'+name+'">'+s+'</svg>')
const row=(a,b,c='')=>'<div class="fact"><span>'+a+'</span><strong class="'+c+'">'+b+'</strong></div>'
function tabs(id,ls,start,fn){let z=$(id);z.dataset.idx=start;set(id,ls.map((x,i)=>'<button aria-pressed="'+(i===start)+'">'+x+'</button>').join(''));Array.from(z.children).forEach((q,i)=>q.onclick=()=>{z.dataset.idx=i;for(let x of z.children)x.setAttribute('aria-pressed',x===q);fn()})}
const gv=$('globe'),ctx=gv.getContext('2d')
function globe(){
let az=n('az'),el=n('el'),a=az*deg,e=el*deg,j=+$('situations').dataset.idx;
set('azv',az+'°');set('elv',el+'°')
let D=ctx;D.setTransform(2,0,0,2,0,0);D.fillStyle='#0d283b';D.fillRect(0,0,720,505)
const map=([x,y,z])=>{let X=x*cos(a)-y*sin(a),q=x*sin(a)+y*cos(a);return[355+198*X,257-198*(cos(e)*z-sin(e)*q),sin(e)*z+cos(e)*q]}
function draw(arr,c,w=1,ds=[]){D.beginPath();arr.map((p,i)=>i?D.lineTo(...p.slice(0,2)):D.moveTo(...p.slice(0,2)));D.strokeStyle=c;D.lineWidth=w;D.setLineDash(ds);D.stroke();D.setLineDash([])}
function circle(x,y,r,c,w=0){D.beginPath();D.arc(x,y,r,0,2*pi);if(w){D.strokeStyle=c;D.lineWidth=w;D.stroke()}else{D.fillStyle=c;D.fill()}}
function txt(x,y,s,c='#e8f6ff',f=17,al='left'){D.fillStyle=c;D.font=f+'px "Liberation Sans", sans-serif';D.textAlign=al;D.fillText(s,x,y)}
let light=D.createRadialGradient(280,145,16,352,248,214);light.addColorStop(0,'#294e60');light.addColorStop(.74,'#193c50');light.addColorStop(1,'#102e43')
circle(355,257,198,light);circle(355,257,198,'#7fa2b3',1.6)
function wire(fn){let prev=map(fn(0));for(let i=1;i<=112;i++){let pt=map(fn(i/112));draw([prev,pt],pt[2]>0?'#96b7c448':'#9aa8c120',.94);prev=pt}}
for(let m=-5;m<=5;m++){let t=m*pi/12;wire(u=>[cos(t)*cos(u*pi*2),cos(t)*sin(u*pi*2),sin(t)])}
for(let m=0;m<12;m++)wire(u=>[cos(pi*m/12)*cos(2*pi*u),sin(pi*m/12)*cos(2*pi*u),sin(2*pi*u)])
seq(3).forEach(i=>{let v=seq(3).map(k=>+(i===k)*1.12),q=map(v);draw([map(v.map(x=>-x)),q],'#9abcc9',1.2,[5,6]);txt(q[0],q[1]+5,'XYZ'[i],'#d4e5ed',17,'center')})
let A=[.8,0,.6],B=[-.8,0,.6],C=[0,.8,.6],E=[0,-.8,.6]
let [x,y]=[[A,B],[B,A],[C,E],[A,E],[[0,.8,-.6],[0,-.8,-.6]]][j]
let chord=(a,b,c,d)=>{let v=map(a),u=map(b);draw([v,u],c,4.6,d);for(let [k,p]of [v,u].entries()){circle(p[0],p[1],9,'#0d283b');circle(p[0],p[1],7,c,k?3:0)}}
chord(A,B,mint,[]);chord(x,y,peach,[8,6])
if(j===2||j===3){let pt=map(j===2?[0,0,.6]:A);circle(pt[0],pt[1],14,gold,2.7);if(j===2)circle(pt[0],pt[1],4,gold)}
for(let i=0;i<2;i++){let y=30+i*27,col=i?peach:mint;draw([[22,y],[55,y]],col,3,i?[6,4]:[]);txt(66,y+5,'choice '+i,col,16)}
txt(695,34,'BLOCH  /  3D','#b1cfdc',15,'right')
txt(22,479,j===4?'Planes at ± 0.6':'Common plane z = 0.6','#b1cfdc',16);txt(695,479,['Same rays','Reversed signs','One interior density','One endpoint','No intersection'][j],gold,16,'right')
}
function geo(){
globe()
let j=+$('situations').dataset.idx,t=n('T'),v=data.rank.curves[j]
set('Tv',t+' updates');set('bill','<div class="num">'+BigInt(v.cost[t-1]).toLocaleString('en-US')+' states</div><div class="equation">D<sub>T</sub> = 2 × '+v.h+' × '+v.r+'<sup>T−1</sup></div>')
let x=i=>42+(i-1)*14.4,y=d=>264-log(d)*3.62,s=label(42,16,'log₂ dimension',soft,14)
for(let m=0;m<=64;m+=16)s+=line(42,y(2**m),490,y(2**m))+label(32,y(2**m)+4,m,soft,13,'end')
for(let m of [1,8,16,24,32])s+=label(x(m),285,m,soft,13,'middle')
s+=line(x(t),23,x(t),264,ink,1.1,'4 3')
for(let i of [0,1,2,3,4].filter(i=>i!==j).concat(j)){
let u=data.rank.curves[i],col=i===j?green:'#9cabb8'
s+=path(u.cost.map((c,i)=>[x(i+1),y(Number(c))]),col,i===j?3.5:1.4)
if(i===j)s+=dot(x(t),y(Number(u.cost[t-1])),5,orange)}
for(let m of [2,3,4])s+=label(499,y(4*m**31)+6,'×'+m,m===v.r?green:soft,14)
chart('growth',537,312,'All five exact dimension laws, selected law in green',s+label(263,305,'Horizon T',soft,14,'middle'))
set('geometry','<strong>First span '+v.h+' · growth base '+v.r+'</strong><p>'+['Both segments and the initial rays coincide. The choice introduces no further distinction.','The same segment is traversed in opposite directions. Two different first rays double the finite cost.','A common mixed density lets two orthogonal pairs share one direction. Only three dimensions are needed for each copy.','The starting rays agree. The common endpoint saves one dimension per copy and halves the first span.','No nonzero vector can lie in both spans. Its reduced density would have to lie on both disjoint segments.'][j]+'</p>')}
tabs('situations',['Equal','Swapped','Crossing','Endpoint','Skew'],2,geo)
let pointer;
gv.onpointerdown=e=>{pointer=[e.clientX,e.clientY,n('az'),n('el')];gv.setPointerCapture(e.pointerId)}
gv.onpointermove=e=>{if(!pointer)return;$('az').value=pointer[2]+(e.clientX-pointer[0])*.7;$('el').value=pointer[3]+(e.clientY-pointer[1])*.6;globe()}
gv.onlostpointercapture=()=>pointer=null
$('T').oninput=geo;$('az').oninput=$('el').oninput=globe;geo()
const h=p=>p===0||p===1?0:-p*log(p)-(1-p)*log(1-p)
function rates(){
let b=n('bias')/100,t=n('amp')*sqrt(1-b*b)/100,r=v=>1+h((1-v)/2)/2
let x=v=>64+452*v,y=v=>246-305*(v-.98)
let s=label(64,17,'Bits',soft,13)
for(let q=10;q<=16;q++)s+=line(64,y(q/10),516,y(q/10))+label(54,y(q/10)+5,(q/10).toFixed(1),soft,14,'end')
for(let i=0;i<=5;i++)s+=label(x(i/5),264,(i/5).toFixed(1),soft,14,'middle')
s+=line(x(b),32,x(b),244,soft,1,'3 5')+line(64,y(log(3)),516,y(log(3)),orange,2.5)+line(64,y(1),516,y(1),violet,2.5)+path(seq(201).map(i=>[x(i/200),y(r(i/200))]),green,3.3)
for(let [v,c] of [[log(3),orange],[r(b),green],[1,violet]])s+=dot(x(b),y(v),5,c)
s+=label(361,47,'Exact, sequential',orange,14,'start',600)+label(108,146,'Vanishing error',green,15,'start',600)+label(108,225,'Parallel limit',violet,14,'start',600)+label(290,288,'Bias b',ink,14,'middle')
chart('prices',550,298,'Price by bias in three contracts',s)
set('bv',b.toFixed(2));set('tv',t.toFixed(4)+' / '+sqrt(1-b*b).toFixed(4))
set('exact',row('Sequential · exact',log(3).toFixed(10),'c2')+row('Sequential · vanishing error',r(b).toFixed(10),'c1')+row('Parallel · width first','1.0000000000','c3'))
let u=q=>45+460*q,v=q=>269-237*q,A=seq(201).map(i=>[u(i/200),v(sqrt(1-i/200))]),B=seq(201).map(i=>[u(i/200),v(sqrt(1-(i/200)**2))])
s=rect(45,32,460,237,'#f2f5f7')+path([...B,...A.slice().reverse()],'none',0,'','#fae4cf')+path([[45,269],...A],'none',0,'','#d7f2e9')
for(let i=0;i<=5;i++)s+=label(35,v(i/5)+4,(i/5).toFixed(1),soft,13,'end')+label(u(i/5),289,(i/5).toFixed(1),soft,13,'middle')
s+=path(A,green,2.4)+path(B,orange,2.4)+label(55,19,'Transverse signal t',soft,14)+label(83,192,'One bit attainable',green,15,'start',600)+label(320,121,'Excess',orange,14,'start',600)+label(430,65,'Invalid',soft,14)+line(u(b),269,u(b),v(t),ink,1,'3 3')+dot(u(b),v(t),7,'white')+dot(u(b),v(t),5,ink)+label(273,310,'Bias b',ink,14,'middle')
chart('phase',550,320,'One-bit region separated from the excess region by square root of one minus bias',s)
let w=sqrt(1-b),lo=1+(t-w)**2/(8*Math.LN2)
set('reading','<div class="inset '+(t>w?'warn':'')+'"><strong>'+(n('amp')===100?'Pure boundary · R = '+r(b).toFixed(9):t>w?'Positive excess · R ≥ '+(Math.floor(lo*1e8)/1e8).toFixed(8):'Exact rate · R = 1')+'</strong><p>One bit suffices through t = √(1−b) ≈ '+w.toFixed(5)+'. '+(t>w&&n('amp')<100?'This is a converse. The full mixed-state price can be higher.':'The upper arc is the boundary of physical states.')+'</p></div>')
}
$('bias').oninput=$('amp').oninput=rates;$('reset').onclick=()=>{$('bias').value=60;$('amp').value=100;rates()};$('full').onclick=()=>{$('bias').value=60;$('amp').step=.5;$('amp').value=87.5;rates()};rates()
function game(){
let i=n('event'),j=+$('modes').dataset.idx,a=['Z','−Z','−Z','Z','X','−X'],cells=[j===2?'I':'iI',...a,...(j===1?a:a.slice().reverse())],p=k=>[310+184*sin(k*pi*2/13),241-184*cos(k*pi*2/13)]
let s=rect(0,0,620,490,'#102b3e',6)+'<circle cx="310" cy="241" r="184" fill="none" stroke="#7894a3" stroke-width="1.5"/>'
for(let sign of [1,-1]){
let c=sign===1?mint:peach,target=sign===1?i:13-i
s+=path(seq(101).map(k=>p(13+sign*(i*k/100))),c,4)+line(...p(target),310,241,c,1,'4 5')}
s+=dot(310,241,102,'#0d2535')+label(310,210,'Selected at the marker','#a7c8d7',14,'middle')+label(310,252,cells[i]+'   /   '+cells[13-i],'#fff',31,'middle',600)+label(310,284,'event '+i,gold,15,'middle')
for(let k=0;k<13;k++){let [x,y]=p(k),c=k===0?gold:k===i?mint:k===13-i?peach:'#284c60';s+=dot(x,y,27,c)+label(x,y+5,cells[k],c==='#284c60'?'white':ink,17,'middle',700)+label(310+(x-310)*1.22,246+(y-241)*1.22,k,'#c0d7df',13,'middle')}
s+=label(20,26,'↺  Adjoint',peach,15)+label(600,26,'Forward  ↻',mint,15,'end')
chart('torus',620,490,'Mirrored lookup ring',s)
set('iv',i+' / 6');set('slot','Locations <strong>'+i+'</strong> and <strong>'+(13-i)+'</strong> store '+cells[i]+' and '+cells[13-i]+'. '+(j===2?'No phase marker survives.':cells[i]===cells[13-i]?'Both blocks agree at this event.':'The two blocks disagree.'))
let arr=data.trace[['correct','reversed','absent'][j]],score=arr.map((a,i)=>i===0?(a==='0'?8:0):a==='0'?0:1)
s=label(9,23,'Absolute residual × 104',soft,13)
for(let q of [0,1,4,8])s+=line(34,163-15*q,485,163-15*q)+label(25,167-15*q,q,soft,12,'end')
score.forEach((v,i)=>{s+=rect(42+i*32,163-Math.max(3,v*15),23,Math.max(3,v*15),v?orange:green,1)+label(54+i*32,185,i===0?'A':i<4?'S'+i:'L'+(i-3),soft,11,'middle')})
chart('defects',500,199,'Marker, three normalization tests, ten losing moments',s)
set('test','<strong>'+score.filter(v=>!v).length+' / 14 constraints satisfied</strong><p>'+['The shared shift, adjoint and marker satisfy every equation. The rounded table has an internal one-bit writer.','Copying instead of reflecting the six events breaks four losing moments. Each excess equals 1/104.','Removing the phase makes the marker operator zero. All the loss tests pass vacuously, while the required mass disappears.'][j]+'</p>')
}
tabs('modes',['Mirrored','Copied','No marker'],0,game);$('event').oninput=game;game()
let history=[['−','X'],['+','Z'],['−','I']]
function writer(){
let h=history.length,origin=h>1?history[h-2][0]:'+',v=h?history[h-1][0]:'+',c=h?history[h-1][1]:'—',s=rect(0,0,550,304,'#102e40',5)
s+=label(23,28,'CURRENT',mint,13)+label(211,28,'WORK','#abcad7',13)+label(399,28,'PURIFICATION','#abcad7',13)
for(let [x,t]of [[28,v],[219,'I / 2'],[416,'kept']])s+=rect(x,42,87,49,'#254e61',6)+label(x+43,74,t,'white',22,'middle')
s+=label(23,132,'QUEUE   /   5 QUBITS','#abcad7',13)+label(521,132,'latest ↓',mint,14,'end')
for(let i=0;i<5;i++){let j=h+i-5;s+=rect(24+i*102,151,92,62,j<0?'#183b4c':i===4?mint:'#41647a',6)+label(70+i*102,188,j<0?'blank':'bit '+(j+1),j>=0&&i===4?ink:'#eaf4f7',16,'middle')}
s+=label(23,255,'Analyst’s trace','#abcad7',13)+label(23,282,history.map(x=>'('+x.join(', ')+')').join('   →   ')||'Known initial vertex +',gold,16)
chart('writer',550,304,'One blank consumed per command with a retained work qubit and seed',s)
set('stats',row('Current stop',h+' of 5')+row('Hidden origin · letter',h?origin+'  ·  '+c:'no input')+row('Paid dimension, including purification','256 states')+row('Nonempty histories checked','9,330','c1'))
$('step').disabled=h===5
}
$('step').onclick=()=>{if(history.length<5)history.push([$('dest').value,$('letter').value]);writer()};$('again').onclick=()=>{history=[];writer()};writer()
let W=data.words.paths,ix=new Map(W.map((w,i)=>[w,i])),cnt=Array(Math.max(...W.map(w=>w.length))+1).fill(0);W.forEach(w=>cnt[w.length]++)
function proof(){
let i=n('word'),w=W[i],peak=Math.max(...cnt),s=label(19,18,'Words at each written depth',soft,14),wid=520/cnt.length
cnt.forEach((z,k)=>{let h=z*155/peak;s+=rect(20+wid*k,201-h,wid-1.3,h,w.length===k?orange:green)+((k%10===0||k===cnt.length-1)?label(20+wid*k,220,k,soft,12,'middle'):'')})
s+=label(538,20,'Depth '+w.length+'  ·  '+cnt[w.length]+' words',ink,14,'end',600)
chart('tree',556,237,'Counts by depth in the actual prefix table',s)
set('wv',i+' / '+(W.length-1));set('wordview','<span class="mono">'+(w||'empty')+'</span><br>Signed trace '+data.trace.basis[i]+' / 104 &nbsp;·&nbsp; '+(i?'Parent '+ix.get(w.slice(0,-1))+' with appended '+w.at(-1):'Root of the isometry'));$('parent').disabled=!i
}
$('word').max=W.length-1;$('word').value=W.length-1;$('word').oninput=proof;$('parent').onclick=()=>{$('word').value=ix.get(W[n('word')].slice(0,-1));proof()};$('long').onclick=()=>{$('word').value=W.length-1;proof()};$('one').onclick=()=>{$('word').value=1;proof()};proof()
$('json').onclick=()=>{let a=document.createElement('a');a.href=URL.createObjectURL(new Blob([$('store').textContent],{type:'application/json'}));a.download='Obelisk-28.json';a.click();setTimeout(()=>URL.revokeObjectURL(a.href),1000)}
