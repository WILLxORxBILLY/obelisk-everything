"use strict";
const $=id=>document.getElementById(id), v=id=>$(id).value, n=id=>+v(id), set=(id,s)=>$(id).innerHTML=s, put=(id,s)=>$(id).value=s;
const on=(ids,f)=>ids.split(' ').forEach(id=>$(id).oninput=f), click=(id,f)=>$(id).onclick=f, range=m=>Array.from({length:m},(_,i)=>i), sum=a=>a.reduce((x,y)=>x+y,0), eq=(x,y)=>String(x)===String(y),rat=q=>String(q).split('/').map(Number).reduce((a,b)=>a/b), fmt=x=>x.toLocaleString('en-US'), pm=x=>x>=0?'+'+x:'−'+(-x),sign=i=>i%2?-1:1;
const read=k=>new TextDecoder().decode(Uint8Array.from(atob(source[k][1]),c=>c.charCodeAt(0))),get=k=>JSON.parse(read(k+'.json')), D=get('data'),A=D.panels,T=get('native/traces'),M=get('macros/catalog'),B=get('bounds'),menus=get('macros/menus'),rows=read('../marked/packet.csv').trim().split(/\r?\n/).map(x=>x.split(',')),I=range(512);
const opt=(k,s)=>'<option value="'+k+'">'+s+'</option>', opts=(id,entries)=>set(id,entries.map(x=>opt(...x)).join('')), metrics=a=>a.map(([s,t])=>'<div>'+s+'<b>'+t+'</b></div>').join(''),table=(head,a,hot=-1)=>'<table><thead><tr>'+head.map(x=>'<th>'+x+'</th>').join('')+'</tr></thead><tbody>'+a.map((r,i)=>'<tr class="'+(i==hot?'sel':'')+'">'+r.map(c=>'<td>'+c+'</td>').join('')+'</tr>').join('')+'</tbody></table>';
const names={lap:'Lap',geometry:'Fold',gauge:'Calibration',switch:'Reversals',menu:'Actions',limits:'Limits',evidence:'Sources'};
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
const modes={six:'Signed cut six',rim:'Within each rim direction',both:'Cut and rim separately',join:'Cut × rim intersections',undo:'Exact prefix at six',scalar:'Whole-lap sign',centre:'Unsigned rim centre',centreSix:'Centre and cut',four:'Four parity tests'};
const desc={six:'Charge the relative sign in one of four Q cells. Q = b₃ + 2b₃₂, where b denotes binary parity of the mask on the six taps.',rim:'Charge the sign in one of four rim cells. R = b₉ + 2b₃₆. Directions in label order are +x, −y, +y, −x.',both:'Charge Q and R separately on each departure. The full vector concatenates both four-entry ledgers. F displays their joint label.',join:'Charge the sign in each joint cell Q + 4R. Every intersection contains both signs. None is fair.',undo:'Charge the sign on exact six-letter prefixes. F = b₁ + 2b₂ + 4b₃₂.',scalar:'Charge one sign χ₅₁ per route. F is constant.',centre:'Charge χ₉ and χ₃₆. Their sums determine the unsigned rim centre. F displays R.',centreSix:'Charge χ₉ and χ₃₆ followed by the four Q charges. F displays Q.',four:'Charge masks 20, 23, 40 and 60 separately. The unique shortest separating set among all 48 balanced single-mask tests. F is constant.'};
const rec={F:'F · public label',H:'H · controller height',HF:'H + F',B:'Z · incoming sign',HB:'H + Z',HBF:'H + Z + F'};
opts('mode',Object.entries(modes));opts('name',range(8).map(i=>[286+i,286+i]));
const current=()=>A[v('mode')],labels=(p,k)=>I.map(i=>[k.includes('H')?p.H[i].join(','):'',k.includes('F')?p.F[i]:'',k.includes('B')?D.B[i]:''].join('|'));
function init(){
 let a=current();opts('see',Object.keys(a.stats).map(k=>[k,rec[k]]));put('see',a.legal?'HF':'F');
 opts('component',a.end.map((_,i)=>[i,({both:['Q0','Q1','Q2','Q3','R0','R1','R2','R3'],centre:['χ₉','χ₃₆'],centreSix:['χ₉','χ₃₆','Q0','Q1','Q2','Q3'],four:['χ₂₀','χ₂₃','χ₄₀','χ₆₀']}[v('mode')]||[])[i]||'Index '+i]));
 draw()
}
function pick(j){put('ph',j);put('to',(j+1)%512);draw()}
function tokens(id,z,fn){set(id,z.map(j=>'<button data-i="'+j+'">'+j+'</button>').join(''));for(let b of $(id).children)b.onclick=()=>fn(+b.dataset.i)}
function raw(id,j){set(id,'<p class="note">marked/packet.csv · data record '+j+' · file line '+(j+1)+'</p><div class="scroll">'+table(rows[0],[rows[j]])+'</div>')}
const ci=z=>z.interval[0]===z.interval[1]?z.interval[0]:'['+z.interval.join(', ')+']';
function draw(){
 let p=n('ph'),a=current(),k=v('see'),m=v('mode'),h=a.H[p],z=a.stats[k],co=n('component'),end=a.end;
 put('jump',p);set('pn',p);set('rule',desc[m]+' Sign = χ₅₁. Z is the sign before the route, initialized positive.');
 set('values',metrics([['Min. controller states',a.legal?a.stats.H.n:'Impossible'],['Visible cells',z.n],['Mixed cells',z.mixed],['Active U',z.U],['C · bits',ci(z)],['Named r²',z.r2]]));
 set('claim',a.legal?'<div class="good">Each required sum vanishes. '+fmt(a.legal)+' of 262,144 possible arcs can coexist with the original ring, including its 512 advances. '+(a.legal===512?'Every departure has only its original successor.':'The controller can merge some phases.')+'</div>':'<div class="bad">Lap charge ['+end+']. The required return already fails. No finite controller preserving arbitrary repetitions can fix it.</div>');
 const y=a.H.map(t=>t[co]).concat(end[co]),top=Math.max(...y.map(Math.abs),1),{x,y:Y,s}=axes([0,64,128,192,256,320,384,448,512],[-top,0,top],980,24,183);
 let steps=[[x(0),Y(0)]];for(let i of I)steps.push([x(i+1),Y(y[i])],[x(i+1),Y(y[i+1])]);
 set('track',svg(s+text(55,18,'Cumulative charge · signed units','start')+path(steps,teal,1.6)+line(x(p),23,x(p),185,rust)+dot(x(p),Y(y[p]),rust,4)+text(490,227,'Completed departures')+line(55,252,955,252,grey)+I.filter(j=>eq(h,a.H[j])).map(j=>line(x(j),242,x(j),262,j===p?rust:blue,1.7)).join(''),980,268));
 set('vec','H before phase '+p+' = <code>['+h.join(', ')+']</code> &nbsp; · &nbsp; increment <code>['+a.delta[p].join(', ')+']</code>');
 let l=labels(a,k),f=I.filter(j=>l[j]===l[p]),c=sum(f.map(j=>D.S[j])),N=f.length;
 set('cell',rec[k]+' at this phase. <strong>'+(N+c)/2+' positive, '+(N-c)/2+' negative.</strong> Select any member.');tokens('members',f,pick);
 set('one','Mean m = '+c+'/'+N+'. F09 cell eigenvalue = '+(N*N-c*c)+'/'+(N*N)+'. '+(c===0?'Quarter-turn in the counting representation.':Math.abs(c)===N?'Pure sign. No mixed plane.':'Mixed cell with nonzero bias.'));
 raw('phaseRaw',287+512*(n('name')-286)+p);
 set('route','Actual route <code>'+D.routes[p]+'</code> · Q = '+A.six.F[p]+' · R = '+A.rim.F[p]+' · Z = '+pm(D.B[p])+' · relative sign '+pm(D.S[p])+'. E is the refused fifth attempt.');
 edge();geometry()
}
function edge(){
 let a=current(),i=n('ph'),j=n('to'),ok=a.legal;
 for(let id of ['fail','usual','to'])$(id).disabled=!ok;
 if(!ok){set('edge','No extension passes. The original full lap is a counterexample.');set('next','');tokens('tour',range(512).map(k=>(i+k)%512),pick);return}
 if(!v('to')||!Number.isInteger(j)||j<0||j>511){set('edge','Choose a successor from 0 through 511.');tokens('tour',[],pick);tokens('next',[],pick);return}
 let q=(i+1)%512,h=a.H[q],z=h.map((x,k)=>x-a.H[j][k]),good=z.every(x=>!x),y=I.filter(t=>eq(a.H[t],h)),route=[i,...range((i-j+512)%512).map(k=>(j+k)%512)];
 set('edge','<div class="'+(good?'good':'bad')+'">'+i+' → '+j+' · '+(good?'Compatible':'Fails')+'<br>'+route.length+' departures · charge ['+z+']</div>All '+y.length+' compatible successors');
 tokens('next',y,x=>{put('to',x);edge()});tokens('tour',route,pick)
}
on('mode',init);on('see name component',draw);on('ph',()=>pick(n('ph')));on('jump',()=>{if(v('jump')&&$('jump').validity.valid)pick(n('jump'))});on('to',edge);
click('usual',()=>pick(n('ph')));click('fail',()=>{let h=current().H;put('to',I.find(j=>!eq(h[j],h[(n('ph')+1)%512])));edge()});pos('track',x=>pick(Math.min(511,Math.round(x*512))));
function change(m,j){put('mode',m);init();flowbox();pick(j);tab('lap')}
set('cross',table(['Q / R','0 · +x','1 · −y','2 · +y','3 · −x'],range(4).map(q=>[q,...range(4).map(r=>{let z=I.filter(i=>A.join.F[i]==q+4*r),c=sum(z.map(i=>D.S[i]));return '<button data-j="'+z[0]+'">'+(z.length+c)/2+' / '+(z.length-c)/2+'</button>'})])));
for(let b of $('cross').querySelectorAll('button'))b.onclick=()=>change('join',+b.dataset.j);
set('summary',table(['Required','Heights','Allowed edges','End vector'],Object.keys(modes).map(k=>['<button data-mode="'+k+'">'+modes[k]+'</button>',A[k].stats.H?.n||'Fails',fmt(A[k].legal),A[k].end.join(' ')])));
for(let b of $('summary').querySelectorAll('button'))b.onclick=()=>change(b.dataset.mode,n('ph'));


