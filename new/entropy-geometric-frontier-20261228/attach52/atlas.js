"use strict";
const $=id=>document.getElementById(id), v=id=>$(id).value, n=id=>+v(id), set=(id,s)=>$(id).innerHTML=s, put=(id,s)=>$(id).value=s;
const on=(ids,f)=>ids.split(' ').forEach(id=>$(id).oninput=f), click=(id,f)=>$(id).onclick=f, range=m=>Array.from({length:m},(_,i)=>i), sum=a=>a.reduce((x,y)=>x+y,0), eq=(x,y)=>String(x)===String(y),rat=q=>String(q).split('/').map(Number).reduce((a,b)=>a/b), fmt=x=>x.toLocaleString('en-US'), pm=x=>x>=0?'+'+x:'−'+(-x),sign=i=>i%2?-1:1;
const opt=(k,s)=>'<option value="'+k+'">'+s+'</option>', opts=(id,entries)=>set(id,entries.map(x=>opt(...x)).join('')), metrics=a=>a.map(([s,t])=>'<div>'+s+'<b>'+t+'</b></div>').join(''),table=(head,a,hot=-1)=>'<table><thead><tr>'+head.map(x=>'<th>'+x+'</th>').join('')+'</tr></thead><tbody>'+a.map((r,i)=>'<tr class="'+(i==hot?'sel':'')+'">'+r.map(c=>'<td>'+c+'</td>').join('')+'</tr>').join('')+'</tbody></table>';
const names={live:"Four histories",motion:"Correct the monitor",writes:"Partial writes",pool:"Probe a source",lags:"512 phases",cone:"December 21",data:"Evidence"};
set('tabs',Object.keys(names).map(k=>'<button data-tab="'+k+'">'+names[k]+'</button>').join(''));
function tab(k,scroll=true){for(let b of $('tabs').children){let t=b.dataset.tab;b.setAttribute('aria-current',String(k===t));$(t).hidden=k!==t}if(scroll)$('tabs').scrollIntoView()}
for(let b of $('tabs').children)b.onclick=()=>tab(b.dataset.tab);tab("live",false);
const steel='#48616a',teal='#007368',rust='#ae4026',blue='#345eac',ink='#142e41',grey='#d3dde2';
const svg=(s,w=480,h=264)=>'<svg viewBox="0 0 '+w+' '+h+'" xmlns="http://www.w3.org/2000/svg">'+s+'</svg>',line=(x,y,X,Y,c=ink,l=1)=>'<line x1="'+x+'" y1="'+y+'" x2="'+X+'" y2="'+Y+'" stroke="'+c+'" stroke-width="'+l+'"/>',dot=(x,y,c=teal,r=4)=>'<circle cx="'+x+'" cy="'+y+'" fill="'+c+'" r="'+r+'"/>',text=(x,y,s,a='middle')=>'<text x="'+x+'" y="'+y+'" text-anchor="'+a+'">'+s+'</text>',path=(points,c=teal,l=2)=>'<polyline fill="none" stroke="'+c+'" stroke-width="'+l+'" points="'+points.join(' ')+'"/>';
function axes(xs,ys,w=480,y0=22,y1=207){
 const x=i=>55+(w-80)*(i-xs[0])/(xs.at(-1)-xs[0]),y=j=>y1-(y1-y0)*(j-ys[0])/(ys.at(-1)-ys[0]);
 return {x,y,s:ys.map(j=>line(55,y(j),w-25,y(j),j===0?steel:grey)+text(45,y(j)+5,j,'end')).join('')+xs.map(i=>text(x(i),y1+21,i)).join('')};
}
const get=k=>JSON.parse(source[k+'.json'][1]),K=get('corner'),W=get('../contact51/wires'),S=get('seal'),M=get('repair'),T=get('twins'),L=get('lags'),F=get('flux'),Q=get('probe'),E=get('../present50/filter'),lab=s=>text(240,255,s),dec=x=>'≈ '+x.toFixed(5);
const letters=['A','B','C','D'],bits=['11','10','01','00'],which=(i,k)=>3-2*Number(word[i])-Number(word[(i+k)%512]),word=source['../cycle/winner.txt'][1].trim();
let chosen=0
function live(){
 let t=n('cut'),i=t-1,rr=T.rows,see=$('expose').checked,unique=a=>new Set(a).size
 set('cn',t);let all=rr.map(r=>[0,...r.steps.map((_,z)=>sum(r.steps.slice(0,z+1)))])
 let a=axes([0,6,12,18,24,30,36],[-3,-2,-1,0,1,2])
 set('history',svg(a.s+line(a.x(t),22,a.x(t),207,blue,1.5)+range(37).map(j=>[...new Set(all.map(r=>r[j]))].map(b=>dot(a.x(j),a.y(b),T.diff.includes(j)?rust:teal,4)).join('')).join('')+lab('Completed gates')))
 let grades=[...new Set(rr.map(r=>r.grades[i]))],obs=T.obs[i]
 set('counts',metrics([['Public transcripts',1],['True grades at cut',grades.join(' or ')],['Distinct grade prefixes',unique(rr.map(r=>r.grades.slice(0,t).join(',')))],['Possible whole histories',4]]))
 set('observed',table(['Port','Signed value or stock'],obs[0].map((x,j)=>[['Left','Right','Result'][j],x]))+'<details><summary>Live products ('+obs[1].length+')</summary><pre>'+obs[1].join('\n')+'</pre></details>')
 set('why',grades.length===2?'Same observed call. Two different required grades. The '+(t===12?'p₁':'p₀')+' comparison would distinguish a correctly updated monitor.':'All grades agree here. That alone cannot certify agreement at other cuts.')
 set('trail',table(['Order','Call','Pool','Root','Change','Grade','X veto'],rr.map((r,j)=>['<button data-path="'+j+'">'+letters[j]+'</button>',...[r.order[i],Math.floor(r.order[i]/6),r.order[i]%6===5?'yes':'no'].map(v=>see?v:'hidden'),r.steps[i],r.grades[i],r.grades[i]===11?'yes':'no']),chosen))
 for(let b of $('trail').querySelectorAll('button'))b.onclick=()=>{chosen=+b.dataset.path;live()}
 set('fullorder',see?'<b>Order '+letters[chosen]+'</b><div class="seq">'+rr[chosen].order.map((g,j)=>'<code class="'+(j===i?'pick':'')+'">'+g+'</code>').join('')+'</div>':'Host labels hidden. The last three columns are required outcomes, outside the public transcript.')
}
on('cut expose',live);for(let t of [12,15,36])click('b'+t,()=>{put('cut',t);live()});live()
opts('change',M.cases.map((c,i)=>[i,c.old+' → '+c.new+'  ·  '+c.x+' → '+c.y]));put('change',4)
let log=[],last=null
const ok=y=>v('policy')!='mini'||M.orbit.includes(y)||M.mini[0].includes(y)
function reset(){log=[M.cases[n('change')].x];last=null;motion()}
function motion(){
 let c=M.cases[n('change')],x=log.at(-1),h=c.h,pol=M[v('policy')==='full'?'full':'cheap'][h],bank=K[v('policy')]?.policies[h],route=bank?.paths.find(y=>y[0]===c.x),allowed=bank?(x===c.y?[]:M.actors.filter(i=>(x^(1<<i))===route[log.length])):pol.actions.find(r=>r[0]===x)[2].filter(i=>ok(x^(1<<i))),d=z=>bank?route.length-1-route.indexOf(z):(z^c.y).toString(2).split('1').length-1
 set('now',metrics([['Stable trit',h],['Current grade',x],['Required grade',c.y],['Turns left',d(x)]]))
 set('actors',M.actors.map(i=>'<button id="act'+i+'" '+(allowed.includes(i)?'':'disabled')+'>p'+i+'</button>').join(''))
 for(let i of allowed)click('act'+i,()=>{log.push(x^(1<<i));last=i;motion()})
 set('steps',log.map(y=>'<code>'+y+'</code>').join(' → '))
 set('ready',x===c.y?'Settled. No turn enabled. X veto '+(x===11?'on.':'off.'):'Hold proposals. Each enabled hit advances a valid repair.')
 set('staleRead','');$('stale').disabled=last===null
 set('bits',table(['Grade',...M.actors.map(i=>'Bit '+i),'Left'],[...log,c.y].map((z,j)=>[j===log.length?'Goal '+z:z,...M.actors.map(i=>z>>i&1),d(z)]),log.length-1))
 set('prefix','Witness gates in order · '+c.witness.join(' → ')+'. The last gate changes the cut. The readings start at the preceding boundary.')
 let triple=g=>K.triples[K.grades.indexOf(g)],hits=g=>range(5).map(j=>+(triple(g)[j]!=triple(g)[j+1])).join(''),p3=g=>((g>>1)^(g>>2)^(g>>7))&1
 set('mates',table(['Grade','Three of six','Hits 2 0 1 5 7','p₃','Current'],[x,x^134].map(z=>[z,triple(z),hits(z),p3(z),z===x?'yes':'no']),0))
 set('access',bank?(bank.reads.includes(x)?'This decision needs the outside p₃ comparison.':'The five hits suffice here. The extra bit is shown for audit.')+' Position '+log.length+' of '+(route.length-1)+'. Held X proposals remain locked through every intermediate grade.':'Coordinate probes available in this bank. The five hits alone are blind to complement.')
 let r=pol.allRoutes.filter(([t,a])=>a[0]===c.x&&a.at(-1)===c.y)
 if(bank){set('routes',table(['Policy path','Outside reads on this path'],[[route.join(' → '),route.filter(g=>bank.reads.includes(g)).join(', ')||'none']]));return}
 set('routes',table(['Grades','Policy','Matches prefix'],r.map(([t,a])=>[a.join(' → '),a.every(ok)&&pol.routes.some(z=>eq(z[1],a))?'allow':'exclude',eq(a.slice(0,log.length),log)?'yes':'no'])))
}
click('again',reset);on('policy change',reset)
click('poll',()=>{motion();set('staleRead','Reading again leaves grade '+log.at(-1)+' unchanged.')})
click('stale',()=>{let x=log.at(-1);set('staleRead','Counterfactual only. Applying p'+last+' again without checking would undo the last move, returning '+x+' to '+(x^(1<<last))+'.')});reset()
const nn=['Left','Right','Output']
opts('gate',W.gates.map((g,i)=>[i,i+' · '+g.args.join(' × ')]))
opts('order',S.paths.slice(0,6).map((r,i)=>[i,r.order.map(k=>nn[k]).join(' → ')]))
function writes(){
 let i=n('gate'),t=n('part'),z=S.paths[i*6+n('order')],g=W.gates[i],[b,r]=z.states[t],q=k=>typeof k=='number'?F.weights[k]:F.solutions[0][F.letters.indexOf(k)],c=k=>typeof k=='number'?S.colors[k]:1+'ABC'.indexOf(k.toUpperCase()),items=[...g.args,i]
 set('count',t);set('delta',metrics([['Charge bits',b.toString(2).padStart(2,'0')],['Trit change mod 3',r],['Single-writer test',b?'wait':'clear'],['Actual class',i%12===0?'X':i%12===3?'U':'neutral']]))
 let s='';for(let y=0;y<4;y++){s+=text(85,66+48*y,y.toString(2).padStart(2,'0'));for(let x=0;x<3;x++){
 let k=S.partial.filter(a=>a[2]==y&&a[3]==x).length
 s+='<rect x="'+(113+x*106)+'" y="'+(40+y*48)+'" width="98" height="41" fill="'+(k?'#e1f2ee':'#f8f8f8')+'" stroke="'+(b===y&&r===x?rust:grey)+'" stroke-width="'+(b===y&&r===x?3:1)+'"/>'+text(162+x*106,66+y*48,k)
 if(!y)s+=text(162+x*106,24,'Trit '+x)
 }}
 set('grid',svg(s+lab('Counts of proper masks')))
 set('world',table(['Item','Gate or stock','Colour','Signed q'],z.order.map(j=>[nn[j],items[j],c(items[j]),(j==2?-1:1)*q(items[j])]),t-1)+'<p>'+z.order.slice(0,t).map(j=>nn[j]).join(' → ')+'</p><p>At completion the charge vanishes and the step is '+[0,1,-1][z.states[3][1]]+'.</p>')
 set('triple',g.value);set('vals',table(['Gate','Inputs','Colour','q','Step'],W.gates.map((v,k)=>[k,v.args.join(' × '),c(k),q(k),Number(k%12==0)-Number(k%12==3)]),i))
 $('link').disabled=t!=3
}
on('gate order part',writes);writes()
click('link',()=>{let i=n('gate'),d=Number(i%12==0)-Number(i%12==3);put('change',M.cases.findIndex(c=>c.old===0&&c.new===d));reset();tab('motion');set('prefix','Same net change as gate '+i+'. The displayed transition uses starting balance zero, independent of the previous panel’s write order.')})
function probe(){
 let z=Q.slice(n('alias'),n('alias')+2),a=axes([1,2,3,4,5],[0,.25,.5,.75,1,1.25,1.5])
 set('tests',svg(a.s+[.125,1].map(x=>line(55,a.y(x),455,a.y(x),rust,1.5)).join('')+z.map((g,j)=>g.squares.map((v,k)=>dot(a.x(k+1)+(j?4:-4),a.y(Math.sqrt(rat(v))),j?teal:blue,5)).join('')).join('')+lab('1   m       2   n       3   o       4   probe       5   test')))
 set('evidence','<p>m = K(L,R), n = K(L,m), o = K(n,m). The high reference R is on axis '+z[0].ref+'. A prepared probe uses two earlier calls.</p>'+table(['Gate','Inputs','Radius o','Last test'],z.map(g=>[g.gate,g.roles.join(' × '),dec(Math.sqrt(rat(g.squares[2]))),g.verdict?'accept':'refuse']))+z.map(g=>'<details><summary>Gate '+g.gate+' · squared radii</summary><pre>'+g.squares.join('\n\n')+'</pre></details>').join(''))
 set('same',table(['True prefix','Visible class code','Uses A B C a b c','Balance','Trit'],F.examples.slice(0,5).map(g=>[g.order.join(' → '),g.visible,g.uses.join('　'),g.balance,g.trit])))
}
on('alias',probe);probe()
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
opts('nm',range(8).map(x=>[286+x,286+x]))
opts('record',letters.map((x,i)=>[i,x+' · '+bits[i]]))
function phase(){
 let k=n('lag'),z=L[k],h=n('record'),a=axes([0,128,256,384,511],[0,.01,.02,.03,.04])
 set('k',k);let g=(x,y)=>y?g(y,x%y):x,fract=(x,y)=>y==g(x,y)?String(x/y):(x/g(x,y))+'/'+(y/g(x,y)),[u,t=1]=z.loss.split('/').map(Number)
 set('cost',metrics([['Lost fraction',z.loss],['Remaining U',fract(4*(t-u),147*t)],['Squared radius',fract(112*t-4*u,147*t)],['Conditional bits · active',dec(sum(z.n.map((v,j)=>v?entropy(Math.abs(z.z[j]/v))*v/512:0)))]]))
 set('lagplot',svg(a.s+L.map(d=>dot(a.x(d.k),a.y(rat(d.loss)),d.loss==='0'?rust:teal,d.loss==='0'?3:1.7)).join('')+line(a.x(k),22,a.x(k),207,blue)+dot(a.x(k),a.y(rat(z.loss)),blue,5)+lab('Lag k · phases')))
 set('cell',table(['Order','Bits','Words','Slides','Original'],z.n.map((v,j)=>[letters[j],bits[j],v,z.z[j],j<2?-v:v]),h))
 set('interpret','Correlations A, B, C · '+z.corr.join(', ')+'. '+(u===0?'Every slide sum vanishes. The crossing survives.':'The four-slide crossing is lost.')+' Receipt entropy '+dec(-sum(z.n.map(n=>n?n/512*Math.log2(n/512):0)))+' bits.')
 let rows=csv.slice(1).filter(r=>+r[0]===n('nm')&&which(+r[5],k)===h)
 set('entries',rows.length?table(csv[0],rows):'This order is absent at this lag.')
 $('openrecord').disabled=!rows.length
}
on('lag nm record',phase);phase()
for(let [u,k] of Object.entries({equal:3,loss:4,low:491,high:28}))click(u,()=>{put('lag',k);phase()})
click('lagplot',e=>{let r=$('lagplot').getBoundingClientRect();put('lag',Math.round(((e.clientX-r.left)/r.width*480-55)*511/400));phase()})
click('openrecord',()=>{chosen=n('record');$('expose').checked=true;put('cut',12);live();tab('live')})
window.checkData={source,K,W,S,T,M,Q,F,L,csv,put,phase,which,live,writes,reset,probe}
set('files',table(['Source file','SHA-256'],Object.entries(source).map(([k,[sha,s]])=>['<a download="'+k.split('/').at(-1)+'" href="'+URL.createObjectURL(new Blob([s]))+'">'+k+'</a>','<code>'+sha+'</code>'])))
