"use strict";
const $=id=>document.getElementById(id), v=id=>$(id).value, n=id=>+v(id), set=(id,s)=>$(id).innerHTML=s, put=(id,s)=>$(id).value=s;
const on=(ids,f)=>ids.split(' ').forEach(id=>$(id).oninput=f), click=(id,f)=>$(id).onclick=f, range=m=>Array.from({length:m},(_,i)=>i), sum=a=>a.reduce((x,y)=>x+y,0), eq=(x,y)=>String(x)===String(y),rat=q=>String(q).split('/').map(Number).reduce((a,b)=>a/b), fmt=x=>x.toLocaleString('en-US'), pm=x=>x>=0?'+'+x:'−'+(-x),sign=i=>i%2?-1:1;
const opt=(k,s)=>'<option value="'+k+'">'+s+'</option>', opts=(id,entries)=>set(id,entries.map(x=>opt(...x)).join('')), metrics=a=>a.map(([s,t])=>'<div>'+s+'<b>'+t+'</b></div>').join(''),table=(head,a,hot=-1)=>'<table><thead><tr>'+head.map(x=>'<th>'+x+'</th>').join('')+'</tr></thead><tbody>'+a.map((r,i)=>'<tr class="'+(i==hot?'sel':'')+'">'+r.map(c=>'<td>'+c+'</td>').join('')+'</tr>').join('')+'</tbody></table>';
const names={orbit:'Signed paths',detector:'Receiver',phase:'Products',noise:'Gain errors',height:'Rounds',lens:'Compass',data:'Plates & source'};
set('tabs',Object.keys(names).map(k=>'<button data-tab="'+k+'">'+names[k]+'</button>').join(''));
function tab(k,scroll=true){for(let b of $('tabs').children){let t=b.dataset.tab;b.setAttribute('aria-current',String(k===t));$(t).hidden=k!==t}if(scroll)$('tabs').scrollIntoView()}
for(let b of $('tabs').children)b.onclick=()=>tab(b.dataset.tab);tab('orbit',false);
const steel='#48616a',teal='#007368',rust='#ae4026',blue='#345eac',ink='#142e41',grey='#d3dde2';
const svg=(s,w=480,h=264)=>'<svg viewBox="0 0 '+w+' '+h+'" xmlns="http://www.w3.org/2000/svg">'+s+'</svg>',line=(x,y,X,Y,c=ink,l=1)=>'<line x1="'+x+'" y1="'+y+'" x2="'+X+'" y2="'+Y+'" stroke="'+c+'" stroke-width="'+l+'"/>',dot=(x,y,c=teal,r=4)=>'<circle cx="'+x+'" cy="'+y+'" fill="'+c+'" r="'+r+'"/>',text=(x,y,s,a='middle')=>'<text x="'+x+'" y="'+y+'" text-anchor="'+a+'">'+s+'</text>',path=(points,c=teal,l=2)=>'<polyline fill="none" stroke="'+c+'" stroke-width="'+l+'" points="'+points.join(' ')+'"/>';
function axes(xs,ys,w=480,y0=22,y1=207){
 const x=i=>55+(w-80)*(i-xs[0])/(xs.at(-1)-xs[0]),y=j=>y1-(y1-y0)*(j-ys[0])/(ys.at(-1)-ys[0]);
 return {x,y,s:ys.map(j=>line(55,y(j),w-25,y(j),j===0?steel:grey)+text(45,y(j)+5,j,'end')).join('')+xs.map(i=>text(x(i),y1+21,i)).join('')};
}
const pos=(id,f)=>click(id,e=>{const r=$(id).querySelector('svg').getBoundingClientRect(),w=$(id).querySelector('svg').viewBox.baseVal.width;f(Math.max(0,Math.min(1,((e.clientX-r.left)*w/r.width-55)/(w-80))))});
const get=k=>JSON.parse(source[k+'.json'][1]),D=get('panel'),H=get('bridge'),C=get('compass'),S=get('stock');
const par=x=>[...x.toString(2)].filter(a=>a==='1').length%2;
const hit=(x,y)=>sum(D.J.map((a,i)=>(x>>i&1)*par(a&y)))%2;
const list=(k)=>[D.pure,D.short,D.succ][k],label=s=>text(240,256,s),dec=v=>'≈ '+v.toFixed(6),num=(x,y='1')=>Number((BigInt(x)<<55n)/BigInt(y))/2**55,frac=s=>num(...String(s).split('/')),sq=u=>{let [x,y,z]=u.map(frac);return ((x-y)**2+(x-z)**2+(y-z)**2)/2},radius=([x,y])=>Math.sqrt(num(BigInt(x)+BigInt(y),1n<<385n));
let ticks=[0,64,128,192,255],tw=[0,30,60,90,120],unit=[0,.25,.5,.75,1];
function panel(){
 let k=n('schedule'),d=n('d'),a=list(k),L=a.length,j=d-1,score=D.scores[k],q=+D.M.includes(d),z=axes(ticks,[-.06,-.03,0,.03,.06,.09,.12,.15]);
 set('inspect','Inspect repaired mask '+([1,3,255].includes(d)?d:255));$('at').max=L-1;let i=n('at');
 let counts=[0];for(let x of a)counts.push(counts.at(-1)+sign(hit(x,d)))
 let t=counts.at(-1);set('num',d);set('totals',metrics([['Charge',q],['Raw mean',t+' / '+L],['Worst score',Math.min(...score)+' / '+L],['F09 pooled defect',dec(1-(t/L)**2)]]))
 set('curve',svg(z.s+line(z.x(0),z.y(1/15),z.x(255),z.y(1/15),steel)+score.map((u,i)=>dot(z.x(i+1),z.y(u/L),teal,2.1)).join('')+dot(z.x(d),z.y(score[j]/L),rust,5)+label('Difference mask   /   signed score')))
 let m=Math.max(1,...counts.map(Math.abs)),p0=32*Math.floor(i/32),p1=Math.min(p0+32,L),w=axes(range(5).map(k=>p0+k*(p1-p0)/4),[-m,0,m])
 set('sequence',svg(w.s+path(counts.slice(p0,p1+1).map((y,k)=>[w.x(p0+k),w.y(y)]))+dot(w.x(i+1),w.y(counts[i+1]),rust,5)+label('Read count   /   signed sum')))
 let x=a[i],y=a[(i+1)%L];set('read','Step '+i+' · grade '+x+' meets actor '+(x^y)+' → '+y+'. The comparison with mask '+d+' is '+hit(x,d)+'. Sign '+pm(sign(hit(x,d)))+' gives cumulative sum '+counts[i+1]+'.')
 set('raw',table(['Step','Reader','Actor','Next','Bit','Sum'],a.map((x,j)=>[j,x,x^a[(j+1)%L],a[(j+1)%L],hit(x,d),counts[j+1]]),i))
}
on('at schedule d',panel);pos('curve',a=>{put('d',Math.max(1,Math.round(255*a)));panel()});pos('sequence',a=>{let b=32*Math.floor(n('at')/32);put('at',b+Math.max(0,Math.round(Math.min(32,list(n('schedule')).length-b)*a)-1));panel()})
click('repair',()=>{put('schedule',1);panel()});click('blind',()=>{put('d',255);panel()});
function sensor(){
 let mask=n('mask'),i=n('turn'),a=H.examples[mask],x=D.short[i],u=D.actors[i], [ph,b,h,t,r]=a[i],z=axes(tw,unit);
 set('idx',i);set('sensor',metrics([['Reader → next',x+' → '+(x^u)],['Phase · sign',ph+' · '+(ph?'−1':'+1')],['X · actor '+u,3*b],['Receiver radius',dec(radius(r))]]));
 let f=y=>line(z.x(0),z.y(y),z.x(120),z.y(y),rust)
 set('values',svg(z.s+f(.125)+a.map(([p,,,,v],j)=>dot(z.x(j),z.y(radius(v)),p?blue:teal,3)).join('')+dot(z.x(i),z.y(radius(r)),rust,6)+label('Departure   /   radius')))
 let p=ph;
 set('attempt',table(['Call','Target','Right','Offset','After'],[...h].map((s,j)=>{let q=p;p=(p+6-(s!=='.'))%6;return [j+1,q,H.word[j]==='X'?3*b:H.word[j],s==='.'?'Miss':s,p]})))
 set('interval','Right phase '+(ph?1:4)+' succeeds. '+(ph?'Blue':'Teal')+' marks this sign. Squared probe radius lies between these integers divided by 2³⁸⁴.<br><code>'+r.join('<br>')+'</code><br>Initial payload top squared bounds, same divisor.<br><code>'+t.join('<br>')+'</code>')
}
on('mask turn',sensor);pos('values',a=>{put('turn',Math.min(119,Math.round(120*a)));sensor()})
click('inspect',()=>{let d=n('d');put('mask',[1,3,255].includes(d)?d:255);put('turn',n('at')%120);sensor();tab('detector')})
for(let id of ['layer','left','right'])opts(id,range(6).map(i=>[i,i]));put('right',4)
function product(){
 let f=S.stages[n('layer')],i=n('left'),j=n('right'),a=f.packets[i],b=f.packets[j],[,,p,k,r]=f.trials[i*6+j],z=axes([0,1,2,3,4,5,6,7,8],unit)
 let outs=r.filter(t=>t[5]).sort((a,b)=>a[0]+a[1]-b[0]-b[1]).map(t=>t[2])
 let bars=[...a,...b,...outs].map((v,i)=>line(z.x(i),z.y(0),z.x(i),z.y(Math.sqrt(sq(v))),[ink,teal,'#74adb0'][i%3],22)).join('')
 set('radii',svg(z.s+bars+line(z.x(0),z.y(.125),z.x(8),z.y(.125),rust,2)+label('0–2 left    /    3–5 right    /    6–8 output')))
 set('gatebox',table(['Left','Right','Sum','Status'],r.map(([x,y,,,,h])=>[x,y,x+y,h?'Hit':'Miss'])))
 set('reason',p<0?'Phase mismatch · first trial refused.':'Phase '+p+' · retained sums '+[k,k+1,k+2].join(', '))
 set('triples','<code>Left<br>'+a.join('<br>')+'<br>Right<br>'+b.join('<br>')+'<br>'+r.map(([x,y,w,d,t,h])=>'K('+x+','+y+') · depth '+d+' · r² '+t+' · result '+w).join('<br>')+'</code>')
}
set('startup',table(['Result','Left','Right','Squared radius'],S.start.map(([x,y,z,,t])=>[x,y,z,t])))
on('layer left right',product);click('bad',()=>{let x=n('left');put('left',n('right'));put('right',x);product()});click('allowed',()=>{put('right',(n('left')+4)%6);product()})
opts('member',D.M.map((x,i)=>[i,x]))
function heights(){
 let j=n('member'),i=n('round'),[h,v,a]=D.rounds[i],z=axes(ticks,[0,.05,.1,.15]),l=axes([0,3,6,9],[-1,-.5,0,.5,1])
 let worst=D.rounds.map(([w,,s])=>Math.min(...s.map(t=>num(t,w))))
 set('hn',i);set('counts',metrics([['Present',v.filter(s=>s!=='0').length+' / 120'],['Population bits',BigInt(h).toString(2).length],['Selected share',dec(num(v[j],h))],['Worst score',dec(worst[i])]]))
 set('shares',svg(z.s+line(z.x(0),z.y(1/120),z.x(255),z.y(1/120),steel)+v.map((a,k)=>dot(z.x(D.M[k]),z.y(num(a,h)),teal,2.5)).join('')+dot(z.x(D.M[j]),z.y(num(v[j],h)),rust,5)+label('Reader mask   /   share')))
 set('rounds',svg(l.s+line(l.x(0),l.y(1/15),l.x(9),l.y(1/15),steel)+worst.map((v,k)=>dot(l.x(k),l.y(v),i===k?rust:teal,4)).join('')+label('Completed height   /   minimum score')))
 set('exact','<code>'+v[j]+'<br>out of<br>'+h+'</code>')
}
on('member round',heights);
function lens(){
 let k=n('gain'),i=n('component')-1,z=axes([0,5,10,15,20],[0,75,150,225,300])
 set('no',i+1);set('sensitivity',metrics([['Rank',k?20:0],['Component gain',k?dec(k*rat(C.norm[i])):'Unbounded'],['Global gain',k===1?'164 / 9':k?'820 / 3':'Unbounded']]))
 set('bars',k?svg(z.s+C.norm.map((w,j)=>line(z.x(j+1),z.y(0),z.x(j+1),z.y(k*rat(w)),j===i?rust:teal,13)).join('')+label('Component   /   absolute error per unit noise')):'<div class="bad">The pooled measurement is zero for every tensor. There is no inverse.</div>')
 set('weights',table(['Read','Coefficient'],C.inv[i].map((x,j)=>[C.labels[j],x])))
}
on('component gain',lens);panel();sensor();product();heights();lens();
set('files',table(['Source file','SHA-256'],Object.entries(source).map(([k,[sha,s]])=>['<a download="'+k.split('/').at(-1)+'" href="'+URL.createObjectURL(new Blob([s]))+'">'+k+'</a>','<code>'+sha+'</code>'])))
window.checkData={D,H,S,C,source,hit,panels:panel};