function geometry(){
 const z=current().stats[v('see')],named=n('cal'),d=named?6/7:0,f=named?4/147:1,u=f*rat(z.U),r=Math.sqrt(u+d*d),c=z.interval.map(q=>f*rat(q)),g=t=>Math.abs(t)>=1?0:1-((1+t)*Math.log2(1+t)+(1-t)*Math.log2(1-t))/2;
 set('which',modes[v('mode')]+' · '+rec[v('see')]+'. Active U = '+z.U+' and C = '+ci(z)+' bits.');set('geo',metrics([['Depth d',named?'6/7':'0'],['Squared radius',named?z.r2:z.U],['Folded radius','≈ '+Math.sqrt(u).toFixed(5)],['Named crossing',!named?'Active only':z.U==='1'?'Yes':'No']]));
 let t=[0,.25,.5,.75,1],{x,y,s}=axes(t,t,440,26,386),p=(i,j)=>[x(i),y(j)];
 set('cone',svg(s+line(x(0),y(0),x(0),y(1))+line(x(0),y(1),x(1),y(0),blue,2)+path(range(501).map(i=>p(i/500,1-i/500*Math.sqrt(1-3*(i/500)**2/64))),rust,1.8)+path([p(d,1-d),p(r,1-d),p(r,1-r)],ink,2)+dot(...p(Math.SQRT1_2,1),ink,7)+dot(...p(Math.SQRT1_2,1),'white',5)+dot(...p(r,1-d),teal,4)+text(55,17,'Height h','start')+text(228,430,'Radius r'),440,445));
 set('feet','h ≈ '+(1-d).toFixed(5)+' · r ≈ '+r.toFixed(5)+' · fold area ≈ '+(Math.PI*u).toFixed(5)+' square units. The two feet are (d, h) and (r, 1 − r).');
 let b=[['Axial H',g(d)],['Spectral S',g(r)],['Conditional C',(c[0]+c[1])/2],['Residual U',u]];
 set('rates',svg(b.map(([title,w],i)=>{let h=30+51*i;return text(6,h+5,title,'start')+line(135,h,355,h,grey,9)+line(135,h,135+w*220,h,i==3?blue:teal,9)+text(470,h+5,'≈ '+w.toFixed(4),'end')}).join('')+text(135,222,'0')+text(355,222,'1'),480,239));
 set('math','H, S and C are in bits. U is dimensionless. C uses the midpoint of its certified interval for plotting. '+(named?'The named C and U average in pure inactive cells with active fraction 4/147.':'Here d = 0. The upper bound on S + C requires a constant magnitude of cell bias.'))
}
on('cal',geometry);click('fold',()=>tab('geometry'));click('back',()=>tab('lap'));
const alphabet='ABCD',state=i=>i+' · '+Array.from('ABCD∗').filter((_,j)=>M.subsets[i>>1]>>j&1).join('')+' '+(i%2?'−':'+');
function walk(i,w){let a=[i];for(let c of w)a.push(i=M.steps[alphabet.indexOf(c)][i]);return a}
for(let id of ['wa','wb'])opts(id,T.words.map((w,i)=>[i,i+' · '+w]));opts('start',range(20).map(i=>[i,state(i)]));
function pair(a,b){put('wa',a);put('wb',b);put('start',2);put('credit','issue');put('si',1);switching()}
function switching(){
 let w=T.words[n('wa')]+T.words[n('wb')],z=walk(n('start'),w),i=n('si')-1,b=v('credit'),x=range(24),hit=x.map(j=>z[j]!=z[j+1]),idx=x.map(j=>b==='issue'||b==='hit'&&hit[j]||b==='end'&&j%12===0),delta=idx.map((r,j)=>r?sign(z[j]):0),a=[0];delta.forEach(t=>a.push(a.at(-1)+t));
 let N=idx.filter(Boolean).length,c=a.at(-1),c0=delta.slice(0,12).reduce((a,b)=>a+b);
 set('st',metrics([['Return state',state(z[24])],['Credited events',N],['Charge',c],['Signed mean',N?c+'/'+N:'No visits']]));
 const g=axes([0,4,8,12,16,20,24],[-24,-12,0,12,24]);
 set('steps',svg(g.s+text(55,18,'Charge','start')+line(g.x(12),22,g.x(12),207,blue)+path(a.map((t,j)=>[g.x(j),g.y(t)]),ink,1.6)+a.map((t,j)=>dot(g.x(j),g.y(t),j===i?rust:teal,j===i?6:2.6)).join('')+text(247,255,'Calls completed')));
 set('attempt','First word '+pm(c0)+', second '+pm(c-c0)+'. The vertical line separates the programs. Rust marks the departure selected below.');
 set('sn',i+1);set('act','<p><code>'+w.slice(0,i)+'<mark>'+w[i]+'</mark>'+w.slice(i+1)+'</code></p><p>'+state(z[i])+' → '+state(z[i+1])+' · '+(hit[i]?'hit':'miss')+'</p><p>Credited increment '+delta[i]+'. Cumulative charge '+a[i]+' → '+a[i+1]+'.</p>');
 set('allsteps',table(['Call','Actor','From','To','Status','Charge','Running sum'],x.map(j=>['<button>'+ (j+1)+'</button>',w[j],state(z[j]),state(z[j+1]),hit[j]?'Hit':'Miss',delta[j],a[j+1]]),i));
 $('allsteps').querySelectorAll('button').forEach((b,j)=>b.onclick=()=>{put('si',j+1);switching()})
}
on('wa wb start credit si',switching);click('max',()=>pair(60,7));click('visit',()=>pair(T.words.indexOf('DCBDCABCADBA'),T.words.indexOf('DABDACBACDBC')));click('repeat',()=>{put('wb',n('wa'));switching()});pos('steps',t=>{put('si',Math.min(24,1+Math.round(24*t)));switching()});pair(60,7);
const census=range(3).map((_,i)=>[0,1,2,null].map(j=>M.rows.flatMap((q,k)=>q.end===i&&q.issue===j?[k]:[])));
set('grid',table(['Boundary ↓ / Calls →','Fails','Scalar','Grade','No issues'],census.map((r,i)=>[['Fails','Scalar','Grade'][i],...r.map((a,j)=>a.length?'<button id="g'+i+j+'">'+fmt(a.length)+'</button>':'0')])));
function groupsel(i,j){let a=census[i][j];opts('program',a.map(t=>[t,t+' · '+(M.rows[t].w||'empty')]));for(let b of $('grid').querySelectorAll('button'))b.className=b.id==='g'+i+j?'on':'';orbits()}
function orbits(){
 let q=M.rows[n('program')],list=q.cycles,answer=list.map(seq=>{
  let Z=seq.flatMap(x=>walk(x,q.w).slice(0,-1));return [seq.join(' → '),sum(seq.map(sign)),Z.length,sum(Z.map(sign))]});
 set('orbits','<p>Signed orbit indices in order. Each last state returns to its first. Call totals include every miss.</p><div class="scroll">'+table(['Signed boundary orbit','Boundary charge','Calls','Call charge'],answer)+'</div><details><summary>Expand to raw departure states</summary><div class="raw">'+list.map(seq=>'<p>'+seq.map(x=>walk(x,q.w).slice(0,-1).join(' ')).join(' | ')+'</p>').join('')+'</div></details>');
 $('single').disabled=!T.words.includes(q.w)
}
for(let i of range(3))for(let j of range(4))if(census[i][j].length)click('g'+i+j,()=>groupsel(i,j));
on('program',orbits);click('single',()=>{let j=T.words.indexOf(M.rows[n('program')].w);pair(j,j);tab('switch')});groupsel(2,2);
opts('width',M.frontier.map(r=>[r.width,r.width]));put('width',12);
function family(){
 const z=M.frontier[n('width')-1];set('family','<p>'+fmt(z.count)+' passing menus. The least possible maximum word length is '+z.cap+' calls. One attaining menu follows.</p><div class="tokens" id="fam"></div><p class="note">Choose an action to load its orbits above. All qualifying index sets are in macros/menus.json.</p>');
 tokens('fam',z.ids,i=>{let u=M.rows[i];groupsel(u.end,u.issue);put('program',i);orbits();$('grid').scrollIntoView()})
}
function failure(){let w=M[v('example')];set('failure','<div class="scroll">'+table(['From','Program','To','Sign'],w.states.map((x,j)=>[state(x),M.rows[w.ids[j]].w,state(w.states[(j+1)%w.ids.length]),pm(sign(x))]))+'</div><p>Scalar sum '+sum(w.states.map(sign))+'. '+(v('example')==='two'?'The grades still separate the signs.':'The complete menu fails despite pairwise success.')+'</p>')}
on('width',family);on('example',failure);family();failure();


