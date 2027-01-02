'use strict';
const el=id=>document.getElementById(id), val=id=>Number(el(id).value), put=(id,x)=>el(id).textContent=x, html=(id,x)=>el(id).innerHTML=x,
 click=(id,fn)=>el(id).onclick=fn, on=(id,fn)=>el(id).oninput=fn, check=id=>el(id).checked,
 b=data.bank, A=data.native.roster, range=n=>Array.from({length:n},(_,i)=>i), fmt=n=>n.toLocaleString("en-US"),
 C=['#58e5c0','#ffab73','#85ceff','#8877b3'], green='#007464',blue='#066ca5',amber='#b34511';
function opts(id,arr,labels=arr){html(id,arr.map((n,j)=>'<option value="'+n+'">'+labels[j]+'</option>').join(''))}
for(const id of ['left','right','reader'])opts(id,A);
opts('z',range(256));
function B(x,y){return b.Q[x]^b.Q[y]^b.Q[x^y]}
function turn(i,x){return x^(B(i,x)?i:0)}
const cvs=el('cloud'),ctx=cvs.getContext('2d');
let az=-.5,tilt=.38,drag=null,moves=[],hits=[],twin=false;
function cloud(){
 const k=val('reader'),points={},c=Math.cos(az),s=Math.sin(az),r=Math.cos(tilt),t=Math.sin(tilt);
 let a=Math.min(107,305/(3.5*(Math.abs(c)+Math.abs(s))*Math.abs(t)+2.325*r));
 function xy(x,y,z){let p=x*c-y*s,q=x*s+y*c;return [615+a*p,346+a*(t*q-z*r),r*q+z*t]}
 for(let x of A)points[x]=xy((x&7)-3.5,((x>>3)&7)-3.5,((x>>6)-1.5)*1.55)
 ctx.clearRect(0,0,cvs.width,cvs.height);
 const line=(x,y,col,w)=>{ctx.beginPath();ctx.moveTo(x[0],x[1]);ctx.lineTo(y[0],y[1]);ctx.strokeStyle=col;ctx.lineWidth=w;ctx.stroke()};
 for(let i=0;i<8;i++){line(xy(i-3.5,-3.5,-2.325),xy(i-3.5,3.5,-2.325),'#204353',1.5);line(xy(-3.5,i-3.5,-2.325),xy(3.5,i-3.5,-2.325),'#204353',1.5)}
 for(let x of A)if(B(k,x))line(points[x],points[k],'#88caff76',1.6)
 for(let x of [...A].sort((i,j)=>points[i][2]-points[j][2])){
  let [u,v,d]=points[x],R=11+d*.83;ctx.beginPath();ctx.arc(u,v,R,0,Math.PI*2);
  ctx.fillStyle=hits[x]?C[1]:C[0];ctx.fill();ctx.lineWidth=2;ctx.strokeStyle='#082231';ctx.stroke();
  if([val('left'),val('right'),k].includes(x)){ctx.beginPath();ctx.arc(u,v,R+6,0,Math.PI*2);ctx.strokeStyle=x===k?C[2]:'#fff';ctx.lineWidth=3;ctx.stroke();ctx.font='bold 23px monospace';ctx.fillStyle='white';ctx.fillText(x,u+16,v-9)}
 }
 put('path','1 '+(b.orbitPaths[k].length?'via '+b.orbitPaths[k].map(i=>'T'+i).join(' · ')+' → '+k:'· initial axis'))
}
cvs.onpointerdown=e=>{drag=[e.clientX,e.clientY];cvs.setPointerCapture(e.pointerId)}
cvs.onpointermove=e=>{if(!drag)return;az+=(e.clientX-drag[0])*.009;tilt=Math.min(.66,Math.max(-.66,tilt+.006*(e.clientY-drag[1])));drag=[e.clientX,e.clientY];cloud()}
cvs.onlostpointercapture=cvs.onpointerup=cvs.onpointercancel=()=>drag=null;
cvs.onkeydown=e=>{if(e.key.startsWith('Arrow')){e.preventDefault();az+=(e.key=='ArrowRight')*.1-(e.key=='ArrowLeft')*.1;tilt=Math.max(-.66,Math.min(.66,tilt+(e.key=='ArrowDown')*.05-(e.key=='ArrowUp')*.05));cloud()}}
click('view',()=>{az=-.5;tilt=.38;cloud()})
function panel(){
 let l=val('left'),r=val('right'),x=l^r,z=val('z'),d=x^z,D=b.dist[d];
 for(let a of A)hits[a]=B(a,l)^B(a,r)^B(a,z);
 if(A.reduce((n,i)=>n+hits[i],0)!==D)throw Error('panel mismatch')
 put('source','x = '+x+' · z = '+z+' via ('+b.pairs[z].join(', ')+') · d = '+d);
 put('difference',D+' of 120 disagree');
 put('trace','Signed overlap '+(d?(b.Q[d]?'+1/15':'−1/15'):'1')+'  ·  '+(moves.length?moves.slice(-8).join(' → '):'no transport'));
 let n=d?[1,b.Q[d]?119:104,b.Q[d]?105:120]:[225,0,0];
 html('bar',n.map((a,i)=>a?'<i style="flex:'+a+';background:'+[C[2],C[0],C[1]][i]+'"></i>':'').join(''));
 html('law','<table>'+['Return','Other agreement','Disagree'].map((a,i)=>'<tr><td class="'+['sky','hl','warn'][i]+'">'+a+'</td><td>'+n[i]+' / 225</td><td>'+(100*n[i]/225).toFixed(3)+'%</td></tr>').join('')+'</table>');
 put('wrong',check('detach')?'Adversarial motion selected. Issuing a turn now violates the shared-frame premise.':'A common reader gives zero disagreement on identical ports at z = 0. Independent uniform readers would give 112/225.');
 cloud()
}
function setpair(x,z=0){[el('left').value,el('right').value]=b.pairs[x];el('z').value=z;moves=[];panel()}
for(let a of b.base){let e=document.createElement('button');e.textContent='T'+a;e.onclick=()=>{el('left').value=turn(a,val('left'));if(!check('detach'))el('right').value=turn(a,val('right'));moves.push((check('detach')?'L':'T')+a);panel()};el('turns').append(e)}
for(let id of ['left','right','z'])on(id,()=>{moves=[];panel()});on('reader',cloud);on('detach',panel);
click('odd',()=>setpair(1));click('even',()=>setpair(6));click('equal',()=>setpair(0));click('twin',()=>{twin=!twin;setpair(twin?3:1,1)});
el('reader').value=7;setpair(3);
const svg=(w,h,s)=>'<svg viewBox="0 0 '+w+' '+h+'" role="img">'+s+'</svg>',
 tx=(x,y,label,anchor='start',cls='')=>'<text x="'+x+'" y="'+y+'" class="'+cls+'" text-anchor="'+anchor+'">'+label+'</text>',
 line=(x,y,u,v,col='var(--rule)',width=1)=>'<path d="M'+x+' '+y+' L'+u+' '+v+'" stroke="'+col+'" stroke-width="'+width+'" fill="none"/>',
 rect=(x,y,w,h,fill)=>'<rect x="'+x+'" y="'+y+'" width="'+w+'" height="'+h+'" rx="2" fill="'+fill+'"/>',
 dot=(x,y,col)=>'<circle cx="'+x+'" cy="'+y+'" r="5" fill="'+col+'" stroke="white"/>',
 path=(pts,col)=>'<polyline points="'+pts.join(' ')+'" fill="none" stroke="'+col+'" stroke-width="3" stroke-linejoin="round"/>';
