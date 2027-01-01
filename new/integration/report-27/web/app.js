"use strict"
const $=id=>document.getElementById(id),data=JSON.parse($('data').textContent),ink='#143443',sea='#00796e',iris='#5657ac',sun='#ae480e',pale='#d8e4e3',soft='#4c6976';
const val=id=>+$ (id).value,seq=n=>Array.from({length:n},(_,i)=>i),write=(id,s)=>$(id).innerHTML=s;
function svg(id,w,h,desc,s,extra=''){write(id,'<svg viewBox="0 0 '+w+' '+h+'" role="img" aria-label="'+desc+'" '+extra+'>'+s+'</svg>')}
const label=(x,y,s,f=14,c=ink,a='start',wt=400)=>'<text x="'+x+'" y="'+y+'" fill="'+c+'" text-anchor="'+a+'" font-size="'+f+'" font-weight="'+wt+'">'+s+'</text>';
const rect=(x,y,w,h,c,r=0)=>'<rect x="'+x+'" y="'+y+'" width="'+w+'" height="'+h+'" fill="'+c+'" rx="'+r+'"/>';
const line=(x,y,u,v,c=pale,h=1,d='')=>'<line x1="'+x+'" y1="'+y+'" x2="'+u+'" y2="'+v+'" stroke="'+c+'" stroke-width="'+h+'" stroke-dasharray="'+d+'"/>';
const dot=(x,y,r,c)=>'<circle cx="'+x+'" cy="'+y+'" r="'+r+'" fill="'+c+'"/>';
const curve=(xy,c,w=2,d='')=>'<polyline fill="none" stroke="'+c+'" stroke-width="'+w+'" stroke-linejoin="round" stroke-dasharray="'+d+'" points="'+xy.map(p=>p.join(',')).join(' ')+'"/>';
function choices(id,arr,init){let a=$(id);a.innerHTML=arr.map((s,i)=>'<button aria-pressed="'+(i===init)+'">'+s+'</button>').join(' ');a.dataset.n=init;Array.from(a.children).forEach((b,i)=>b.onclick=()=>{a.dataset.n=i;Array.from(a.children).forEach(x=>x.setAttribute('aria-pressed',x===b));contact()})}
choices('letters',['++','+−','−+','−−'],1);choices('origins',['i = 0','i = 1','Fair mean'],0)
const state=(x,v,a,name,id)=>{
let r=88,y=118,X=x+.2*r,Y=y-v*r,col=id?iris:sea;
let t=dot(x,y,r,'url(#glow)')+'<ellipse cx="'+x+'" cy="'+y+'" rx="88" ry="18" stroke="#acc4c9" fill="none" stroke-dasharray="3 4"/><circle cx="'+x+'" cy="'+y+'" r="88" fill="none" stroke="#9cb1bc"/>';
t+=line(x-99,y,x+99,y,'#a2b6ba')+line(x,y-99,x,y+99,'#a2b6ba')+label(x+102,y+5,'X',13)+label(x-4,15,'Z',13);
t+=line(X,Y,X,y,col,1,'3 3')+line(x,y,X,Y,col,3)+dot(X,Y,5,col)+label(x,240,name+'  ·  (0.2, 0, '+v.toFixed(1)+')',17,col,'middle',600);
return t}
function contact(){
let j=val('dest'),n=+$('letters').dataset.n,i=+$('origins').dataset.n,a=n>=2?-1:1,c=n%2?-1:1;
let u=seq(2).map(k=>{let y=35+70*k,on=i===2||k===i,col=on?sea:'#a7b8b8';
return line(75,y,214,70,col,on?3:1,on?'':'4 4')+dot(56,y,20,col)+label(56,y+6,'i'+k,16,'white','middle',700)}).join('');
u+=label(121,18,'hidden',14,soft)+line(210,70,560,70,ink,2)+rect(202,37,146,66,ink,6)+label(275,64,'U ('+j+', '+['++','+−','−+','−−'][n]+')',19,'white','middle',600)+label(275,87,'closed update',14,'#a1ded0','middle')+rect(381,43,120,54,'#dcebe8',6)+label(441,65,'one terminal',14,ink,'middle')+label(441,84,'decoder',14,ink,'middle')+dot(570,70,25,sea)+label(570,76,'j'+j,17,'white','middle',700)+label(570,116,'+ two spins',14,sea,'middle');
svg('channel',640,136,'Two prior vertices feed one destination and a common decoder',u);
let s='<defs><radialGradient id="glow" cx="32%" cy="28%" r="75%"><stop stop-color="#ffffff"/><stop offset=".7" stop-color="#edf4f2"/><stop offset="1" stop-color="#d6e6ea"/></radialGradient></defs>';
s+=state(160,i===2?.4*a:i===0?.8*a:0,a,'Left',0)+state(480,i===2?.4*c:i===1?.8*c:0,c,'Right',1);
svg('spheres',640,257,'Bloch vectors in the X Z plane',s)
write('state',i===2?'Fair diagnostic mixture. These are the two reduced states. Their tensor product would have the wrong joint Z ⊗ Z moment.':(i===0?'Only a acts. Changing c leaves this terminal state unchanged.':'Only c acts. Changing a leaves this terminal state unchanged.')+' The sphere shows the X–Z plane with Y = 0.')
}
$('dest').onchange=contact;contact()
let ax=x=>24+411*(x-420)/125;
svg('axis',460,91,'Magnification of the sequential rate interval',label(18,15,'Microbits above 1.270000 bits / update',14,soft)+line(24,48,435,48,ink,1)+rect(ax(450.366546),37,ax(541.306944)-ax(450.366546),22,'#c2e7e2')+line(ax(450.366546),30,ax(450.366546),66,iris,3)+line(ax(541.306944),30,ax(541.306944),66,sea,3)+dot(ax(422.09222),48,5,sun)+[420,450,480,510,540].map(x=>label(ax(x),83,x,14,ink,'middle')).join(''))
function degree(){let v=data.limits.a.map(a=>1/Number(a.split('/')[1])),n=val('degree'),x=i=>30+20*i,y=t=>8-Math.log10(t)*1.25;
$('price').textContent='d = '+n+'  ·  ≥ '+v[n].toExponential(2)+'*';
svg('jacobi',460,105,'Polynomial obstruction, log scale, plotted rounded',[-10,-30,-50].map(k=>line(30,y(10**k),430,y(10**k))+label(0,y(10**k)+4,'1e'+k,11,soft)).join('')+curve(v.map((t,i)=>[x(i),y(t)]),iris)+dot(x(n),y(v[n]),5,iris)+label(30,99,'0',12)+label(430,99,'20',12,ink,'end')+label(230,99,'degree    ·    * rounded',12,soft,'middle'))}
$('degree').oninput=degree;degree()
function drawHeat(){
let Z=data.spectrum.matrix,colors=['eef3ed','95cabf','368d88','155d68','12293f'].map(v=>v.match(/../g).map(t=>parseInt(t,16)));
function tone(v){let t=Math.max(0,Math.min(3.999,(12+Math.log10(Math.max(v,1e-15)))/3)),i=Math.floor(t);
return 'rgb('+colors[i].map((u,j)=>Math.round(u+(t-i)*(colors[i+1][j]-u))).join(',')+')'}
let s=label(284,14,'Column · +−',13,soft,'middle')+label(3,14,'++ ↓',13,soft);
for(let i=0;i<24;i++){if(i%4===0||i===23)s+=label(42+19*i+9,35,i+1,13,ink,'middle')+label(29,56+19*i,i+1,13,ink,'end')
for(let j=0;j<24;j++)s+=rect(42+19*j,42+19*i,18.55,18.55,i===j&&$('hide').checked?'#ebdfcb':tone(Z[i][j][1]/1e18))}
s+='<rect id="focus" width="18" height="18" fill="none" stroke="#e26521" stroke-width="2.6"/>'
svg('matrix',510,504,'Spectral overlap map, use arrow keys',s,'tabindex="0"')
let el=$('matrix').firstChild,i=23,j=21;
function move(){let a=$('focus');a.setAttribute('x',42+19*j);a.setAttribute('y',42+19*i);
write('cell','Level '+(i+1)+' × '+(j+1)+' &nbsp;·&nbsp; '+(i===j?'excluded from W':'inside W')+'<br>Mass ≈ '+(Z[i][j][1]*1e-18).toExponential(6)+' &nbsp; λ ratio ≈ '+(Math.max(v[i],v[j])/Math.min(v[i],v[j])).toFixed(4))}
let v=data.spectrum.spectrum[0].map(a=>+a[0]/1e16);move()
let clamp=q=>Math.min(23,Math.max(0,q));
el.onpointerdown=el.onpointermove=e=>{let pt=new DOMPoint(e.clientX,e.clientY).matrixTransform(el.getScreenCTM().inverse());i=clamp(Math.floor((pt.y-42)/19));j=clamp(Math.floor((pt.x-42)/19));move()}
el.onkeydown=e=>{let k=e.key;if(!k.startsWith('Arrow'))return;e.preventDefault();i=clamp(i+(k==='ArrowDown')-(k==='ArrowUp'));j=clamp(j+(k==='ArrowRight')-(k==='ArrowLeft'));move()}
}
$('hide').onchange=drawHeat;drawHeat()
function spectra(){
let x=i=>60+i*20,y=v=>18-61*(1+Math.log10(v));
let s=[.1,.01,.001].map(v=>line(60,y(v),520,y(v))+label(50,y(v)+4,v,13,soft,'end')).join('');
data.spectrum.spectrum.forEach((a,k)=>{let p=a.map((z,i)=>[x(i),y(+z[0]/1e16)]),c=k?iris:sea;s+=curve(p,c,2)+p.map(z=>dot(...z,3,c)).join('')+label(529,p[23][1]+4,k?'K':'M',13,c,'start',700)})
svg('spectra',555,187,'Log eigenvalues of command and overall means',s+label(60,179,'1',13)+label(520,179,'24',13,soft,'end')+label(290,179,'Level, ascending',13,soft,'middle'))
let v=[['Competitive ceiling',.15019955232,sea],['Tagged bound',.1601677056,sun],['Flat bound',.2502249116,iris]]
svg('pair',555,111,'Binary Holevo ceilings compared to flat and tagged costs',v.map(([t,v,c],i)=>label(1,24+i*35,t,15)+rect(158,10+i*35,1190*v,17,c,2)+label(169+1190*v,24+i*35,v.toFixed(6),15,c)).join(''))}
spectra()
const log=Math.log2;
function f(x){if(x>=1)return 1;if(x<.01)return x*x*(.5+x*x*(1/12+x*x*(1/30+x*x/56)))/Math.LN2;return ((1+x)*Math.log1p(x)+(1-x)*Math.log1p(-x))/(2*Math.LN2)}
const row=(name,number,c='')=>'<div class="line"><span class="'+c+'">'+name+'</span><strong>'+number+'</strong></div>'
function parity(){
let n=val('arity'),t=10**val('signal'),a=.5,b=1
for(let i=0;i<55;i++){let u=(a+b)/2;if(u*Math.atanh(u)/Math.LN2>n*f(u))b=u;else a=u}
let tau=a**n
function triple(t){let w=Math.max(t,tau),p=n*f(w**(1/n));return [t/w*p-f(t),n*f(t**(1/n))-f(t),p-f(w)]}
let x=k=>65+24*(k+24),y=k=>26+14.1*(1-k),c=[sun,sea,iris];
let s=rect(x(-24),y(1),x(-18)-x(-24),y(-24)-y(1),n===3?'#def0e8':'none');
for(let i=-24;i<=0;i+=4)s+=line(x(i),26,x(i),y(-24))+line(65,y(i),641,y(i))+label(x(i),404,'1e'+i,13,soft,'middle')+label(56,y(i)+4,'1e'+i,13,soft,'end')
s+=label(65,15,'Bits  ·  log scale',14)+label(355,435,'t   ·   log scale',15,ink,'middle')
let sets=seq(481).map(i=>[i/20-24,triple(10**(i/20-24))])
for(let j of [2,1,0])s+=curve(sets.map(([u,v])=>[x(u),y(Math.log10(v[j]))]),c[j],j?3.1:2,j===1?'7 3':'')
let k=val('signal'),v=triple(t);
s+=line(x(k),26,x(k),y(-24),ink,1.3,'4 3')+v.map((u,j)=>dot(x(k),y(Math.log10(u)),5,c[j])).join('')
s+=label(145,61,'Rᴡ   plateau',16,iris,'start',600)+label(260,136,'Even-sign upper',16,sea,'start',600)+label(410,235,'Cᴡ   generation',16,sun,'start',600)
svg('rates',670,450,'Rates on log axes',s)
const fmt=x=>x<.0001?x.toExponential(4):x.toPrecision(6);
$('chosen').textContent=fmt(t)
write('readout',row('Cᴡ   ·   generation',fmt(v[0]),'warm')+row('R*   ·   even-sign upper',fmt(v[1]),'sky')+row('Rᴡ   ·   Wyner execution',fmt(v[2]),'deep'))
let exact=t>=tau||n===3&&k<=-18;
write('status','<strong>'+(exact?'The teal value is optimal here.':'The teal value is an upper bound here.')+'</strong><p>'+(t>=tau?'Beyond contact all three prices coincide.':n===3?'The shaded interval t ≤ 10⁻¹⁸ is certified. The proof gives no maximal threshold.':'The optimum agrees for sufficiently small t. No explicit small-signal interval is certified here.')+'</p>')
let freq=Math.min(1,t/tau);
write('rare','At this t the Wyner design uses active letters with total probability <strong>'+fmt(freq)+'</strong>. '+(freq<1?'Execution may concentrate entirely on these '+2**(n-1)+' active laws.':'The source uses only active laws.')+' First contact τ ≈ '+tau.toFixed(5)+'.')
let vs=['V4','C4','S3','D4','Q8'].map(name=>{let g=data.groups[name].blocks.reduce((s,u)=>{let [m,d]=({R:[1,1],M:[1,2],C:[2,1],H:[4,1]})[u];return s+d*(m*d)**(n/2)},0);return n*g**(2/n)/(2*Math.LN2)})
svg('groups',455,166,'Leading small-interaction coefficient by group',['V₄','C₄','S₃','D₄','Q₈'].map((name,i)=>label(3,24+i*32,name,16)+rect(50,10+i*32,307*vs[i]/Math.max(...vs),17,i<2?sea:iris,2)+label(60+307*vs[i]/Math.max(...vs),24+i*32,vs[i].toFixed(4),15)).join(''))
}
$('arity').onchange=$('signal').oninput=parity;parity()
function stream(){
let k=val('cut'),a=i=>log(Number(data.access.data[i])),b=i=>log(data.access.program[i]);
let x=i=>50+4.93*i,y=v=>302-v*3.45
let s=label(50,22,'log₂ dimension   ·   installed schedules',15)+[0,8,24,48,73].map(v=>label(37,y(v)+4,v,13,soft,'end')+line(50,y(v),x(120),y(v))).join('')
for(let i of [0,8,32,56,73,81,100,120])s+=label(x(i),325,i,13,soft,'middle')
s+=curve(seq(121).map(i=>[x(i),y(a(i))]),sea,3)+curve(seq(121).map(i=>[x(i),y(b(i))]),iris,2.3,'5 3')+line(x(k),40,x(k),304,ink,1.2)+dot(x(k),y(a(k)),5,sea)+dot(x(k),y(b(k)),4,iris)
s+=label(270,64,'Data first  ·  73 qubits',16,sea,'middle',600)+label(296,243,'Program first  ·  146 states',16,iris,'middle',600)+label(x(100),253,'39 tail spins',14,soft,'middle')+label(350,354,'Arrivals consumed',15,ink,'middle')
svg('stream',670,370,'Two schedules for the identical 120-input effect',s)
$('cutval').textContent=k+' / 120'
write('cutinfo',row('Data first · log₂ space',a(k).toFixed(2),'sky')+row('Program first · log₂ space',b(k).toFixed(2),'deep'))}
function noise(){let e=val('err'),r=f(1-2*e),x=t=>43+t*766,y=v=>221-2.7*v;
let s=label(43,15,'Bits per update',14)+[0,18,36,54,73].map(v=>line(43,y(v),426,y(v))+label(34,y(v)+5,v,13,soft,'end')).join('');
s+=seq(6).map(i=>label(x(i/10),244,(i/10).toFixed(1),14,soft,'middle')).join('')+line(x(e),24,x(e),221,ink,1,'4 3')
for(let [n,c] of [[73,sea],[1,sun]])s+=curve(seq(251).map(i=>[x(i/500),y(n*f(1-i/250))]),c,2.7)+dot(x(e),y(n*r),5,c)
svg('noise',455,258,'Exact latest string rate and a fixed query',s)
$('noisval').textContent=(e*100).toFixed(1)+'%'
write('capacity',row('All late indices',(73*r).toFixed(5)+' bits','sky')+row('One fixed index',r.toFixed(5)+' bits','warm')+row('Only an unconditional sample','0 bits'))}
$('cut').oninput=stream;$('err').oninput=noise;stream();noise()
$('download').onclick=()=>{let a=document.createElement('a');a.href=URL.createObjectURL(new Blob([$('data').textContent],{type:'application/json'}));a.download='Obelisk-27.json';a.click();setTimeout(()=>URL.revokeObjectURL(a.href),1000)}