opts('K',B.map(t=>[t.K,t.K]));put('K',4);
function limits(){
 let k=n('K'),q=B.find(r=>r.K===k),a=axes([0,4,8,12,16,20,24,28,32],[0,.5,1]);
 set('prices',svg(a.s+['C','U'].map((key,j)=>B.filter(r=>r.K<=32).map(r=>dot(a.x(r.K),a.y(sum(r[key])/2e9),[teal,blue][j],r.K==k?5:3)).join('')).join('')+text(246,254,'Controller states')+text(450,152,'Teal · C   /   Blue · U','end')));
 let interval=key=>q[key][0]===q[key][1]?q[key][0]/1e9:'['+q[key].map(x=>(x/1e9).toFixed(9)).join(', ')+']';
 set('bound','<p>C ≤ log₂(2 cos(π/(K+1))). Its ceiling lies in <b>'+interval('C')+'</b> bits. The sharp residual ceiling lies in <b>'+interval('U')+'</b>.</p><p>Widths certify rounding error. Some optima are limits of finite counts. K = 2, 3, 5 are exactly the budgets attaining the entropy ceiling with integer visits.</p><p class="note">v tests the adjacency eigenvalue. Flow counts certify the residual. See Ceilings.md for the two inequalities. Points may coincide at display resolution.</p>');
 set('cert',table(['Height','v','Up flow'],q.v.map((x,i)=>[i+1,x,q.flow[i]||0])))
}
pos('prices',x=>{put('K',Math.max(2,Math.round(32*x)));limits()});on('K',limits);limits();
function contact(){
 let q=M.precision.find(x=>x.E===n('E')&&x.L===n('budget')),z=q.states,w=q.word.repeat(2),hist=new Map();
 z.forEach((i,j)=>{let k=(i>>1)+' '+w[j];if(!hist.has(k))hist.set(k,[0,0]);hist.get(k)[i%2]++});
 set('coverage','<p><b>Minimum total variation '+q.tv+'</b> on '+z.length+' visits. Every directed base contact below has the same number of positive and negative visits. Exact uniformity would require each sign count to equal '+q.L+'/'+q.E+'.</p>');
 set('contacts',table(['Grade · actor','Positive','Negative','Per-sign frequency'],[...hist.entries()].sort().map(([k,[x,y]])=>[k,x,y,x+'/'+z.length])));
 set('fulltour',table(['Index','State','Actor','Next'],z.map((x,i)=>[i,state(x),w[i],state(z[(i+1)%z.length])])))
}
function budgets(){opts('budget',M.precision.filter(x=>x.E===n('E')).map(x=>[x.L,x.L]));contact()}
on('E',budgets);on('budget',contact);budgets();
set('src','The chronological panel is extracted from marked/packet.csv. On each active name take the low bits of raw rank at lags 0, 4, 2, 8, 6, 10 (least significant first). The four-slide answer multiplies sign taps 0, 1, 4 and 5. The generator checks each of the 4,382 data rows. Other tabs use the distinct guarded action on 20 signed states.');
function inspect(){let j=n('rid');if(!v('rid')||!$('rid').validity.valid){set('raw','Choose a record from 1 through 4382.');$('inspect').disabled=true;return}raw('raw',j);$('inspect').disabled=j<=286}
on('rid',inspect);click('inspect',()=>{let row=rows[n('rid')];if(row?.[5]){put('name',row[0]);pick(+row[5]);tab('lap')}});inspect();
set('files',table(['Download','SHA-256'],Object.entries(source).map(([k,[sha,s]])=>['<a download="'+k.split('/').at(-1)+'" href="data:application/octet-stream;base64,'+s+'">'+k+'</a>','<code>'+sha+'</code>'])));
init();