const F=get('faults'),width=i=>frac(F.grid[0])*frac(F.grid[1])**i;
function noise(){
 let n0=n('epoch'),W=width(n0),z=axes([0,1700,3400,5100,6807],[0,.5,1,1.5,2,2.5]),k=axes([-2,-1,0,1,2],[0,1]);
 set('nt',n0);set('spread',svg(z.s+line(z.x(0),z.y(2),z.x(6807),z.y(2),steel)+path(range(6808).map(j=>[z.x(j),z.y(width(j)/3)]))+dot(z.x(n0),z.y(W/3),rust,5)+label('Retirement epoch   /   W divided by 3')))
 let rows='',count=0
 for(let j=-258;j<=258;j++){let u=(j+1/3)*W;if(Math.abs(u)>2)continue;count++;rows+=dot(k.x(u),k.y(0),teal,Math.min(4,W*45))+dot(k.x(-u),k.y(1),blue,Math.min(4,W*45))}
 set('lattice',svg(k.s+rows+label('log(r / R)   /   rows 0 even, 1 odd')))
 set('gridm',metrics([['Grid width',dec(W)],['Min |log ratio|',dec(W/3)],['Sites per row',count]]))
 set('decision',count?'The broad interval still contains candidates. Other tests may already have failed.':'No match can yield a usable product. Both shifted grids miss the complete interval.')
}
on('epoch',noise);click('evict',()=>{put('epoch',6807);noise()});click('back',()=>{put('epoch',6806);noise()});noise()
set('refs',table(['Right phase','High min²','High max²','Low min²','Low max²'],F.held.map(r=>[r[0],...r.slice(-4).map(x=>dec(frac(x)))])))
