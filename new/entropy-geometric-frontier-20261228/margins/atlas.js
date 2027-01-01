"use strict";
const $=id=>document.getElementById(id), v=id=>$(id).value, n=id=>+v(id), set=(id,s)=>$(id).innerHTML=s, put=(id,s)=>$(id).value=s;
const on=(ids,f)=>ids.split(' ').forEach(id=>$(id).oninput=f), click=(id,f)=>$(id).onclick=f, range=m=>Array.from({length:m},(_,i)=>i), sum=a=>a.reduce((x,y)=>x+y,0), eq=(x,y)=>String(x)===String(y),rat=q=>String(q).split('/').map(Number).reduce((a,b)=>a/b), fmt=x=>x.toLocaleString('en-US'), pm=x=>x>=0?'+'+x:'−'+(-x),sign=i=>i%2?-1:1;
const read=k=>new TextDecoder().decode(Uint8Array.from(atob(source[k][1]),c=>c.charCodeAt(0))),get=k=>JSON.parse(read(k+'.json')), D=get('panel').samples,A=get('attachment'),O=get('order/data'),V=get('spectra'),M=get('menus'),F=get('native/panels'),rows=read('../marked/packet.csv').trim().split(/\r?\n/).map(x=>x.split(',')),I=range(512);
const opt=(k,s)=>'<option value="'+k+'">'+s+'</option>', opts=(id,entries)=>set(id,entries.map(x=>opt(...x)).join('')), metrics=a=>a.map(([s,t])=>'<div>'+s+'<b>'+t+'</b></div>').join(''),table=(head,a,hot=-1)=>'<table><thead><tr>'+head.map(x=>'<th>'+x+'</th>').join('')+'</tr></thead><tbody>'+a.map((r,i)=>'<tr class="'+(i==hot?'sel':'')+'">'+r.map(c=>'<td>'+c+'</td>').join('')+'</tr>').join('')+'</tbody></table>';
const names={lap:'Balances',orbit:'Alignment',orders:'Orders',gates:'Native calls',size:'Ten vs eleven',menu:'Menus',evidence:'Sources'};
set('tabs',Object.keys(names).map(k=>'<button data-tab="'+k+'">'+names[k]+'</button>').join(''));
function tab(k,scroll=true){for(let b of $('tabs').children){let t=b.dataset.tab;b.setAttribute('aria-current',String(k===t));$(t).hidden=k!==t}if(scroll)$('tabs').scrollIntoView()}
for(let b of $('tabs').children)b.onclick=()=>tab(b.dataset.tab);tab('lap',false);
const steel='#48616a',teal='#007368',rust='#ae4026',blue='#345eac',ink='#142e41',grey='#d3dde2';
const svg=(s,w=480,h=264)=>'<svg viewBox="0 0 '+w+' '+h+'" xmlns="http://www.w3.org/2000/svg">'+s+'</svg>',line=(x,y,X,Y,c=ink,l=1)=>'<line x1="'+x+'" y1="'+y+'" x2="'+X+'" y2="'+Y+'" stroke="'+c+'" stroke-width="'+l+'"/>',dot=(x,y,c=teal,r=4)=>'<circle cx="'+x+'" cy="'+y+'" fill="'+c+'" r="'+r+'"/>',text=(x,y,s,a='middle')=>'<text x="'+x+'" y="'+y+'" text-anchor="'+a+'">'+s+'</text>',path=(points,c=teal,l=2)=>'<polyline fill="none" stroke="'+c+'" stroke-width="'+l+'" points="'+points.join(' ')+'"/>';
function axes(xs,ys,w=480,y0=22,y1=207){
 const x=i=>55+(w-80)*(i-xs[0])/(xs.at(-1)-xs[0]),y=j=>y1-(y1-y0)*(j-ys[0])/(ys.at(-1)-ys[0]);
 return {x,y,s:ys.map(j=>line(55,y(j),w-25,y(j),j===0?steel:grey)+text(45,y(j)+5,j,'end')).join('')+xs.map(i=>text(x(i),y1+21,i)).join('')};
}
const pos=(id,f)=>click(id,e=>{const r=$(id).querySelector('svg').getBoundingClientRect(),w=$(id).querySelector('svg').viewBox.baseVal.width;f(Math.max(0,Math.min(1,((e.clientX-r.left)*w/r.width-55)/(w-80))))});