const G=get('gauge'),bins=range(13).map(j=>G.bad.flatMap((w,i)=>w.length===j?[i]:[]));
opts('ng',bins.flatMap((z,i)=>z.length?[[i,i+' · '+z.length+' masks']]:[]));
function gauge(z){
 const nbad=G.bad[z].length,g=axes([0,2,4,6,8,10,12],[0,100,200,300]),v=i=>sign(z>>i);
 put('ng',nbad);opts('mask',bins[nbad].map(t=>[t,t]));put('mask',z);
 set('hist',svg(g.s+text(55,19,'Sign conventions','start')+bins.map((b,j)=>b.length?'<rect x="'+(g.x(j)-12)+'" width="24" y="'+g.y(b.length)+'" height="'+(g.y(0)-g.y(b.length))+'" fill="'+(j===nbad?rust:teal)+'"/>'+text(g.x(j),g.y(b.length)-5,b.length):'').join('')+text(248,255,'Failing links')));
 set('flips',range(10).map(i=>'<button>'+state(2*i).slice(0,-1)+(v(i)>0?'+':'−')+'</button>').join(''));
 [...$('flips').children].forEach((b,i)=>b.onclick=()=>gauge(z^(1<<i)));
 set('tests',table(['Link','Actor twice','Installed path','First','Second','Charge'],G.edges.map(([i,j,a,b],k)=>{
 const x=v(i),y=sign(b)*v(j);return [k,a+a,[2*i,2*j+b,2*i].join(' → '),pm(x),pm(y),x===y?'<strong>'+pm(x+y)+'</strong>':'0']})));
 set('bad','<b>'+nbad+' of 12 links fail.</b> Each is an exact obstruction. The minimum is two. If the reader could ignore the sign, star membership would alternate on all hits.')
}
pos('hist',x=>{let j=Math.round(x*12);if(bins[j].length)gauge(bins[j][0])});$('hist').style.cursor='pointer';
on('ng',()=>gauge(bins[n('ng')][0]));on('mask',()=>gauge(n('mask')));click('best',()=>gauge(bins[2][0]));click('base',()=>gauge(0));
set('layers',table(['N','p','Background lower bound','Exact minimum','Links'],G.prices));gauge(0);
const HZ=get('horizon');
opts('kh',range(31).map(i=>[i+2,i+2]));opts('mh',range(64).map(i=>[i+1,i+1]));put('kh',4);put('mh',11);
function prefix(){
 let k=n('kh'),m=n('mh'),v=HZ[k-2],a=axes([0,8,16,24,32,40,48,56,64],[0,.5,1]),[r,x,y,u,t]=v[m-1];
 set('prefix',svg(a.s+line(a.x(m),17,a.x(m),212,rust)+v.map((q,i)=>{
  let X=a.x(i+1),Y=a.y(rat(q[3])),Z=a.y(Math.log2(rat(q[4]))/(i+1));
  return dot(X,Z,teal,2.8)+line(X-2.6,Y,X+2.6,Y,blue,1.4)+line(X,Y-2.6,X,Y+2.6,blue,1.4)
 }).join('')+text(245,252,'Events M')));
 set('prefixCase','<p>Use '+r+' forward moves, then '+(m-r)+' alternating moves. Each step earns one credit.</p><p>U = '+u+' &nbsp; C ≈ '+(Math.log2(rat(t))/m).toFixed(5)+' bits</p>');
 set('pretable',table(['Label','Positive','Negative'],[['Chain',r,0],['Alternating',x,y]]));
 set('exactC','2<sup>MC</sup> = <code>'+t+'</code>. Divide the binary logarithm by '+m+' to recover C in bits per event.')
}
on('kh mh',prefix);pos('prefix',f=>{put('mh',Math.max(1,Math.round(f*64)));prefix()});$('prefix').style.cursor='pointer';prefix();
const FL=get('flow');
opts('published',[['six','Signed cut six'],['rim','Rim direction'],['scalar','Constant'],['join','Intersection'],['undo','Reversible prefix'],['boundary','Crossed scalar boundary']]);
function loadedge(i,length){pick((i+length-1)%512);put('to',i);edge();$('edge').scrollIntoView({block:'center'})}
function flowbox(){
 const z=FL.cases[v('mode')];$('flowbox').hidden=!z;
 set('occ',z?'Keep the 512 original sites, their charges and all original edges. Include every compatible extra edge as a mathematical test. These jumps require separate permission.':'The lap fails, so no extension keeps it and meets the demand.');
 if(!z)return;
 let k=v('published'),[r,w]=z.views[k];
 set('ranks',metrics([['Phase frequencies',z.freedom],['Label frequencies',r[0]],['Signed totals',r[1]],['Joint frequencies',r[2]]]));
 set('proof',w?'<div class="bad">A compatible return fails the public test. Start at '+w[0]+', count '+w[1]+' consecutive departures and jump back. Label '+w[2]+' has sign excess '+pm(w[3])+'.</div>':'<div class="good">Every compatible closed walk is fair in every visited public label. This concerns the conditional sign. See the label dimension above for the freedom in stocks.</div>');
 $('loadedge').hidden=!w;if(w)click('loadedge',()=>loadedge(w[0],w[1]));
 let l=k==='boundary'?FL.boundary:A[k].F;
 set('basis',z.basis.length?table(['Start','Length','Nonzero label excesses'],z.basis.map(([i,j])=>{
   let x=new Map();for(let p=i;p<j;p++)x.set(l[p],(x.get(l[p])||0)+D.S[p]);
   return ['<button>'+i+'</button>',j-i,[...x].filter(t=>t[1]).map(([k,s])=>'Label '+k+'  '+pm(s)).join(' · ')||'All zero']
 })):'Only the lap is needed. There are no repeated heights.');
 $('basis').querySelectorAll('button').forEach((b,u)=>b.onclick=()=>{let [i,j]=z.basis[u];loadedge(i,j-i)})
}
const borders=[...new Set(FL.boundary)].sort((a,b)=>a-b),bt=b=>I.filter(j=>FL.boundary[j]===b);
set('border',table(['Lower height','Up','Down','Cut labels'],borders.map(t=>{
 let a=bt(t),p=a.filter(j=>D.S[j]>0).length;return ['<button>'+t+'</button>',p,a.length-p,new Set(a.map(j=>A.six.F[j])).size]
})));
$('border').querySelectorAll('button').forEach((b,i)=>b.onclick=()=>{
 tokens('borderph',bt(borders[i]),j=>{pick(j);$('track').scrollIntoView({block:'center'})});$('borderph').scrollIntoView({block:'center'})});
on('published',flowbox);on('mode',()=>{init();flowbox()});flowbox();
