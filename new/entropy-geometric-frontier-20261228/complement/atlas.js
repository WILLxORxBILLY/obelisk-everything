"use strict";
const $=id=>document.getElementById(id), v=id=>$(id).value, n=id=>+v(id), set=(id,s)=>$(id).innerHTML=s, put=(id,s)=>$(id).value=s;
const on=(ids,f)=>ids.split(' ').forEach(id=>$(id).oninput=f), click=(id,f)=>$(id).onclick=f, range=m=>Array.from({length:m},(_,i)=>i), sum=a=>a.reduce((x,y)=>x+y,0), eq=(x,y)=>String(x)===String(y),rat=q=>String(q).split('/').map(Number).reduce((a,b)=>a/b), fmt=x=>x.toLocaleString('en-US'), pm=x=>x>=0?'+'+x:'−'+(-x),sign=i=>i%2?-1:1;
const read=k=>new TextDecoder().decode(Uint8Array.from(atob(source[k][1]),c=>c.charCodeAt(0))),get=k=>JSON.parse(read(k+'.json')), D=get('../margins/panel').samples,T=get('transport/transport'),M=get('transport/spans'),G=get('grid'),B=get('contacts'),A=get('source/three'),rows=read('../marked/packet.csv').trim().split(/\r?\n/).map(x=>x.split(',')),I=range(512);
const opt=(k,s)=>'<option value="'+k+'">'+s+'</option>', opts=(id,entries)=>set(id,entries.map(x=>opt(...x)).join('')), metrics=a=>a.map(([s,t])=>'<div>'+s+'<b>'+t+'</b></div>').join(''),table=(head,a,hot=-1)=>'<table><thead><tr>'+head.map(x=>'<th>'+x+'</th>').join('')+'</tr></thead><tbody>'+a.map((r,i)=>'<tr class="'+(i==hot?'sel':'')+'">'+r.map(c=>'<td>'+c+'</td>').join('')+'</tr>').join('')+'</tbody></table>';
const names={region:'Return',walks:'Shift histories',terms:'Construction',support:'Contact support',packet:'F09 & balances',listener:'Sixth call',evidence:'Plates & sources'};
set('tabs',Object.keys(names).map(k=>'<button data-tab="'+k+'">'+names[k]+'</button>').join(''));
function tab(k,scroll=true){for(let b of $('tabs').children){let t=b.dataset.tab;b.setAttribute('aria-current',String(k===t));$(t).hidden=k!==t}if(scroll)$('tabs').scrollIntoView()}
for(let b of $('tabs').children)b.onclick=()=>tab(b.dataset.tab);tab('region',false);
const steel='#48616a',teal='#007368',rust='#ae4026',blue='#345eac',ink='#142e41',grey='#d3dde2';
const svg=(s,w=480,h=264)=>'<svg viewBox="0 0 '+w+' '+h+'" xmlns="http://www.w3.org/2000/svg">'+s+'</svg>',line=(x,y,X,Y,c=ink,l=1)=>'<line x1="'+x+'" y1="'+y+'" x2="'+X+'" y2="'+Y+'" stroke="'+c+'" stroke-width="'+l+'"/>',dot=(x,y,c=teal,r=4)=>'<circle cx="'+x+'" cy="'+y+'" fill="'+c+'" r="'+r+'"/>',text=(x,y,s,a='middle')=>'<text x="'+x+'" y="'+y+'" text-anchor="'+a+'">'+s+'</text>',path=(points,c=teal,l=2)=>'<polyline fill="none" stroke="'+c+'" stroke-width="'+l+'" points="'+points.join(' ')+'"/>';
function axes(xs,ys,w=480,y0=22,y1=207){
 const x=i=>55+(w-80)*(i-xs[0])/(xs.at(-1)-xs[0]),y=j=>y1-(y1-y0)*(j-ys[0])/(ys.at(-1)-ys[0]);
 return {x,y,s:ys.map(j=>line(55,y(j),w-25,y(j),j===0?steel:grey)+text(45,y(j)+5,j,'end')).join('')+xs.map(i=>text(x(i),y1+21,i)).join('')};
}
const pos=(id,f)=>click(id,e=>{const r=$(id).querySelector('svg').getBoundingClientRect(),w=$(id).querySelector('svg').viewBox.baseVal.width;f(Math.max(0,Math.min(1,((e.clientX-r.left)*w/r.width-55)/(w-80))))});
const cap=(id,m)=>Math.min(m,Math.max(0,Math.floor(n(id)||0))),btn=x=>'<button>'+x+'</button>',bind=(id,fn)=>$(id).querySelectorAll('button').forEach((b,i)=>b.onclick=()=>fn(i)), par=x=>x?((x&1)^par(x>>1)):0,
 decode=e=>{let Q=par(e&5)+2*(e>>5),R=par(e&17)+2*par(e&34),S=sign(par(e&45));return {Q,R,S,joint:Q+4*R}};