const cap=(id,m)=>Math.min(m,Math.max(0,Math.floor(n(id)||0))),btn=x=>'<button>'+x+'</button>',bind=(id,fn)=>$(id).querySelectorAll('button').forEach((b,i)=>b.onclick=()=>fn(i)), par=x=>x?((x&1)^par(x>>1)):0,
 decode=e=>{let Q=par(e&5)+2*(e>>5),R=par(e&17)+2*par(e&34),S=sign(par(e&45));return {Q,R,S,joint:Q+4*R}},
 rawRank=(w,i,l=9,step=1)=>sum(range(l).map(j=>(+w[(i+j*step)%w.length])<<j)),
 tap=(w,i)=>rawRank(w,i,6,2),describe=(e)=>{let t=decode(e);return 'tap code '+e+' · Q'+t.Q+' · R'+t.R+' · σ '+pm(t.S)},
 recKey=q=>O.models.archive.rank.indexOf(q),idRow=(q,name=286)=>287+512*(name-286)+recKey(q),
 rowText=i=>'<div class="note">packet.csv · data row '+i+'</div><div class="raw">'+rows[0].map((x,k)=>x+' '+(rows[i][k]||'—')).join(' · ')+'</div>',
 traverse=(x,f)=>{let s=new Set;while(!s.has(x)){s.add(x);x=f(x)}return [...s]},
 summary=(L,W)=>L.map((l,i)=>[btn(i),(l+W[i])/2,(l-W[i])/2,l,pm(W[i])]),header=['Label','+','−','Stock','Net'],
 tones=['#21548d',teal,rust],ticks=m=>[-m,-m/2,0,m/2,m];
