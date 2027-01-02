"use strict";
const $=id=>document.getElementById(id), v=id=>$(id).value, n=id=>+v(id), set=(id,s)=>$(id).innerHTML=s, put=(id,s)=>$(id).value=s;
const on=(ids,f)=>ids.split(' ').forEach(id=>$(id).oninput=f), click=(id,f)=>$(id).onclick=f, range=m=>Array.from({length:m},(_,i)=>i), sum=a=>a.reduce((x,y)=>x+y,0), eq=(x,y)=>String(x)===String(y),rat=q=>String(q).split('/').map(Number).reduce((a,b)=>a/b), fmt=x=>x.toLocaleString('en-US'), pm=x=>x>=0?'+'+x:'−'+(-x),sign=i=>i%2?-1:1;
const opt=(k,s)=>'<option value="'+k+'">'+s+'</option>', opts=(id,entries)=>set(id,entries.map(x=>opt(...x)).join('')), metrics=a=>a.map(([s,t])=>'<div>'+s+'<b>'+t+'</b></div>').join(''),table=(head,a,hot=-1)=>'<table><thead><tr>'+head.map(x=>'<th>'+x+'</th>').join('')+'</tr></thead><tbody>'+a.map((r,i)=>'<tr class="'+(i==hot?'sel':'')+'">'+r.map(c=>'<td>'+c+'</td>').join('')+'</tr>').join('')+'</tbody></table>';
const names={live:"Service",twin:"Binding",stock:"Return",words:"Wiring",lags:"Memory",cone:"December 21",data:"Evidence"};
set('tabs',Object.keys(names).map(k=>'<button data-tab="'+k+'">'+names[k]+'</button>').join(''));
function tab(k,scroll=true){for(let b of $('tabs').children){let t=b.dataset.tab;b.setAttribute('aria-current',String(k===t));$(t).hidden=k!==t}if(scroll)$('tabs').scrollIntoView()}
for(let b of $('tabs').children)b.onclick=()=>tab(b.dataset.tab);tab("live",false);
const steel='#48616a',teal='#007368',rust='#ae4026',blue='#345eac',ink='#142e41',grey='#d3dde2';
const svg=(s,w=480,h=264)=>'<svg viewBox="0 0 '+w+' '+h+'" xmlns="http://www.w3.org/2000/svg">'+s+'</svg>',line=(x,y,X,Y,c=ink,l=1)=>'<line x1="'+x+'" y1="'+y+'" x2="'+X+'" y2="'+Y+'" stroke="'+c+'" stroke-width="'+l+'"/>',dot=(x,y,c=teal,r=4)=>'<circle cx="'+x+'" cy="'+y+'" fill="'+c+'" r="'+r+'"/>',text=(x,y,s,a='middle')=>'<text x="'+x+'" y="'+y+'" text-anchor="'+a+'">'+s+'</text>',path=(points,c=teal,l=2)=>'<polyline fill="none" stroke="'+c+'" stroke-width="'+l+'" points="'+points.join(' ')+'"/>';
function axes(xs,ys,w=480,y0=22,y1=207){
 const x=i=>55+(w-80)*(i-xs[0])/(xs.at(-1)-xs[0]),y=j=>y1-(y1-y0)*(j-ys[0])/(ys.at(-1)-ys[0]);
 return {x,y,s:ys.map(j=>line(55,y(j),w-25,y(j),j===0?steel:grey)+text(45,y(j)+5,j,'end')).join('')+xs.map(i=>text(x(i),y1+21,i)).join('')};
}
const get=k=>JSON.parse(source[k+'.json'][1]), E=get('../present50/filter'),lab=s=>text(240,255,s),dec=x=>'≈ '+x.toFixed(5)
const D=get('build'),P=get('phase'),S=get('stationary'),H=get('../attach52/twins').rows,grades=[46,138,11,140,173,8],jobs=range(36),step=g=>+(g%12===0)-(g%12===3)
const B=(x,y)=>sum(range(8).map(i=>x>>i&1?range(8).filter(j=>(D.B[i]&y)>>j&1).length:0))%2
let offers=[]
function play(plan){
 let regs=plan.map(()=>1),used=new Set(),log=[]
 const ready=g=>!used.has(g)&&D.parents[g].every(x=>used.has(x))
 for(let g of offers){
  let b=plan.findIndex(([t,a])=>a.includes(g)),[t,ids]=plan[b],s=regs[b],T=D.templates[t],m=T.code.find(([m,x])=>x===s)[0],why=used.has(g)?'spent':'await '+D.parents[g].filter(x=>!used.has(x)).join(', '),act='—'
  if(ready(g)){
   let [,,z,a]=T.edges.find(([l,i])=>m===l&&ids[i]===g)
   if(!B(a,s)||(s^a)!==T.code.find(([l])=>l===z)[1])throw Error('bad hit')
   regs[b]^=a;act=a;used.add(g);why='accepted'
  }
  log.push([log.length+1,g,b+1,s,act,regs[b],why])
 }
 let read=g=>{let b=plan.findIndex(([t,a])=>a.includes(g)),[t,ids]=plan[b],p=D.templates[t].dual[ids.indexOf(g)],r=B(p,1)^B(p,regs[b]);if(r!==+used.has(g))throw Error('bad reading');return [p,r]}
 let rows=range(3).map(i=>[i,...read(12*i),...read(12*i+3)])
 let J=sum(rows.map(a=>a[2]-a[4]))
 return {J,regs,ready,used,rows,log}
}
function live(){
 let plan=D.plans[v('plan')],{J,regs,ready,used,rows,log}=play(plan),l=used.size,last=log.at(-1)
 set('summary',metrics([['Completed',l+' / 36'],['Ready',jobs.filter(ready).length],['Balance J',J],['Logical grade',grades[(J+6)%6]],['Cuts of this size',fmt(D.sizes[l])]]))
 set('keys',jobs.map(g=>'<button data-job="'+g+'" class="'+(ready(g)?'ok':used.has(g)?'done':'')+'">'+g+'<small>'+(ready(g)?'ready':used.has(g)?'spent':'wait')+'</small></button>').join(''))
 for(let btn of $('keys').children)btn.onclick=()=>{offers.push(+btn.dataset.job);live()}
 $('again').disabled=$('back').disabled=!log.length
 $('decision').className=last&&last[6]!=='accepted'?'bad':'good'
 set('decision',last?'Job '+last[1]+' · '+last[6]+' · resident '+last[2]+' stays or moves from '+last[3]+' to '+last[5]+(last[4]==='—'?'':' by actor '+last[4]):'Every grade starts at 1. Try job 0 twice.')
 set('regs',table(['Slot','Grade','Assigned jobs'],plan.map(([t,a],i)=>[i+1,regs[i],a.join(' ')]),last?last[2]-1:-1))
 set('spent',table(['Block','Probe x','Spent','Probe u','Spent'],rows))
 set('log',table(['Offer','Job','Slot','Before','Actor','After','Response'],log.reverse()))
 for(let [id,z,max,ys]of [['cuts',D.sizes,300000,[0,100,200,300]],['edges',D.edges,2400000,[0,800,1600,2400]]]){
  let a=axes([0,6,12,18,24,30,36],ys)
  set(id,svg(a.s+z.map((t,i)=>line(a.x(i),a.y(0),a.x(i),a.y(t/1000),i===l?rust:teal,7)).join('')+lab('Completed jobs · vertical counts in thousands'))+'<div>At '+l+' jobs · '+fmt(z[l])+'</div>')
 }
}
click('back',()=>{offers.pop();live()});click('again',()=>{offers.push(offers.at(-1));live()});click('restart',()=>{offers=[];live()});click('preset',()=>{offers=H[0].order.slice(0,12);live()});on('plan',live);live()
for(let key of ['actual','donor'])opts(key,H.map((h,i)=>[i,'Order '+i+' · '+h.order[11]+' then '+h.order[14]]))
put('donor',3)
const triple=q=>q.map(t=>'('+t+')')
function bind(){
 let t=n('cut'),i=n('actual'),j=n('donor'),a=H[i],b=H[j],q=S.samples[1].calls[a.order[t-1]],ok=a.grades[t-1]===b.grades[t-1]
 if(String(q)!==String(S.samples[1].calls[b.order[t-1]]))throw Error('unequal contact')
 set('ct',t)
 $('tmsg').className=ok?'good':'bad'
 set('tmsg',ok?'Current grades agree. '+(i===j?'The two orders coincide.':'The actual orders still differ.'):'Wrong grade · work requires '+a.grades[t-1]+', but the reader reports '+b.grades[t-1]+'.')
 set('common',triple(q).map((v,i)=>'<span>'+['Left','Right','Result'][i]+' '+v+'</span>').join(''))
 set('pairtbl',table(['Role','Order','Job','Step','Fixed residents','Grade'],[i,j].map((k,r)=>[r?'Read':'Work',k,H[k].order[t-1],H[k].steps[t-1],P.paths.fixed[k][t].join(' '),H[k].grades[t-1]])))
 set('paths',table(['Cut',...range(4).map(i=>'Order '+i+' · job / grade')],jobs.map(g=>[g+1,...H.map(h=>h.order[g]+' / '+h.grades[g])]),t-1))
}
for(let k of [12,15,36])click('b'+k,()=>{put('cut',k);bind()});on('actual donor cut',bind);bind()
opts('sample',['λ = 99/100','λ = 1','λ = 101/100','Anisotropic · proportional','Anisotropic · equal lows'].map((v,i)=>[i,v]));put('sample',1)
function stock(){
 let i=n('sample'),a=n('ax'),s=S.samples[i],gs=[a*12+3,((a+1)%3)*12+5],r=s.ratios[a]
 set('snum',metrics([['High radii',s.H.join(' · ')],['Low radii',s.L.join(' · ')],['Left ratio',r[0]],['Right ratio',r[1]],['Result ratio',r[2]]]))
 set('signed',table(['Job','Required','Left','Right','Result'],gs.map(g=>[g,step(g),...triple(s.calls[g])])))
 set('smsg',r.every(t=>t==='1')?'Identical ordered calls require different steps.':'These calls differ numerically. Actual access to them is a separate requirement.')
 for(let [id,e]of [['second',[2,5]],['third',[4,7]]]){
  let f=axes([0,.3,.6,.9,1.2],[0,.25,.5,.75,1])
  set(id,svg(f.s+line(f.x(0),f.y(.125),f.x(1.2),f.y(.125),steel).replace('<line ','<line stroke-dasharray="3 4" ')+e.map((p,m)=>{
   let z=j=>2**(-2/7)+(2**(1/7)-2**(-2/7))*j/300,c=m?rust:blue,t=2*rat(s.H[0]);return path(range(300).map(j=>[f.x(z(j+1)),f.y(z(j+1)**p/2)]),c)+(i<3?dot(f.x(t),f.y(t**p/2),c,5-m*2):'')
  }).join('')+lab('Common scale λ')))
 }
}
on('sample ax',stock);stock()
let cls=t=>!t.bad.length&&!t.wall.length&&!t.mixed.length
function words(){
 let t=S.variants[n('word')],list=v=>v.map(g=>Array.isArray(g)?'('+g.join(', ')+')':g).join(' ')||'none'
 set('stats',metrics([['Pairs in group',$('word').length],['Invalid jobs',t.bad.length],['Wall hits',t.wall.length],['Mixed by values',t.mixed.length],['Mixed by radii',t.rMixed.length]]))
 set('mixedcalls','<p>Invalid jobs · '+list(t.bad)+'<br>Wall hits · '+list(t.wall)+'</p><p>Mixed by values · '+list(t.mixed)+'<br>Mixed by radii · '+list(t.rMixed)+'</p>')
 $('tests').hidden=!cls(t)
}
function filter(){
 let f=$('filter').selectedIndex
 opts('word',S.variants.map((t,i)=>[i,t]).filter(([i,t])=>[cls(t),!t.wall.length&&!t.bad.length,t.wall.length&&!t.bad.length,t.bad.length,true][f]).map(([i,t])=>[i,t.words.join('   /   ')]))
 words()
}
set('menu',table(['High','Low','Boxes','Shape','Wall hits','Mixed by values','By radii'],S.menu.map(t=>[...t.words,t.boxes.join(' '),t.shape?'same':'other',t.wall.length,t.shape?t.signed.length:'—',t.shape?t.rad.length:'—'])))
set('testtbl',table(['Job','Step','Side','Vector','A / B','Tangent','Swap','Null','Final'],S.alt.tests.flatMap((p,g)=>p.map((q,i)=>[g,step(g),i?'R':'L',S.alt.calls[g][i],q.direction.map(z=>z.map(Number).join('')).join(' / '),q.tangent,q.swap,q.second,q.passWall?'accept':'refuse']))))
on('filter',filter);on('word',words);filter()
const which=(i,k)=>3-2*Number(P.selector[i])-Number(P.selector[(i+k)%512])
function loss(){
 let k=n('lag'),v=P.lags[k];set('ln',k)
 set('losses',metrics([['Cut 12 loss','0'],['Cut 15 loss',v.live],['Joint loss',v.loss],['Extra loss',v.extra],['Joint r²',v.r2]]))
 for(let [id,z] of [['liveplot','live'],['bothplot','loss']]){
  let a=axes([0,128,256,384,511],[0,.01,.02,.03,.04])
  set(id,svg(a.s+P.lags.map(t=>dot(a.x(t.k),a.y(rat(t[z])),P.hidden.includes(t.k)?rust:teal,1.8)).join('')+dot(a.x(k),a.y(rat(v[z])),ink,4)+lab('Lag in phases')))
  $(id).onclick=e=>{let r=$(id).querySelector('svg').getBoundingClientRect();put('lag',Math.round(((e.clientX-r.left)*480/r.width-55)/400*511));loss()}
 }
 set('cells',table(['Order','X','Y','Phases','Charge','Mean sign','First job at 12 / 15'],H.map((h,j)=>[j,sign(j>>1^1),sign(j^1),v.n[j],v.z[j],v.n[j]?v.z[j]+'/'+v.n[j]:'empty',h.order[11]+' / '+h.order[14]])))
 set('panel',table(['Phase','X','Y','T','Order','Inspect'],range(512).map(i=>[i,sign(+P.selector[i]),sign(+P.selector[(i+k)%512]),P.sign[i],which(i,k),'<button data-order="'+which(i,k)+'">Open order</button>'])))
 for(let b of $('panel').querySelectorAll('button'))b.onclick=()=>{put('actual',b.dataset.order);put('donor',b.dataset.order);put('cut',12);bind();tab('twin')}
}
on('lag',loss);for(let [id,k]of [['safe',3],['single',4],['joint',26]])click(id,()=>{put('lag',k);loss()});loss()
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
window.checkData={source,csv,D,P,H,play,which,S};
set('files',table(['Source file','SHA-256'],Object.entries(source).map(([k,[sha,s]])=>['<a download="'+k.split('/').at(-1)+'" href="'+URL.createObjectURL(new Blob([s]))+'">'+k+'</a>','<code>'+sha+'</code>'])))
