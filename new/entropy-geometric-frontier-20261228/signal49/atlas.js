"use strict";
const $=id=>document.getElementById(id), v=id=>$(id).value, n=id=>+v(id), set=(id,s)=>$(id).innerHTML=s, put=(id,s)=>$(id).value=s;
const on=(ids,f)=>ids.split(' ').forEach(id=>$(id).oninput=f), click=(id,f)=>$(id).onclick=f, range=m=>Array.from({length:m},(_,i)=>i), sum=a=>a.reduce((x,y)=>x+y,0), eq=(x,y)=>String(x)===String(y),rat=q=>String(q).split('/').map(Number).reduce((a,b)=>a/b), fmt=x=>x.toLocaleString('en-US'), pm=x=>x>=0?'+'+x:'−'+(-x),sign=i=>i%2?-1:1;
const opt=(k,s)=>'<option value="'+k+'">'+s+'</option>', opts=(id,entries)=>set(id,entries.map(x=>opt(...x)).join('')), metrics=a=>a.map(([s,t])=>'<div>'+s+'<b>'+t+'</b></div>').join(''),table=(head,a,hot=-1)=>'<table><thead><tr>'+head.map(x=>'<th>'+x+'</th>').join('')+'</tr></thead><tbody>'+a.map((r,i)=>'<tr class="'+(i==hot?'sel':'')+'">'+r.map(c=>'<td>'+c+'</td>').join('')+'</tr>').join('')+'</tbody></table>';
const names={live:"Payload",panel:"Safe labels",price:"Calibration",laws:"Redraw",cone:"December 21",data:"Plates & source"};
set('tabs',Object.keys(names).map(k=>'<button data-tab="'+k+'">'+names[k]+'</button>').join(''));
function tab(k,scroll=true){for(let b of $('tabs').children){let t=b.dataset.tab;b.setAttribute('aria-current',String(k===t));$(t).hidden=k!==t}if(scroll)$('tabs').scrollIntoView()}
for(let b of $('tabs').children)b.onclick=()=>tab(b.dataset.tab);tab("live",false);
const steel='#48616a',teal='#007368',rust='#ae4026',blue='#345eac',ink='#142e41',grey='#d3dde2';
const svg=(s,w=480,h=264)=>'<svg viewBox="0 0 '+w+' '+h+'" xmlns="http://www.w3.org/2000/svg">'+s+'</svg>',line=(x,y,X,Y,c=ink,l=1)=>'<line x1="'+x+'" y1="'+y+'" x2="'+X+'" y2="'+Y+'" stroke="'+c+'" stroke-width="'+l+'"/>',dot=(x,y,c=teal,r=4)=>'<circle cx="'+x+'" cy="'+y+'" fill="'+c+'" r="'+r+'"/>',text=(x,y,s,a='middle')=>'<text x="'+x+'" y="'+y+'" text-anchor="'+a+'">'+s+'</text>',path=(points,c=teal,l=2)=>'<polyline fill="none" stroke="'+c+'" stroke-width="'+l+'" points="'+points.join(' ')+'"/>';
function axes(xs,ys,w=480,y0=22,y1=207){
 const x=i=>55+(w-80)*(i-xs[0])/(xs.at(-1)-xs[0]),y=j=>y1-(y1-y0)*(j-ys[0])/(ys.at(-1)-ys[0]);
 return {x,y,s:ys.map(j=>line(55,y(j),w-25,y(j),j===0?steel:grey)+text(45,y(j)+5,j,'end')).join('')+xs.map(i=>text(x(i),y1+21,i)).join('')};
}
const pos=(id,f)=>click(id,e=>{const r=$(id).querySelector('svg').getBoundingClientRect(),w=$(id).querySelector('svg').viewBox.baseVal.width;f(Math.max(0,Math.min(1,((e.clientX-r.left)*w/r.width-55)/(w-80))))});
const get=k=>JSON.parse(source[k+'.json'][1]),D=get('live'),S=get('panels'),H=get('hidden'),E=get('experiment'),lab=s=>text(240,255,s),dec=x=>'≈ '+x.toFixed(5);
const tag=Array(256),abc=x=>String.fromCharCode(65+tag[x]),bits=x=>[...x.toString(2)].filter(a=>a=='1').length%2;
S.spread.forEach((row,i)=>row.slice(1).forEach(x=>tag[x]=i))
const hit=(x,y)=>sum(H.J.map((r,i)=>(x>>i&1)*bits(y&r)))%2,turn=(a,x)=>x^(hit(a,x)*a)
const rad=v=>Math.sqrt((Number(v[1])+Number(v[2]))/2**81),radii=D.steps.map(s=>rad(s[5])),work=D.steps.map(s=>s[10].length)
function live(){
 let i=n('scan'),[j,k,p,q,u,v,a,b,w,bill,c]=D.steps[i],row=D.lap[j],offset=sum(work.slice(0,i))
 set('scanN',i+' of 0…383');set('scanStats',metrics([['Departure',j],['Grade → next',row[0]+' → '+row[2]],['Actor',row[1]],['Pre-step sign',pm(row[3])],['Phase',u[0]+' → '+v[0]],['Radius out',dec(radii[i])]]))
 for(let [id,arr,Y] of [['track',radii,[0,.25,.5,.75,1]],['steps',work,[0,100,200,300,400]]]){
  let {x,y,s}=axes([0,96,192,288,383],Y);
  set(id,svg(s+(id==='track'?line(x(0),y(.125),x(383),y(.125),rust):'')+arr.map((z,j)=>dot(x(j),y(z),teal,1.9)).join('')+line(x(i),22,x(i),207,blue)+dot(x(i),y(arr[i]),rust,5)+lab('Scan index')))
 }
 set('bill','Scan '+(k+1)+' of '+row[4]+' at this departure. '+bill+' renewal attempts + '+(c.length-bill)+' for service = '+c.length+'. First fits at ladder indices '+a+' and '+b+'. Last renewal search index '+w+'. Total for this departure '+row[5]+'.')
 set('trials',table(['Trial','Left','Right','Gain','Result','Low','High'],c.map(([l,r,z,L='',U=''],j)=>[j,l,r,D.pattern[(offset+j)%D.pattern.length],z<0?(z===-1?'Overflow':'Mismatch'):'Phase '+z,L,U])))
 $('trials').scrollTop=0
}
for(let id of ['steps','track'])pos(id,v=>{put('scan',Math.round(v*383));live()})
on('scan',live);click('heavy',()=>{put('scan',work.indexOf(Math.max(...work)));live()});click('last',()=>{put('scan',383);live()});live()
opts('group',S.spread.map((a,i)=>[i,abc(a[1])]));opts('act',range(8).map(i=>[1<<i,1<<i]))
function choose(x){
 put('group',tag[x]);opts('grade',S.spread[tag[x]].slice(1).map(i=>[i,i]));put('grade',x);panel()
}
function panel(){
 let x=n('grade'),a=n('act'),y=turn(a,x),z=S.spread[tag[x]].slice(1),hidden=z.filter(i=>H.hidden[i])
 set('tagStats',metrics([['Label',abc(x)],['Hidden in group',hidden.length+' / 15'],['Hit',hit(a,x)],['Next grade',y],['Next label',abc(y)]]))
 set('jump',abc(x)===abc(y)?'The actor misses. Grade and label stay fixed.':'The actor hits. The difference '+a+' is charged, so the label must change from '+abc(x)+' to '+abc(y)+'.')
 set('classlist',table(['Mask','Hidden','After '+a,'Label'],z.map(i=>['<button data-pick="'+i+'">'+i+'</button>',H.hidden[i]?'yes':'no',turn(a,i),abc(turn(a,i))]),z.indexOf(x)))
 for(let b of $('classlist').querySelectorAll('button'))b.onclick=()=>choose(+b.dataset.pick)
 set('responses',table(['Actor','Next','Label','Change'],range(8).map(i=>[1<<i,turn(1<<i,x),abc(turn(1<<i,x)),hit(1<<i,x)]),Math.log2(a)))
}
on('group',()=>choose(S.spread[n('group')][1]));on('grade act',panel);click('follow',()=>choose(turn(n('act'),n('grade'))));choose(96)
const hidden=Object.keys(H.hidden).map(Number);
for(let id of ['ha','hb'])opts(id,hidden.map(x=>[x,x+' · '+abc(x)]))
function compare(){
 let a=n('ha'),b=n('hb'),d=a^b
 set('pt',metrics([['Otherness',d],['Charge',H.charge[d]],['Pairs of 10,000',H.mult[d]],['Same label',tag[a]===tag[b]?'Yes':'No']]))
 set('compare',!d?'Identical masks. This is the true case.':(H.charge[d]?'One such unfiltered pair already requires 173 copies.':'This difference alone passes with no copies.')+(tag[a]!==tag[b]?' The nine-label test rejects it before measurement.':' The label test passes it to the receiver.'))
}
function pair(cost){put('ha',96);put('hb',hidden.find(x=>cost?hit(96,x):x!==96&&tag[x]===tag[96]));compare()}
click('unsafe',()=>pair(true));click('safe',()=>pair(false));on('ha hb',compare);pair(true)
const gcd=(a,b)=>b?gcd(b,a%b):a
function price(){
 let i=n('copies'),t=BigInt(i),A=132731n*1764252009n+t*11296321n*210015n,B=(t+1n)*210015n*1764252009n,G=gcd(A,B),ok=100n*A<=B
 let {x,y,s}=axes([0,75,150,225,300],[0,.25,.5,.75,1]),f=j=>(132731/210015+j*11296321/1764252009)/(1+j)
 set('copiesN',i);set('prices',svg(s+line(x(0),y(.01),x(300),y(.01),rust)+path(range(301).map(j=>[x(j),y(f(j))]))+dot(x(i),y(f(i)),rust,5)+lab('Extra copies · integer settings')))
 set('test','<b>'+A/G+' / '+B/G+'</b><div class="'+(ok?'good':'bad')+'">'+(ok?'Passes':'Fails')+' the 1% cap at '+dec(f(i)*100)+'%.</div>Each extra matched preparation reduces the excess over perfect calibration. The residual denominator is the number of copies plus one. This plot holds the miss probability at zero.')
}
on('copies',price);for(let [id,k]of [['pass',173],['fail',172]])click(id,()=>{put('copies',k);price()})
pos('prices',v=>{put('copies',Math.round(v*300));price()});price()
const ratio=(x,y)=>Number((BigInt(x)<<55n)/BigInt(y))/2**55
function laws(worst=false){
 let r=E[v('law')],m=r.length-1;$('round').max=m;let j=n('round'),[N,p,s]=r[j],values=s.map(x=>ratio(x,N)),mins=r.map(([t,_,z])=>Math.min(...z.map(x=>ratio(x,t))))
 let k=values.indexOf(Math.min(...values));if(worst===true)put('mask',k+1)
 let i=n('mask')-1,{x,y,s:bg}=axes(range(m+1),[-.5,-.25,0,.1])
 set('roundN',j);set('dm',i+1)
 set('curve',svg(bg+'<g stroke-dasharray="5 3">'+line(x(0),y(1/15),x(m),y(1/15),rust)+'</g>'+mins.map((z,h)=>dot(x(h),y(z),h===j?rust:blue,h===j?5:3)).join('')+lab('Round')))
 let a=axes([1,64,128,192,255],[-1,-.5,0,.5,1])
 set('values',svg(a.s+values.map((z,h)=>dot(a.x(h+1),a.y(z),teal,2)).join('')+dot(a.x(i+1),a.y(values[i]),rust,5)+lab('Difference mask')))
 set('detail','Minimum '+dec(mins[j])+' at mask '+(k+1)+'. Selected contrast '+dec(values[i])+'. Active grades '+p.filter(i=>i!=='0').length+' / 120.')
 set('ratio',s[i]+' / '+N);set('counts',table(['Mask','Count'],p.map((x,i)=>[E.M[i],x])))
}
on('law round mask',laws);pos('curve',i=>{put('round',Math.round(i*+$('round').max));laws(true)});pos('values',i=>{put('mask',1+Math.round(254*i));laws()});click('worst',()=>laws(true));laws(true)
const csv=source['../marked/packet.csv'][1].trim().split(/\r?\n/).map(s=>s.split(',')),entropy=x=>x===1?0:-sum([(1+x)/2,(1-x)/2].map(z=>z*Math.log2(z)))
function cone(){
 let i=n('name'),r=csv.slice(1).filter(a=>+a[0]===i),m=rat(E.means[i]),z=n('r2')/1000
 set('ni',i);set('fibre',metrics([['Rows',r.length],['Count units',sum(r.map(x=>+x[2]))],['Sign mean',m],['Fibre variance',1-m*m],['Conditional bits',entropy(Math.abs(m))]]))
 set('rows',table(csv[0],r))
 let x=i=>137+196*i,y=i=>215-196*i,g=j=>Math.sqrt(32/3*(1-Math.sqrt(1-3*j*j/16)))
 set('plane',svg('<polygon fill="#e6edec" points="137,19 333,19 137,215"/>'+line(x(0),y(0),x(0),y(1))+line(x(0),y(0),x(1),y(0))+line(x(0),y(0),x(1),y(1),steel)+path(range(401).map(j=>j/400).filter(j=>g(j)<=1).map(j=>[x(j),y(g(j))]),'#955c0c')+[0,.5,1].map(j=>text(x(j),236,j)+text(125,y(j)+4,j,'end')).join('')+text(75,116,'Radius')+lab('Absolute bias')+dot(x(0),y(Math.SQRT1_2),blue,5)+dot(x(6/7),y(Math.sqrt(16/21)),rust,5)+dot(x(Math.abs(m)),y(1),teal,5)))
 let a=axes([0,.25,.5,.75,1],[0,.5,1,1.5,2]),f=v=>entropy(Math.sqrt(v)),sumE=v=>f(v)+f(1-v)
 set('entropy',svg(a.s+[[f,blue],[j=>f(1-j),teal],[sumE,ink]].map(([fn,c])=>path(range(401).map(i=>[a.x(i/400),a.y(fn(i/400))]),c)).join('')+dot(a.x(z),a.y(sumE(z)),rust,5)+lab('Squared radius')))
 set('rr',z);set('ent','Blue spectral '+dec(f(z))+' bits. Teal conditional '+dec(f(1-z))+' bits. Sum '+dec(sumE(z))+' bits. This continuous family is separate from the selected name.')
}
on('name r2',cone);click('flat',()=>{put('name',0);cone()});click('mixed',()=>{put('name',293);cone()});cone()
window.checkData={source,D,H,S,E,tag,hit,turn,csv,work};
set('files',table(['Source file','SHA-256'],Object.entries(source).map(([k,[sha,s]])=>['<a download="'+k.split('/').at(-1)+'" href="'+URL.createObjectURL(new Blob([s]))+'">'+k+'</a>','<code>'+sha+'</code>'])))