const models={archive:'Archive · unchanged',fourSteps:'Four successor changes',fourBits:'Four tape bits',min:'Pairing · minimum total',max:'Pairing · maximum total'};
opts('model',Object.keys(D).map(k=>[k,models[k]||'Fixed route stock · '+k]));put('model','fourSteps');
opts('name',range(8).map(i=>[286+i,286+i]));
let selected=0,baseY=[],curY=[];
function profile(w){let n=[0];for(let i=0;i<w.length;i++)n.push(n[i]+decode(tap(w,i)).S);return n}
baseY=profile(D.archive.bits);
function lap(){
 let k=v('model'),z=D[k],p=z[v('rec')],l=p.stock,w=p.net,N=l.length,max=160;
 selected=Math.min(selected,N-1);
 let a=axes([],ticks(max),480,24,202),left=i=>55+(i+.5)*400/N;
 let s=a.s;
 for(let i=0;i<N;i++){
  let x=left(i),lo=a.y(-(l[i]-w[i])/2),hi=a.y((l[i]+w[i])/2),b=270/N;
  s+='<rect x="'+(x-b/2)+'" y="'+hi+'" width="'+b+'" height="'+(a.y(0)-hi)+'" fill="'+teal+'"/><rect x="'+(x-b/2)+'" y="'+a.y(0)+'" width="'+b+'" height="'+(lo-a.y(0))+'" fill="'+rust+'"/>'+text(x,223,i);
  if(i===selected)s+=line(x-b/2,231,x+b/2,231,ink,3);
 }
 set('hist',svg(s+text(254,252,'Label   /   + credits above, − below')));
 set('cells',table(header,summary(l,w),selected));bind('cells',i=>{selected=i;put('phase',z.history.findIndex(e=>decode(e)[v('rec')]==i));lap()});
 let [S,P,J,H,T,B]=z.moments;
 set('modelNote','<div class="'+(k==='archive'?'good':'bad')+'">'+(k==='archive'?'Original chronology.':models[k]?'Counterfactual order with original opposite-rank pairing. The sixth actor can change.':'Rebuilt overlapping stream. All issued route counts and joint stocks fixed. Nine-bit coverage released.')+' <b>Moments</b> · S '+S+' · P '+P+' · J '+J+' · M '+H+' · T '+T+' · centre '+B+'</div>');
 set('reading',metrics([['Residual U',p.U],['Conditional bits C',p.C[0]===p.C[1]?p.C[0]:'['+p.C.join(', ')+']'],['Depth d',p.depth],['Radius squared',p.r2]]));
 let d=rat(p.depth),r=Math.sqrt(rat(p.r2)),u=rat(p.U),x=t=>50+192*t,y=t=>219-192*t;
 set('fold',svg(line(x(0),y(0),x(1),y(0))+line(x(0),y(0),x(0),y(1))+line(x(0),y(1),x(1),y(0),steel)+[0,.5,1].map(t=>text(x(t),239,t)+text(37,y(t)+5,t,'end')).join('')+path([[x(d),y(1-d)],[x(r),y(1-d)],[x(r),y(1-r)]],rust,2)+dot(x(d),y(1-d),blue,2)+dot(x(r),y(1-r),teal,2)+text(51,17,'Height','start')+text(140,257,'Radius')+text(264,67,'Blue · depth d','start')+text(264,94,'Green · radius r','start')+text(264,135,'Folded radius','start')+text(264,161,'√(4U / 147)','start')+text(264,199,d===6/7&&u===1?'Counted crossing':'Off the counted point','start')));
 set('geo','Dimensionless meridian. The fold includes 269 positive and 17 negative flats, plus eight identical active panels. Its 16/21 crossing differs from the continuous entropy optimum at zero depth and r² = 1/2.');
 curY=profile(z.bits);phase();
}
function phase(){
 let i=n('phase'),z=D[v('model')],j=z.history[i],q=rawRank(z.bits,i),t=decode(j),k=v('rec'),sourceId=idRow(q,n('name')),ph=recKey(q),a=axes([0,64,128,192,256,320,384,448,512],ticks(20*Math.ceil(Math.max(...[...curY,...baseY].map(Math.abs))/20)),980,21,203);
 let draw=(arr,c)=>path(arr.flatMap((u,k)=>k?[[a.x(k),a.y(arr[k-1])],[a.x(k),a.y(u)]]:[[a.x(0),a.y(0)]]),c,1.6);
 set('track',svg(a.s+draw(baseY,blue)+draw(curY,teal)+line(a.x(i),21,a.x(i),203,rust,1.5)+dot(a.x(i),a.y(curY[i]),rust)+text(520,252,'Completed routes   /   blue archive · green selected (overlap possible) · red current boundary'),980));
 set('out','<b>Position '+i+'</b> · before '+curY[i]+' · after '+curY[i+1]+' · rank '+q+' · '+describe(j)+'<p>Time-ordered bits at offsets 0, 2, 4, 6, 8, 10  &nbsp; <code>'+range(6).map(t=>(j>>t)&1).join(' ')+'</code> &nbsp; Sixth call '+(j&32?'B':'D')+' · archived '+(A.g[q]?'B':'D')+'</p>');
 set('phaseRaw','Original row with the same rank, at archive phase '+ph+'. X6 uses bit order 0, 2, 1, 4, 3, 5.'+rowText(sourceId));
 let indices=I.filter(l=>decode(z.history[l])[k]===selected);
 set('matches','<span>Label '+selected+' · '+indices.length+' positions</span>'+indices.map(x=>btn(x)).join(''));bind('matches',j=>{put('phase',indices[j]);phase()});
}
on('phase name',phase);on('model rec',()=>{selected=0;lap()});click('prev',()=>{put('phase',(n('phase')+511)%512);phase()});click('next',()=>{put('phase',(n('phase')+1)%512);phase()});pos('track',x=>{put('phase',Math.min(511,Math.round(512*x)));phase()});
function openLap(k,i=0){put('model',k);put('phase',i);selected=decode(D[k].history[i])[v('rec')];tab('lap');lap()}
click('base',()=>openLap('archive'));click('endpt',()=>{put('rec','R');openLap('T128')});lap();
const cls={both:'Both fail',cut:'Cut fails',trap:'Short exit',safe:'Both pass'};
function loadRank(x){put('rank',x%512);put('extra',x>>9);orbit()}
click('locate',()=>{tab('orbit');loadRank(rawRank(D[v('model')].bits,n('phase'),10))});
function orbit(){
 let q=cap('rank',511),x=q+512*n('extra'),g=A.groups[A.roots[x]],pts=traverse(x,t=>A.nxt[t]),G=Object.entries(A.groups),t=A.tests[q];
 set('cyclelist',table(['Root','Length','Basin','A−','Pass'],G.map(([k,u])=>[btn(k),u.nodes.length,u.basin,u.active,u.net.every(a=>!a)?'Both':u.net.slice(4).every(a=>!a)?'R only':'Neither']),G.findIndex(([k])=>+k===A.roots[x])));
 bind('cyclelist',i=>loadRank(+G[i][0]));
 set('orbitdetail','<div class="'+(g.active?'good':'bad')+'">State '+x+' · '+A.distance[x]+' shifts to period '+g.nodes.length+'.<br>Net Q ('+g.net.slice(0,4)+') · R ('+g.net.slice(4)+')</div>');
 set('steps',table(['Step','State','Rank','Sixth','Next'],pts.map((u,i)=>[i,btn(u),u%512,A.g[u%512]?'B':'D',A.nxt[u]]),A.distance[x]));bind('steps',i=>loadRank(pts[i]));
 set('dresult','<div class="'+(t.type==='safe'?'good':'bad')+'"><b>Rank '+q+' · '+cls[t.type]+'</b> &nbsp; From orbit state '+t.first+' take '+t.alt+' instead of '+A.nxt[t.first]+'. '+(t.type==='trap'?'Short cycle':'Closed detour')+' of length '+t.L+' · net ('+t.net+')</div>');
 let sites=I.filter(i=>A.tests[i].type===t.type);set('sites',sites.map(btn).join(''));bind('sites',i=>loadRank(A.tests[sites[i]].first));
}
on('rank extra',orbit);click('except',()=>loadRank(220));click('long',()=>loadRank(A.orbit[0]));
set('stat',Object.entries(cls).map(([k,t])=>btn(t+' · '+A.tests.filter(q=>q.type===k).length)).join(''));bind('stat',i=>loadRank(A.tests.find(t=>t.type===Object.keys(cls)[i]).first));
set('pairs','Allowing transients and requiring one A−, only ranks '+A.safe.join(', ')+' can all be released. With recurrent A−, at most 41 releases work. On periodic histories one occurrence is recurrent. Six incompatible pairs are 83 with 344 or 314, 249 with 111, and 466 with 442, 221 or 69.');orbit();
function realize(mask){
 let b=BigInt(mask),w=O.models.archive.rank,tail=new Set(O.switches.flatMap((a,i)=>b>>BigInt(i)&1n?a:[])),reverse=q=>sum(range(8).map(j=>(q>>j&1)<<(7-j)));
 let tor=traverse(164,q=>w[(recKey(q)+1)%512]^(tail.has(reverse(q>>1))?256:0));
 return tor.map(x=>x&1).join('')
}
function orders(i){
 let z=O[v('population')];if(typeof i!=='number')i=z.findIndex(x=>!x[0]);
 const [t,c,k,h]=z[i],u=v('population')==='stocks'?1:1e12,a=axes([],[0,...(u===1?[400,800,1200]:[2,4,6,8])]);
 let x=j=>55+(j+.5)*400/z.length,b=296/z.length;
 set('orderPlot',svg(a.s+z.map(([v,n],j)=>'<rect fill="'+(j===i?rust:teal)+'" x="'+(x(j)-b/2)+'" y="'+a.y(n/u)+'" width="'+b+'" height="'+(207-a.y(n/u))+'"/>'+((j-z.findIndex(x=>!x[0]))%3===0?text(x(j),228,v):'')).join('')+text(251,254,'Signed total · '+(u===1?'orders':'trillions of orders'))));
 set('bin','<div class="good">'+fmt(c)+' of '+fmt(sum(z.map(r=>r[1])))+' orders give total '+t+'. Minimum changed successors · '+k+'.</div>');
 set('counts',table(['Net','Orders','Changes'],z.map(r=>[btn(r[0]),fmt(r[1]),r[2]]),i));bind('counts',orders);
 let w=realize(h);set('ordproof','<h3>Attaining example</h3>Switch mask <code>'+h+'</code> · each cell net '+t/4+'. Bits from rank 164, oldest first.<p class="raw">'+w+'</p>');
}
pos('orderPlot',x=>orders(Math.min(O[v('population')].length-1,Math.floor(O[v('population')].length*x))));on('population',orders);orders();