const wrap=(ok,s)=>'<div class="'+(ok?'good':'bad')+'">'+s+'</div>',ring=(x,y,r,c=ink,l=1.8)=>'<circle cx="'+x+'" cy="'+y+'" r="'+r+'" stroke="'+c+'" stroke-width="'+l+'" fill="none"/>', approx=a=>'≈ '+a.toFixed(5),mid=a=>sum(a)/33554432;
const ticks=[0,.25,.5,.75,1],sq=()=>axes(ticks,ticks,400,18,338), bottom=s=>text(215,389,s), near=(id,f)=>click(id,e=>{let u=$(id).querySelector('svg'),r=u.getBoundingClientRect(),a=u.viewBox.baseVal.width/r.width;f(((e.clientX-r.left)*a-55)/320,(338-(e.clientY-r.top)*a)/320)});
function region(){
 let g=G[v('chart')],j=n('tt'),i=n('rr'),[l,h]=g.samples[j][i-1],{x,y,s}=sq();
 set('rval',i+'/64');set('tval',j+'/32');
 for(let [row,arr] of g.samples.entries())for(let [q,[b]] of arr.entries())s+=dot(x((q+1)/64),y(row/32),[teal,blue,rust][b],2);
 s+=ring(x(i/64),y(j/32),6)+text(13,22,'t')+bottom('Target radius r');
 set('map',svg(s,400,400));
 set('budget',wrap(l<2,['Two unit sides suffice.','One preparatory product per side suffices. Unit sides fail.','No pair of sides can work, at any generation level.'][l])+
 (j?'':wrap(false,'Disk extension only. Zero depth fails the original positive runtime.'))+
 '<div class="metrics">'+metrics([['Depth d',i*j+'/2048'],['Exterior square r² − d²',i*i*(1024-j*j)+'/4194304'],['Both sides strictly below d?',h?'Yes':'No'],['Minimum r, this slope',approx(mid(g.threshold[j]))]])+'</div>'+
 '<p>With <b>one</b> occurrence of B, two further products suffice throughout. On the cone one suffices.</p>');
 set('bounds','Threshold r₀ ∈ ['+g.threshold[j].join(', ')+'] / 2²⁴. Compare r ≥ r₀. With t = d/r and c = 2t/(1 + √(1 + 8t²)), r₀ = 1/[2k³√(1 − c²)(1 + tc)]. The depth-limited version uses the clipped optimum in Depth.md.');
}
on('chart rr tt',region);click('disk',()=>{put('tt',0);region()});
near('map',(x,y)=>{put('rr',Math.round(x*64));put('tt',Math.round(y*32));region()});region();
function plane(limit){
 let {s,x,y}=axes([-limit,0,limit],[-limit,0,limit],400,18,338);
 return {x,y,s:s+ring(x(0),y(0),160/limit,steel,1)+text(13,22,'z')+bottom('x')};
}
const input={D:'AB',X:'DB',L:'AX',H:'XC',return:'LH',illegalBC:'BC'};
opts('term',Object.entries(input).map(([k,a])=>[k,k+' = K('+a[0]+','+a[1]+')']));put('term','return');
function terms(){
 let t=A[v('kind')],k=v('term'),names=[...input[k],k],L=k==='illegalBC'?Math.ceil(Math.sqrt(mid(t[k].r2))):1,{x,y,s}=plane(L);
 for(let [i,p] of names.entries()){
  let r=t[p],u=x(mid(r.x)),b=y(mid(r.z));
  s+=i===2?ring(u,b,7,r.legal?ink:rust,2):dot(u,b,[teal,blue][i],5)+text(u+(u>315?-10:10),b+(b>280?-9:16),p);
 }
 set('circle',svg(s,400,400));
 set('recipe',wrap(t[k].legal,(t[k].legal?'Positive and capped':'Rejected at the wall')+' · r² '+approx(mid(t[k].r2)))+'<div class="scroll">'+table(['Term','d','x','z','r²'],names.map(n=>[n,...['d','x','z','r2'].map(f=>mid(t[n][f]).toFixed(4))]))+'</div><p>Table rounded to four places. Result intervals in units of 2⁻²⁴</p>'+table(['Value','Lower','Upper'],['d','x','z','r2'].map(a=>[a,...t[k][a]]))+'<p>K(L,H) = X exactly. Reversing the final order gives −X, outside the positive cap.</p>');
}
on('term kind',terms);terms();
const frac=x=>{let [a,b='1']=x.split('/').map(BigInt);return Number(a*1000000000000000n/BigInt(b))/1e15};
function contacts(){
 let b=B[v('bank')],i=n('src'),a=b.edges.filter(r=>r[0]===i),e=a[n('edge')],{s,x,y}=plane(1);
 let p=b.points.map(([u,v])=>[x(frac(u)),y(frac(v))]);
 for(let [u,j,l]of a)s+=line(...p[u],...p[j],j===e[1]?blue:grey,j===e[1]?2.5:1);
 p.forEach(([u,w],j)=>{let f=a.find(r=>r[1]===j);s+=dot(u,w,f?f[2]?teal:rust:steel,f?5:2.8)});
 set('rimMap',svg(s+ring(...p[i],6),400,400));
 set('summary',metrics([['Local contacts',b.edges.length],['Surviving contacts',sum(b.edges.map(e=>e[2]))],['Permutations',b.orders.length],['Outgoing at i',a.length]]));
 if(!e){set('contact',wrap(false,'This position has no positive contact within the cap.'));set('exact','(x,z) = '+b.points[i].join(', '));return}
 let [,j,l,h,d,u,w,r]=e,f=b.triples.filter(t=>t[1]===i&&t[2]===j);
 set('contact',wrap(l,i+' → '+j+(l?' belongs to a matching.':' cannot serve a balanced permutation.'))+
 '<div class="metrics">'+metrics([['Depth d',approx(frac(d))],['Radius²',approx(frac(r))],['High · 1 − d ≥ ½',h?'Yes':'No']])+'</div>'+
 (f.length?'<p>Gain when followed within the same permutation</p>'+table(['Triple','Gain'],f.map(t=>[t.slice(1,4).join(' → '),approx(frac(t[4]))]))+'<p>Every gain is strictly below one. Each unit contact already fits before scaling.</p>':'<p>No consecutive triple in a full permutation. Local permission alone remains.</p>'));
 set('exact',[['Source x, z',b.points[i]],['Destination x, z',b.points[j]],['K · d, x, z, r²',e.slice(4)],['Gain',f.map(t=>t[4])]].map(([k,w])=>'<h3>'+k+'</h3>'+w.map(a=>'<p><code>'+a+'</code></p>').join('')).join(''));
}
function destinations(){let a=B[v('bank')].edges.filter(e=>e[0]===n('src'));opts('edge',a.length?a.map(([i,j],k)=>[k,i+' → '+j]):[['','None']]);contacts()}
function bank(){opts('src',range(n('bank')).map(i=>[i,i]));destinations()}
on('bank',bank);on('src',destinations);on('edge',contacts);bank();
near('rimMap',(x,y)=>{let dist=B[v('bank')].points.map(([u,w])=>Math.hypot(frac(u)-2*x+1,frac(w)-2*y+1));put('src',dist.indexOf(Math.min(...dist)));destinations()});
const rowID=(q,a)=>287+512*(a-286)+T.models.archive.phase[q], nums=(a,b)=>[(a+b)/2,(a-b)/2];
opts('addr',range(8).map(i=>[286+i,286+i]));
function packet(cell=0){
 let k=v('model'),r=v('rec'),f=D[k],b=f[r],j=b.stock.length,pt=b.stock.map((a,i)=>nums(a,b.net[i])),h=b.net.every(x=>!x);
 let c=b.C[0]===b.C[1]?b.C[0]:'['+b.C.join(', ')+']';
 set('balance',metrics([['Active defect Ū',b.U],['Active C̄ · bits',c],['Depth d',b.depth],['Radius²',b.r2]]));
 let g=axes([0,j-1],[0,32,64,96,128],420,20,213),x=i=>55+340*(i+.5)/j,w=340/j*.36;
 let s=g.s.split('<text x="55" y="234"')[0]+range(j).map(i=>text(x(i),233,i)).join('')+text(58,255,'Green +    /    Orange −    ·    cell index','start');
 for(let [i,t] of pt.entries())for(let [p,h]of t.entries())
 s+='<rect x="'+(x(i)+(p-1)*w)+'" y="'+g.y(h)+'" width="'+(w-1)+'" height="'+(213-g.y(h))+'" fill="'+(p?rust:teal)+'"/>';
 set('bars',svg(s,420,265));
 set('charges',table(['Cell','Count +','Count −','Charge','1 − m²'],pt.map(([u,w],i)=>[btn(i),u,w,pm(u-w),4*u*w+'/'+(u+w)**2]),cell));
 bind('charges',i=>packet(i));
 let {s:out,x:X,y:Y}=sq(),d=rat(b.depth),a=Math.sqrt(rat(b.r2)),fold=Math.sqrt(4*rat(b.U)/147);
 out+=line(X(0),Y(0),X(1),Y(1),ink,1.4)+line(X(1),Y(0),X(1),Y(1),steel)+path(range(301).map(i=>[X(i/300),Y((i/300)*Math.sqrt(1-3*(i/300)**2/64))]),teal)+
 line(X(0),Y(0),X(fold),Y(0),blue,5)+dot(X(Math.SQRT1_2),Y(0),blue,5)+text(X(.7),Y(.06),'r² = ½')+dot(X(a),Y(d),rust,5)+text(13,22,'d')+bottom('Radius r');
 set('meridian',svg(out,400,400));
 set('crossing',wrap(b.r2==='16/21','Counted first shell · '+(b.r2==='16/21'?'exact crossing':'off the crossing')+'. '+(h?'Each active cell is fair.':'Active charge remains.'))+
 '<p class="note">Orange point on the original scale. Black cone d = r, green counted shell, wall r = 1. Their separation can be subpixel. Exact fractions above decide equality. The blue segment has folded length √U. The blue point is the continuous spectral plus conditional maximum in the extended disk, requiring constant |m| = 1/√2.</p>');
 let ids=I.filter(q=>decode(f.history[T.models[k].phase[q]])[r]===cell);
 set('group','Cell '+cell+'  /  '+ids.length+' ranks  /  outline denotes different sixth call');
 set('ranks',ids.map(i=>'<button class="'+(T.changes.includes(i)?'pick':'')+'">'+i+'</button>').join(''));
 bind('ranks',i=>{put('rank',ids[i]);listen();tab('listener')});
}
on('model rec addr',()=>packet());packet();
function raw(){
 let i=Math.max(1,cap('raw',4382)),r=rows[i];
 set('original','<div class="scroll">'+table(rows[0],[r])+'</div>'+(i>286?btn('Use this rank and name'):wrap(true,'Inactive name · retained as one row of weight 512.')));
 bind('original',()=>{put('rank',r[1]);put('addr',r[0]);listen();packet()});
}
function listen(){
 let q=n('rank'),b=par(q&261),f=T.models,ok=f.archive.g[q]===f.fourSteps.g[q];
 set('qval',q);set('call','<h3>Public rank '+q+' · q₀ ⊕ q₂ ⊕ q₈ = '+b+'</h3><div class="scroll">'+table(['Order','Phase','Phase parity','J₉','J₁₀','Sixth bit','Actor','Q','R','Sign'],Object.entries(f).map(([k,m])=>{let p=m.phase[q],d=decode(D[k].history[p]);return [k,p,p%2,m.J9[q],m.J10[q],m.g[q],m.g[q]?'B':'D',d.Q,d.R,pm(d.S)]}))+'</div>'+wrap(ok,'Sixth call '+(ok?'agrees':'differs')+'. Phase parity fixes the internal comparisons. The public parity above XOR J₁₀ fixes the call. The original CSV below follows the archive only.'));
 put('raw',rowID(q,n('addr')));raw()
}
function memories(){
 let m=M[v('probe')],a=m.subspaces;
 set('memory','<div class="metrics">'+metrics([['Reachable columns',Object.keys(m.reachable).length],['Retainable spans',a.length]])+'</div><p>Distinct answer rows by probe allowance</p>'+table(['Turns before a single gain','Classes'],m.depth.map((t,i)=>[i,t]))+table(['Maximum subset size','Classes'],m.subset.map((t,i)=>[i+1,t])));
 set('spans',table(['Index','Dimension','Elements'],a.map((w,i)=>[i,Math.log2(w.length),w.join(' ')])));
}
on('probe',memories);on('rank',listen);on('raw',raw);on('addr',()=>{listen();packet()});set('diff',T.changes.map(btn).join(''));bind('diff',i=>{put('rank',T.changes[i]);listen()});listen();memories();
set('files',table(['Download','SHA-256'],Object.entries(source).map(([k,[sha,s]])=>['<a download="'+k.split('/').at(-1)+'" href="data:application/octet-stream;base64,'+s+'">'+k+'</a>','<code>'+sha+'</code>'])));
const J=get('joins');
function walks(){
 let m=n('dur'),u=m===104?J.short:J,seq=m===104?u.rows:u.runs[2].rows,h=n('pos'),H=(h+13)%52;
 $('clock').max=m-1;
 let j=n('clock'),[site,a,b]=seq[j],i=(site+h)%52;
 let gain=(s,r)=>J.gains[(s[0]+r)%52][2*(s[1]-1)+s[2]-1];
 let {s,x,y}=axes([0,m/4,m/2,m*3/4,m-1],ticks,430,19,242);
 s+=line(x(j),19,x(j),242,ink)+text(230,290,'Visit index');
 seq.forEach((r,t)=>{let X=x(t),Y=y(frac(gain(r,H)));s+=dot(X,y(frac(gain(r,h))),teal,2.6)+line(X-2,Y-2,X+2,Y+2,rust,1.4)+line(X-2,Y+2,X+2,Y-2,rust,1.4)});
 set('trace',svg(s,430,300));
 set('posval',h);set('clockval',j);
 set('traceinfo',metrics([['Current mean',approx(frac(u.means[h]))],['Mean at +13',approx(frac(u.means[H]))],['Pairs per type',m/4],['H(next | site)',1],['H(next | site, last)',m===104?'0':'9/13']]));
 let top=J.runs[2].mean,low=J.runs[0].mean;
 let mark=r=>u.means[r]===top?'Upper':u.means[r]===low?'Lower':'Interior';
 set('step',wrap(true,'Offset '+h+' · '+mark(h)+'. Offset '+H+' · '+mark(H)+'.')+'<p>Arrive by '+a+' and depart by '+b+'. Same shift sequence in both placements.</p><div class="scroll">'+table(['Offset','Sites in order','Gain'],[h,H].map(r=>{let k=(site+r)%52;return [r,[(k+52-a)%52,k,(k+b)%52].join(' → '),approx(frac(gain(seq[j],r)))]}))+'</div><p>At site '+i+' the local contrast Δ '+approx(frac(J.delta[i]))+'. A weighted correlation over these sites determines the change in mean gain.</p>');
 set('joined',[['Gain at visit',gain(seq[j],h)],['Current mean',u.means[h]],['Upper',top],['Lower',low]].map(([k,v])=>'<h3>'+k+'</h3><p><code>'+v+'</code></p>').join(''));
 click('viewEdge',()=>{put('bank',52);bank();put('src',(i+52-a)%52);destinations();put('edge',B['52'].edges.filter(e=>e[0]===n('src')).findIndex(e=>e[1]===i));contacts();tab('support')});
}
on('dur pos clock',walks);click('move',()=>{put('pos',(n('pos')+13)%52);walks()});pos('trace',x=>{put('clock',Math.round(x*(n('dur')-1)));walks()});walks();
