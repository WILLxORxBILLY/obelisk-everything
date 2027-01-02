"use strict";
const $=id=>document.getElementById(id), v=id=>$(id).value, n=id=>+v(id), set=(id,s)=>$(id).innerHTML=s, put=(id,s)=>$(id).value=s;
const on=(ids,f)=>ids.split(' ').forEach(id=>$(id).oninput=f), click=(id,f)=>$(id).onclick=f, range=m=>Array.from({length:m},(_,i)=>i), sum=a=>a.reduce((x,y)=>x+y,0), eq=(x,y)=>String(x)===String(y),rat=q=>String(q).split('/').map(Number).reduce((a,b)=>a/b), fmt=x=>x.toLocaleString('en-US'), pm=x=>x>=0?'+'+x:'−'+(-x),sign=i=>i%2?-1:1;
const opt=(k,s)=>'<option value="'+k+'">'+s+'</option>', opts=(id,entries)=>set(id,entries.map(x=>opt(...x)).join('')), metrics=a=>a.map(([s,t])=>'<div>'+s+'<b>'+t+'</b></div>').join(''),table=(head,a,hot=-1)=>'<table><thead><tr>'+head.map(x=>'<th>'+x+'</th>').join('')+'</tr></thead><tbody>'+a.map((r,i)=>'<tr class="'+(i==hot?'sel':'')+'">'+r.map(c=>'<td>'+c+'</td>').join('')+'</tr>').join('')+'</tbody></table>';
const names={live:"Execution",pool:"Source",monitor:"Five turns",census:"Progress",stock:"Stationary cut",cost:"Memory",phase:"Phase loss",cone:"December 21",data:"Evidence"};
set('tabs',Object.keys(names).map(k=>'<button data-tab="'+k+'">'+names[k]+'</button>').join(''));
function tab(k,scroll=true){for(let b of $('tabs').children){let t=b.dataset.tab;b.setAttribute('aria-current',String(k===t));$(t).hidden=k!==t}if(scroll)$('tabs').scrollIntoView()}
for(let b of $('tabs').children)b.onclick=()=>tab(b.dataset.tab);tab("live",false);
const steel='#48616a',teal='#007368',rust='#ae4026',blue='#345eac',ink='#142e41',grey='#d3dde2';
const svg=(s,w=480,h=264)=>'<svg viewBox="0 0 '+w+' '+h+'" xmlns="http://www.w3.org/2000/svg">'+s+'</svg>',line=(x,y,X,Y,c=ink,l=1)=>'<line x1="'+x+'" y1="'+y+'" x2="'+X+'" y2="'+Y+'" stroke="'+c+'" stroke-width="'+l+'"/>',dot=(x,y,c=teal,r=4)=>'<circle cx="'+x+'" cy="'+y+'" fill="'+c+'" r="'+r+'"/>',text=(x,y,s,a='middle')=>'<text x="'+x+'" y="'+y+'" text-anchor="'+a+'">'+s+'</text>',path=(points,c=teal,l=2)=>'<polyline fill="none" stroke="'+c+'" stroke-width="'+l+'" points="'+points.join(' ')+'"/>';
function axes(xs,ys,w=480,y0=22,y1=207){
 const x=i=>55+(w-80)*(i-xs[0])/(xs.at(-1)-xs[0]),y=j=>y1-(y1-y0)*(j-ys[0])/(ys.at(-1)-ys[0]);
 return {x,y,s:ys.map(j=>line(55,y(j),w-25,y(j),j===0?steel:grey)+text(45,y(j)+5,j,'end')).join('')+xs.map(i=>text(x(i),y1+21,i)).join('')};
}
const get=k=>JSON.parse(source[k+'.json'][1]),W=get('wires'),S=get('schedule'),M=get('monitor'),R=get('return'),P=get('phase'),F=get('family'),E=get('../present50/filter'),lab=s=>text(240,255,s),dec=x=>'≈ '+x.toFixed(5);
const sel=(id,k)=>opts(id,range(k).map(i=>[i,i])),pretty=z=>JSON.stringify(z,null,2),rows=o=>table(['Quantity','Exact'],Object.entries(o)),rect=(x,y,w,h,c)=>'<rect x="'+x+'" y="'+y+'" width="'+w+'" height="'+h+'" fill="'+c+'"/>';
const X=[0,12,24],U=[3,15,27],tag=i=>X.includes(i)?'X':U.includes(i)?'U':'',val=i=>W.gates[i].value
let trace=[]
function sim(){
 let has=g=>trace.includes(g),a=X.filter(has).length,b=U.filter(has).length,bal=(a-b+6)%6,grade=M.states[bal].grade,trap=a===3&&!b
 let live=trace.filter(g=>!trace.some(i=>W.gates[i].deps.includes(g))),ready=W.gates.filter(g=>!has(g.id)&&g.deps.every(has)&&!live.some(i=>val(i)===g.value)).map(g=>g.id)
 let veto=g=>!trap&&bal===2&&X.includes(g)
 set('board',W.gates.map(({id:i,code})=>{
  let cls=has(i)?'done':!ready.includes(i)?'':veto(i)?'danger':'ok'
  return '<button data-g="'+i+'" class="'+cls+'" title="'+code+'" '+(!ready.includes(i)||veto(i)&&$('guard').checked?'disabled':'')+'>'+i+' '+tag(i)+'</button>'
 }).join(''))
 for(let e of $('board').children)e.onclick=()=>{trace.push(+e.dataset.g);sim()}
 set('liveScore',metrics([['Hits',trace.length+' / 36'],['Committed X, U',a+', '+b],['Residue mod 6',bal],['Grade',grade]]))
 set('decision','<div class="'+(trap?'bad':'good')+'">'+(trap?(ready.length?'Trapped. No completion remains.':'Deadlocked before completion.'):trace.length===36?'Complete. The monitor has returned.':bal===2?'One more X before the first U would block completion.':'A completion is still possible.')+'</div>')
 set('trace','Path · '+(trace.join(' → ')||'empty'));set('held','Live gate IDs · '+(live.join(', ')||'none'))
 set('log',table(['Gate','Role','Ordered inputs','Consumed gate IDs','Squared radius'],trace.map(i=>{let g=W.gates[i];return[i,tag(i),g.args.join(', '),g.deps.join(', ')||'none',g.r2]})))
}
for(let [key,path0]of [['zero',[]],['risk',[12,24]],['stuck',S.stuck_order],['finish',S.safe_order]])click(key,()=>{trace=path0.slice();$('guard').checked=key!=='stuck';sim()})
click('undo',()=>{trace.pop();sim()});on('guard',()=>{if($('guard').checked&&X.every(g=>trace.includes(g))&&!U.some(g=>trace.includes(g)))trace=[];sim()});sim()
sel('wire',64);sel('gate',36)
function pool(){
 let row=W.rows[n('wire')],g=W.gates[n('gate')],z='',map=range(36)
 W.pairs.forEach(([a,b],j)=>{
  if(row.bits[j]){map[a]=b;map[b]=a}
  for(let [k,i] of [a,b].entries()){
   let y=39+54*j+22*k,Y=39+54*j+22*(k^row.bits[j])
   z+=text(136,y+5,i+' · '+W.gates[i].args.join(' '),'end')+line(152,y,322,Y,k?blue:teal,2)+dot(152,y,k?blue:teal)+dot(322,Y,k?blue:teal)+text(337,Y+5,'to '+row.parents[j][k],'start')
  }
 })
 set('lines',svg(z,480,360))
 set('why','<div class="good">Exchanged pairs · '+sum(row.bits)+' of 6<br>All numerical inputs preserved</div>')
 $('details').textContent=pretty({...g,actualInputs:g.args.map(i=>map[i]??i),consumer:W.gates.find(r=>r.deps.includes(map[g.id]))?.id??'stock'})
}
click('swap',()=>{put('wire',63-n('wire'));pool()});on('wire gate',pool);pool()
set('shape',table(['Direction shape','Leaf choices','Orders','Peak live range','Stuck prefixes at 2 slots'],F.rows.map(t=>{let p=t.orders.map(x=>x[0]);return[t.word,t.scripts.length,p.length,Math.min(...p)+' – '+Math.max(...p),t.stuck2.length]})))
sel('res',6)
function spin(){
 let k=n('turnstep'),i=n('res'),d=v('direction'),m=M.states[i],w=M.word.slice(),x=m[d];if(d==='inverse')w.reverse()
 let g=range(8).map(j=>text(99+44*j,19,'p'+j)).join('')
 for(let j of range(6)){
  g+=text(63,51+j*34,x[j],'end')
  for(let u of range(8))g+=rect(82+44*u,32+j*34,34,25,x[j]>>u&1?j===k?rust:teal:'#e0ebed')
 }
 set('turncount',k);set('bits',svg(g,480,244))
 set('turns',table(['Step','Actor','Grade','Result'],x.map((z,j)=>[j,j?'p'+w[j-1]:'—',z,j?x[j-1]===z?'silent':'hit':'start']),k)+'<p>Start veto · '+m.test+' &nbsp; Final residue · '+M.states.find(y=>y.grade===x[5]).m+'</p>')
}
on('turnstep res direction',spin);spin()
function census(){
 let i=n('depth'),r=S.by_completed[i],a=axes([0,6,12,18,24,30,36],[0,50000,100000,150000])
 set('k',i);set('cuts',svg(a.s+S.by_completed.map((r,j)=>line(a.x(j),a.y(0),a.x(j),a.y(r.cuts),i===j?rust:teal,8)).join('')+dot(a.x(i),a.y(r.cuts),rust)+lab('Completed hits')))
 set('level',rows(r))
}
set('bill',metrics([['Reachable cuts',fmt(S.cuts)],['Doomed',fmt(S.cuts-S.viable)],['Deadlocks',S.deadlocks],['Entry steps',fmt(S.trap_entries)]]));on('depth',census);census()
function stock(){
 let i=n('cut'),r=R.walks[i],p=r.receipt,a=axes(range(8),[0,.125,.5,.75,1])
 set('ct',i);set('radii',svg(a.s+line(a.x(0),a.y(.125),a.x(7),a.y(.125),rust)+[...R.walks.map(t=>rat(t.h)),1].map((h,j)=>[0,1].map(k=>{
 let y=a.y(2**((h-3)/2-k));return (j===i?dot(a.x(j),y,ink,8)+dot(a.x(j),y,'white',6):'')+dot(a.x(j),y,k?blue:teal)
 }).join('')).join('')+lab('Renewal cut')))
 set('walk',rows({'High exponent':r.h,'Next high':r.next,'Box':p.cert[0][0],'Method':p.mode,'Low leaves':r.m,'Attempts':fmt(p.calls),'Hits':fmt(p.writes),'High radius':dec(2**((rat(r.h)-3)/2))}))
 $('rec').textContent=pretty({Q:R.Q,...p})
}
set('fixed',table(['Signed triple','Gate IDs'],Object.entries(F.classes)));on('cut',stock);stock()
function cost(){
 let b=R.bills.find(t=>t.walks===n('nw')),t=n('n'),p=R.packing[t-1],i=Math.min(t,9),a=axes([0,3,6,9],[0,2,4,6,8,9])
 set('gen',t);set('mb',metrics([['Optional sites',fmt(b.sites)],['Full history · bits',fmt(b.historyBits)],['Flag states',fmt(b.mod)],['Flag · bits',b.flagBits]]))
 const z=x=>2*(7**x-1)/1e7
 set('gap',svg(a.s+line(a.x(0),a.y(6),a.x(9),a.y(6),rust,2)+range(10).map(j=>dot(a.x(j),a.y(z(j)),j===i?rust:teal,j===i?6:4)).join('')+lab('Generations · gap in log base √2')))
 set('gapnote','At '+i+' the separation is '+z(i).toFixed(7)+' log units. The usable width is 6. The comparison ends at 9, when both paths cannot fit.')
 a=axes([0,5,10,15,20,22],[0,15,30,45])
 set('prior',svg(a.s+R.packing.map(r=>dot(a.x(r.t),a.y(r.bits),r.t===t?rust:teal)).join('')+lab('Generations · lower bound in bits')))
 set('prnote','At '+t+' generations, '+fmt(p.count)+' distinct startup offsets map to the stationary packet in this family. Retain at least '+p.bits+' bits for those past decisions.')
}
on('nw n',cost);cost()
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
opts('mod',P.stats.original.map(r=>[r.q,r.q]));put('mod',2)
function phase(){
 let s=v('target'),q=n('mod'),B=P.stats[s],r=B.find(t=>t.q===q)
 if($('rem').children.length!==q)sel('rem',q)
 let j=n('rem'),z=csv.slice(1).filter(row=>+row[0]===286&&+row[5]%q===j),a=axes(range(10),[0,.25,.5,.75,1])
 set('defect',metrics([['Active loss',r.loss],['Counted U',r.U],['Counted r²',r.r2],['Crossing',r.loss==='0'?'Yes':'No']]))
 set('loss',svg(a.s+B.map((row,i)=>dot(a.x(i),a.y(rat(row.loss)),row===r?rust:teal,row===r?7:4)).join('')+lab('Log₂ classes · bits')))
 let y=sum(z.map(t=>+t[s==='original'?3:6]));if(y!==r.z[j])throw Error('phase')
 set('signed','Charge '+pm(y)+' over '+z.length+' words')
 set('lineset',table(['Phase','Raw rank','Original','Slides'],z.map(t=>[t[5],t[1],t[3],t[6]])))
}
on('target mod rem',phase);phase();$('orders').textContent=P.orders.map((o,i)=>(i?'B':'A')+' · '+o.join(' ')).join('\n')
window.checkData={source,W,S,R,P,M,csv,put,phase,sim,pool,stock,spin}
set('files',table(['Source file','SHA-256'],Object.entries(source).map(([k,[sha,s]])=>['<a download="'+k.split('/').at(-1)+'" href="'+URL.createObjectURL(new Blob([s]))+'">'+k+'</a>','<code>'+sha+'</code>'])))