function gates(i=0){
 if(typeof i!=='number')i=0;
 let L=F[v('q')+v('r')],score=k=>range(4).map(j=>sum(L.filter(t=>t[k]===j).map(t=>t.S))),t=L[i];
 set('gateInfo','<div class="good">Q totals ('+score('Q')+') · R totals ('+score('R')+'). All label stocks are two. Change only the rim split to keep every issued word fixed.</div>');
 set('calls',table(['Index','Phase','X6','Operations','Q','R','Sign'],L.map((x,i)=>[btn(i),x.phase,x.x,x.word,x.Q,x.R,pm(x.S)]),i));bind('calls',gates);
 set('grade','<div class="scroll">'+table(['Position',...range(10)],[['Call','Start',...t.word],['Grade',...t.g],['Sign bit',...t.z]])+'</div><p>Grade codes are eight-bit addresses. Sign bit 1 means negative. The fifth call E leaves grade and sign unchanged. Reversal uses the recorded operations.</p>');click('readRoute',()=>openLap('archive',t.phase))
}
on('q r',gates);gates();
function via(g){
 let s=traverse(0,x=>(x>>1)+512*((x&1)^Number(g[x>>1])));return s.map(x=>x&1).join('')
}
function cover(w,k){let L=[0,0,0,0],W=L.slice();for(let i=0;i<w.length;i++){let d=decode(tap(w,i));L[d[k]]++;W[d[k]]+=d.S}return [L,W]}
function showSize(){
 let k=v('width'),g=k==='sharp'?V.sharp:k==='10'?V.samples[n('sn')].rule:null,w=g?via(g):V.eleven,m=g?10:11;
 $('sc').hidden=k!=='10';$('at').max=w.length-1;
 let q=cover(w,'Q'),r=cover(w,'R'),i=cap('at',w.length-1),e=tap(w,i),x=rawRank(w,i,m);
 set('sz',metrics([['Distinct windows',new Set(range(w.length).map(j=>rawRank(w,j,m))).size],['Signed total',sum(q[1])],['Net per cell',q[1][0]],['Negative credits',(w.length-sum(q[1]))/2]]));
 set('szcells',table(header,[...summary(...q).map(r=>['Q'+r[0].match(/\d/)[0],...r.slice(1)]),...summary(...r).map(r=>['R'+r[0].match(/\d/)[0],...r.slice(1)])]));
 set('readbit','<div class="good">At '+i+' · word '+x+' → '+rawRank(w,i+1,m)+'<br>'+describe(e)+'</div>'+(g?'Feedback at suffix '+(x>>1)+' is '+g[x>>1]+'. XOR with oldest bit '+(x&1)+' gives appended bit '+w[(i+10)%1024]+'.':'The four-slide mask is internal to this word. Every nonconstant character sums to zero.'));
 set('bits','Chronological bits<p>'+w+'</p>'+(g?'Rule in suffix order<p>'+g+'</p>':''));
}
on('width',()=>{put('at',0);showSize()});on('at sn',showSize);showSize();
opts('choice',M.menus.map((m,i)=>[i,i+' · '+m.V+' vertices · '+m.E.length+' contexts']));put('choice',M.optimal[0]);
function menu(i=0){
 if(typeof i!=='number')i=0;
 let k=n('choice'),m=M.menus[k],E=m.E,t=E[i],loops=M.loops.filter(w=>w.includes(t)&&w.every(e=>E.includes(e)));
 set('menuInfo','<div class="good">'+m.V+' vertices · '+E.length+' contexts · '+m.dim+' branches · '+(M.maximal.includes(k)?'inclusion maximal':'extendible')+' · one of '+M.menus.length+' menus</div>');
 set('edges',table(['Context','From','To','Q','R','Sign'],E.map(x=>{let d=decode(x);return [btn(x),x%32,x>>1,d.Q,d.R,pm(d.S)]}),i));bind('edges',menu);
 set('loops',describe(t)+loops.map(L=>'<p class="raw">'+L.map(x=>x===t?'<b class="caps">['+x+']</b>':x).join(' → ')+' ↩</p>').join('')+'<p class="note">Time-order codes. The low bit leaves and a new high bit arrives. Every displayed return has zero net in all eight cells.</p>');
}
on('choice',menu);M.optimal.forEach((k,j)=>click('opt'+(j+1),()=>{put('choice',k);menu()}));menu();
const tr=M.tour;let height=[range(8).fill(0)];
tr.edges.forEach(e=>{let d=decode(e);height.push(height.at(-1).map((u,j)=>u+((j===d.Q||j===4+d.R)?d.S:0)))});
set('ident',tr.pairs.map(x=>btn(x.join(' = '))).join(''));
function pair(i){let [a,b]=tr.pairs[i];set('tour',table(['Step','Context','Vertex','State','Before · Q then R'],tr.edges.map((x,j)=>[j,x,x%32,tr.state[j],height[j].join(' ')]).sort((u,v)=>Number(![a,b].includes(u[0]))-Number(![a,b].includes(v[0]))),0));$('tour').scrollTop=0}
bind('ident',pair);pair(0);
function inspect(){
 let i=Math.max(1,cap('raw',4382));set('sourceRow',rowText(i)+(i<287?'Inactive name. No phase or tap witness.':btn('Open phase')));
 bind('sourceRow',()=>{put('name',+rows[i][0]);openLap('archive',+rows[i][5])})
}
on('raw',inspect);click('openrow',inspect);inspect();
set('files',table(['Download','SHA-256'],Object.entries(source).map(([k,[sha,s]])=>['<a download="'+k.split('/').at(-1)+'" href="data:application/octet-stream;base64,'+s+'">'+k+'</a>','<code>'+sha+'</code>'])));