function prices(){
 let t=val('s'),v=+check('vertex'),q=x=>v+8-Math.log2(x),c=x=>v+7-(x-2)*Math.log2(1.5),gap=x=>1000*(c(x)-q(x));
 let X=x=>61+492*(x-2);
 for(const id of ['curve','gap']){
   let g=id==='gap',h=g?184:249,Y=y=>h-33-(h-54)*(g?y/32:(y-6.4-v)/.6),s='';
   for(let y of g?[0,10,20,30]:[6.4+v,6.6+v,6.8+v,7+v])s+=line(61,Y(y),553,Y(y))+tx(49,Y(y)+5,g?y:y.toFixed(1),'end');
   for(let u of range(6).map(i=>2+i/5))s+=tx(X(u),h-8,u.toFixed(1),'middle');
   for(let [fn,col]of g?[[gap,green]]:[[q,blue],[c,amber]]){s+=path(range(181).map(j=>{let x=2+j/180;return X(x)+','+Y(fn(x))}),col)+dot(X(t),Y(fn(t)),col)}
   s+=line(X(t),12,X(t),h-30,'#102d4099',1.4);html(id,svg(583,h,s))
 }
 put('parameter','s = '+t.toFixed(8));put('cap','c = '+((t-1)/255*100).toFixed(6)+'%')
 put('cr',c(t).toFixed(10));put('qr',q(t).toFixed(10));put('excess',Math.max(0,gap(t)*.001).toFixed(10))
 put('hint',Math.abs(t-32/15)<1e-9?'At 32/15 the quantum tape attains this rate at every horizon. The classical formula is an asymptotic price.':(t===3||t===2)?'An integer list can attain the quantum information bound.':'Noninteger list size forces a strict cost for classical memory.');
 html('plan',range(30).map(i=>'<i style="flex:1;background:'+(Math.floor((i+1)*(t-2)+1e-10)>Math.floor(i*(t-2)+1e-10)?amber:blue)+'"></i>').join(''));
}
on('vertex',prices);on('s',prices);
for(let [id,x]of [['native',32/15],['peak',1/Math.log(1.5)],['tie',3]])click(id,()=>{el('s').value=x;prices()});
prices()
let removed=false;
opts('frame',range(data.fusion.length),data.fusion.map(q=>q.s));el('frame').value=1
function lift(){
 let f=data.fusion[val('frame')],s='';
 f.preview.forEach((vs,i)=>{let x=48;s+=tx(34,i*30+21,i+1,'end');for(let [j,v]of vs.entries()){
  let w=405*v/vs.reduce((a,b)=>a+b,0);
  s+=rect(x,5+i*30,Math.max(.4,w-1.8),22,v===f.denominator**2?C[0]:C[2-j%2]);x+=w
 }});
 html('blocks',svg(470,278,s))
 html('frameStats','<div class="big">'+fmt(f.D)+' × '+fmt(f.r)+'</div><small>Ambient dimension × rank per colour &nbsp; · &nbsp; false return '+f.c+'<br>Largest tested block row touches '+f.max_row+' columns.</small>')
 let w=removed?data.writer.removed:data.writer.signed,m=w.ppm;s='';
 for(let i of [0,40,80,120])s+=tx(46,246-i*1.8,i+'k','end')+line(55,241-i*1.8,460,241-i*1.8)
 m.forEach((v,i)=>{let word=(i+2).toString(2).slice(1);s+=rect(56+i*13.44,241-v*.0018,10,v*.0018,w.negative.includes(word)?C[1]:C[0])})
 for(let [i,l] of [[1,1],[4,2],[10,3],[22,4]])s+=tx(56+i*13.44,266,'t'+l,'middle')
 html('correction',svg(470,278,s));put('sign',removed?'Restore signs':'Remove signs');
 html('ablation','<div class="big '+(removed?'warn':'hl')+'">'+w.negative.length+' / 30 invalid</div><small>'+(removed?'Broken on words '+w.negative.join(', '):'Positive correction on every prefix. Exact mixture verified.')+'<br>Widths '+w.widths.join(' → ')+' &nbsp; · &nbsp; '+fmt(w.gram)+' Grams</small>')
}
click('sign',()=>{removed=!removed;lift()});on('frame',lift);lift();
function depth(){
 let T=val('horizon'),b=check('guard')?240:120,h=val('payload'),n=BigInt(h)*BigInt(b)**BigInt(T);
 put('t',T);put('total',fmt(n));put('formula','h × bᵀ = '+fmt(h)+' × '+b+'^'+T+'  ·  '+(n-1n).toString(2).length+' fixed binary slots');
 let m=Math.max(T,5),X=t=>63+465*t/m,Y=x=>261-224*x/(m*Math.log2(b)),s='';
 for(let k=0;k<=4;k++){let v=m*Math.log2(b)*k/4;s+=line(63,Y(v),533,Y(v))+tx(54,Y(v)+4,v.toFixed(1),'end')}
 s+=tx(62,18,'log₂ dimension · comparison with vertex option')+tx(529,313,'Write depth','end');
 for(let t=0;t<=m;t++)if(t===T||t%Math.ceil(m/8)===0&&Math.abs(t-T)>.04*m)s+=tx(X(t),285,t,'middle');
 for(let i of [0,1]){
  let y=t=>Y((t-i)*Math.log2(b));let c=i?amber:green;s+=path(range(T+1-i).map(j=>X(j+i)+','+y(j+i)),c);
  for(let t=i;t<=T;t++)s+=dot(X(t),y(t),c)
 }
 s+=rect(73,56,14,14,green)+tx(96,68,'Reachable span')+rect(73,81,14,14,amber)+tx(96,93,'Return rank')
 html('depthplot',svg(570,320,s))
}
on('guard',depth);on('payload',depth);on('horizon',depth);depth()
function coverage(active){
 let m=active?b.menu:b.base,x=range(256).filter(v=>m.every(a=>B(a,v)));
 put('guardnote',x.length?'Grade '+x[0]+' is active to every original axis. The silent-cover proof fails for this menu.':'All 256 grades admit a silent command. The actor 3 is produced from 1 and 2. All 1,120 minimal covers have three actors.');
 el('three').classList.toggle('on',active);el('seeds').classList.toggle('on',!active)
}
click('seeds',()=>coverage(false));click('three',()=>coverage(true));coverage(true)
html('reducer','<table><tr><th>Depth</th><th>Words</th><th>Span</th><th>Rank</th></tr>'+data.layers.layers.map(a=>'<tr><td>'+a.t+'</td><td>'+fmt(a.histories)+'</td><td>'+a.dimension+'</td><td>'+a.rank+'</td></tr>').join('')+'</table>')


function tour(){
 const i=val('tour'),c=data.cycle,x=c[i],y=c[(i+1)%120];
 put('tourtext',(i+1)+' / 120');put('moving','Reader '+x+' → '+y+'  ·  actor '+(x^y));
 html('tourstrip',c.map((a,j)=>'<i style="flex:1;'+(j===i?'outline:2px solid white;':'')+'background:'+(b.base.includes(a^c[(j+1)%120])?C[0]:C[1])+'"></i>').join(''))
}
on('tour',()=>{tour();el('reader').value=data.cycle[val('tour')];cloud()});tour()
