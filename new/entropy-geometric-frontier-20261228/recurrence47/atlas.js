"use strict";
const $=id=>document.getElementById(id), v=id=>$(id).value, n=id=>+v(id), set=(id,s)=>$(id).innerHTML=s, put=(id,s)=>$(id).value=s;
const on=(ids,f)=>ids.split(' ').forEach(id=>$(id).oninput=f), click=(id,f)=>$(id).onclick=f, range=m=>Array.from({length:m},(_,i)=>i), sum=a=>a.reduce((x,y)=>x+y,0), eq=(x,y)=>String(x)===String(y),rat=q=>String(q).split('/').map(Number).reduce((a,b)=>a/b), fmt=x=>x.toLocaleString('en-US'), pm=x=>x>=0?'+'+x:'−'+(-x),sign=i=>i%2?-1:1;
const read=k=>new TextDecoder().decode(Uint8Array.from(atob(source[k][1]),c=>c.charCodeAt(0))),get=k=>JSON.parse(read(k+'.json')), D=get('path'),M=get('menu'),V=get('reach');
const opt=(k,s)=>'<option value="'+k+'">'+s+'</option>', opts=(id,entries)=>set(id,entries.map(x=>opt(...x)).join('')), metrics=a=>a.map(([s,t])=>'<div>'+s+'<b>'+t+'</b></div>').join(''),table=(head,a,hot=-1)=>'<table><thead><tr>'+head.map(x=>'<th>'+x+'</th>').join('')+'</tr></thead><tbody>'+a.map((r,i)=>'<tr class="'+(i==hot?'sel':'')+'">'+r.map(c=>'<td>'+c+'</td>').join('')+'</tr>').join('')+'</tbody></table>';
const names={orbit:'Orbit',process:'Gate lab',density:'Four directions',display:'Horizon',loss:'F09',six:'Six phases',evidence:'Plates & evidence'};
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
const app=x=>'≈ '+x.toFixed(6), num=q=>{let [a,b='1']=String(q).split('/');return Number(BigInt(a)*(1n<<53n)/BigInt(b))/2**53},scale=([x,y])=>Number(((1n<<BigInt(x))*(1n<<53n))/(21n**BigInt(y)))/2**53;
const w=16/21,B=Math.sqrt(w),b=8/21,L=Math.log(21/16),theta=-Math.log(8192/9261)/L,R=D.path.map(v=>B*scale(v)),A=D.alternative.map(v=>B*scale(v)),ga=['8/21','128/21','8','200/21'],letters=['P','Y','Z','Q','Q₁','Q₂'],cmap=[teal,blue,rust,'#875009'];
const notice=(a,s)=>'<div class="'+(a?'good':'bad')+'">'+s+'</div>',ring=(x,y,r,c=ink)=>'<circle cx="'+x+'" cy="'+y+'" r="'+r+'" stroke="'+c+'" stroke-width="2" fill="none"/>',arr=(t,f)=>range(t).map(f).join(''),ticks=[0,.25,.5,.75,1],box=(x=ticks,y=ticks)=>axes(x,y,400,20,340),label=(s,y=391)=>text(215,y,s),square=s=>svg(s,400,403);
function orbit(){
 let i=n('clock'),[x,y,g,h,m]=D.path[i],alt=$('other').checked;
 let a=alt?0:Math.min(Math.max(0,i-21),1493),len=alt?95:42,k=i%3;
 set('now',i);set('state',metrics([['Current radius',app(R[i])],['Band',['Top','Middle','Bottom'][k]],['Next factor',ga[g]],['Receipt bits through next',m]]));
 let q=axes(range(alt?6:7).map(j=>a+j*(alt?19:7)),ticks,480,22,246);
 let s=q.s;
 for(let j of range(3))s+='<rect x="55" y="'+q.y(b**j)+'" width="400" height="'+(q.y(w*b**j)-q.y(b**j))+'" fill="#00695d" opacity=".10"/>';
 s+=path(range(len+1).map(t=>[q.x(t+a),q.y(R[t+a])]),teal,1.6);
 if(alt)s+=path(A.map((u,t)=>[q.x(t),q.y(u)]),rust,1.4);
 else s+=arr(len+1,t=>dot(q.x(t+a),q.y(R[t+a]),teal,2.6));
 if(i>=a&&i<=a+len)s+=ring(q.x(i),q.y(R[i]),6);
 set('curve',svg(s+text(255,292,'Completed returns'+(alt?'   /   orange shows the alternative':'')),480,302));
 pos('curve',t=>{put('clock',Math.round(a+t*len));orbit()});
 let z=axes(ticks,ticks,480,22,246),pp=R.slice(0,i+1).sort((a,b)=>a-b);
 let cdf=r=>sum(range(3).map(j=>Math.min(1,Math.max(0,Math.log(r/(b**j*w))/L))))/3;
 s=z.s+path(range(601).map(h=>[z.x(h/600),z.y(cdf(h/600))]),teal,3)+path([[55,246],...pp.flatMap((u,j)=>[[z.x(u),z.y(j/pp.length)],[z.x(u),z.y((j+1)/pp.length)]]),[455,22]],rust,1.4);
 set('cdf',svg(s+text(255,292,'Radius   /   vertical axis is the fraction at or below it'),480,302));
 set('exact','<p class="formula">X = (2<sup>'+x+'</sup> / 21<sup>'+y+'</sup>) B</p>Block index = '+x+' − 4 × '+y+' + '+k+' = '+Math.floor(i/3)+'. Larger expansions so far = '+h+'. The denominator takes '+(21n**BigInt(y)).toString(2).length+' bits before the coordinates of B are included.');
}
on('clock',()=>{$('other').checked=false;orbit()});on('other',()=>{if(n('clock')>95)put('clock',2);orbit()});for(let [k,t]of [['back',-1],['fwd',1]])click(k,()=>{put('clock',n('clock')+t);$('other').checked=false;orbit()});
let rows=M.rows.filter(e=>e[6]);
const mid=r=>{let [a,b,c]=r[4].map(num);return Math.sqrt((a+b+c)**2-3*(a*b+b*c+c*a))};
function gate(chosen){
 let i=n('which'),r=R[i],g=D.path[i][2],scl=scale(D.path[i]),has=g!==0,last=g===2,ok=$('safe').checked;
 let first=has?1:3,second=g===1?3:0;
 if(chosen===undefined)chosen=rows.findIndex(e=>e[0]===first&&e[1]===second);
 set('stepnum',i);
 let s=notice(has,'Try K(X,Y) · '+(has?'accepted':'refused')+' at radius '+app(r*Math.sqrt(292/21)));
 if(!has)s+=ok?notice(true,'Use K(X,Q), then P on the left. Gain 8/21.'):notice(false,'Input lost. The first fallback cannot run.');
 else{
 s+=notice(last,'Try K(P,H) · '+(last?'accepted, gain 8':'refused')+' at radius '+app(8*r));
 if(!last)s+=ok?notice(true,'Keep H and use K(Q,H). Gain 128/21.'):notice(false,'Intermediate lost. The second fallback cannot run.');
 }
 set('tree',s+'<p class="note">Counterfactual failures end this attempt. The displayed orbit always uses the preserved input.</p>');
 let q=box();s=q.s;
 ga.map(rat).forEach((u,j)=>{s+=line(q.x(0),q.y(0),q.x(Math.min(1,1/u)),q.y(Math.min(1,u)),cmap[j],2.4);if(r*u<=1)s+=j===g?dot(q.x(r),q.y(r*u),cmap[j],6):ring(q.x(r),q.y(r*u),5,cmap[j]);s+=text(229,56+25*j,'× '+ga[j],'start')+line(200,51+25*j,220,51+25*j,cmap[j],3)});
 set('menuGraph',square(s+label('Current radius  →  output radius on y')));
 let tableRows=rows.map(([u,v,h,f,m,o,k,t,j],idx)=>['<button>'+idx+'</button>',letters[u],letters[v],h?'R':'L',j,app(mid(rows[idx])*scl),app(r*rat(j)),r*rat(j)<=1?'Yes':'No',j===ga[g]?'Yes':'No']);
 set('scripts',table(['Inspect','First','Final','Position','Gain','Mid r','End r','Fits','Sustains'],tableRows,chosen));
 $('scripts').querySelectorAll('button').forEach((v,j)=>v.onclick=()=>gate(j));
 let [u,v,h,f,m,o,k,t,j]=rows[chosen],expr=h?'K(X,'+letters[u]+')':'K('+letters[u]+',X)',end=f?'K('+letters[v]+',H)':'K(H,'+letters[v]+')';
 set('script','<p class="formula">H = '+expr+' &nbsp; · &nbsp; '+end+' = ('+j+') X</p><p>At X = sB, the exact intermediate H = s('+m.join(', ')+'). This script belongs to a class of '+rows.filter(t=>t[8]===j).length+' with the same gain.</p>');
}
on('which safe',()=>gate());
for(let [key,g] of [['start',0],['short',1],['long',2]])click(key,()=>{put('which',D.path.findIndex(e=>e[2]===g));gate()});
click('inspect',()=>{put('which',v('clock'));gate();tab('process')});click('see',()=>{put('clock',v('which'));$('other').checked=false;orbit();tab('orbit')});
const cart=q=>{let [a,b,c]=q;return [a+b+c,a-(b+c)/2,Math.sqrt(3)*(c-b)/2]},coordinates=x=>cart(x.map(num));
const sample=V.samples.map(t=>coordinates(t[1]).slice(1)),foot=(d,x,z)=>[Math.hypot(x,z),1-d],join=V.targets.map(([x,p,r])=>[foot(...cart(x.slice(0,3).map(t=>t/x[3]))),foot(...coordinates(r))]);
function points(){
 let j=v('mode')==='join',t=j?V.targets:V.samples;
 $('pt').max=t.length-1;let i=n('pt'),q=j?box():box([-1,-.5,0,.5,1],[-1,-.5,0,.5,1]),s=q.s;
 let at=([x,y])=>[q.x(x),q.y(y)],pts=j?join.map(e=>e[1]):sample;
 if(!j){
  s+=ring(q.x(0),q.y(0),160,grey);M.seeds.slice(0,4).forEach((r,u)=>{let [x,y]=at(coordinates(r).slice(1));s+=dot(x,y,rust,4)+text(x+(u===0?-13:13),y+(u===1?-7:8),letters[u])})
 }else{
 s+=line(55,20,375,340,steel,1.5)+line(375,20,375,340,steel,1.5);
 for(let a of join)s+=ring(...at(a[0]),7,blue);
 }
 s+=pts.map(e=>dot(...at(e),teal,j?4:2.5)).join('')+ring(...at(pts[i]),10);
 set('index',i);set('pttitle',j?'Cone meridian · radius and height':'Coefficient plane · x and z');
 set('ptlegend',j?'Blue rings give requested targets. Green dots are achieved outputs. Errors below are measured in the original triple.':'Each dot is an output in P’s tangent plane (d = x). Red inputs lie on the unit circle. A dense direction set can overlap at this resolution.');
 set('plane',square(s+label(j?'Radius   /   height 1 − d on y':'x   /   z on y')));
 click('plane',e=>{let r=$('plane').querySelector('svg').getBoundingClientRect(),u=400/r.width,d=pts.map(p=>{let [x,y]=at(p);return Math.hypot(x-u*(e.clientX-r.left),y-u*(e.clientY-r.top))});put('pt',d.indexOf(Math.min(...d)));points()});
 let v0=t[i],raw=v0[j?2:1],programs=j?v0[1]:[v0[0]],total=sum(programs.map(([u,n,g,k])=>1+2*u+6*n+2*g+ +(k>0)))+ +j;
 set('word','<p>Actual (d, x, z) ≈ ('+coordinates(raw).map(x=>x.toFixed(6)).join(', ')+')</p>'+(j?'<p>Target in signed coordinates ('+v0[0].slice(0,3).join(', ')+') / '+v0[0][3]+'<br>Distance '+app(Math.sqrt(num(v0[3])))+'</p>':'')+'<div class="scroll">'+table(['Shrink','Six-gate words','Grow','Transfer'],programs.map(a=>[...a.slice(0,3),['None','Y','Z'][a[3]]]))+'</div><p><b>'+fmt(total)+' ordered products</b> including the starting B for each branch.</p><p class="note">Shrink by 8/21 per pair, then repeat Y Z Q Y Z P. Grow by 8 per pair. Transfer once if indicated. Choose the order giving positive depth at every gate.'+(j?' Join both results once.':'')+'</p>');
 set('digits',raw.map(x=>'<p><code>'+x+'</code></p>').join('')+(j?'<p>Squared distance</p><code>'+v0[3]+'</code>':''));
}
on('mode',()=>{put('pt',0);points()});on('pt',points);
function horizon(){
 let h=n('h'),[p,q,r,s]=D.gaps[h-1],num=p+r,k=q+s;
 $('res').max=k-1;
 let j=n('res'),z=axes([0,128,256,384,512],[0,256,512,768,1024],480,22,252);
 set('hnum',h);set('rnum',j);
 set('price',metrics([['Allowed words',h+1],['Minimum states',k],['States to add',num],['Position bits',Math.ceil(Math.log2(k))]]));
 let pathpts=D.gaps.flatMap(([p,q,r,s],i)=>[[z.x(i+1),z.y(q+s)],[z.x(Math.min(512,i+2)),z.y(q+s)]]);
 set('bound',svg(z.s+line(z.x(1),z.y(2),z.x(512),z.y(513),steel)+line(z.x(1),z.y(2),z.x(512),z.y(1024),steel)+path(pathpts,teal)+dot(z.x(h),z.y(k),rust,5)+text(250,297,'Horizon   /   states on y'),480,308));
 pos('bound',k=>{put('h',Math.round(k*512));horizon()});
 let caps=range(h).map(t=>(j+t*num)%k+num>=k);
 set('perm','<p>Adjacent fractions '+p+'/'+q+' and '+r+'/'+s+' bound the frequency. The display adds '+num+' modulo '+k+'. A wrap shows C, otherwise A.</p><p>A means × 128/21 and C means × 8 after two contractions.</p><div class="raw"><code>'+caps.map(a=>a?'C':'A').join('')+'</code></div><p>Wraps in this display window · '+caps.filter(Boolean).length+'</p>');
}
on('h res',horizon);
const g=t=>{let u=(1+Math.max(-1,Math.min(1,t)))/2;return u===0||u===1?0:-u*Math.log2(u)-(1-u)*Math.log2(1-u)},d=Math.abs(1-2*theta),eta=.125,star=(d*d+eta)/(1+eta);
function entropy(){
 let p=n('p'),u=4*p*(1-p)*eta,c=eta*g(2*p-1),r2=d*d+u;
 set('bias',app(p));set('lossinfo',metrics([['Action U',app(u)],['Action r²',app(r2)],['Conditional · bits',app(c)],['Spectral + conditional · bits',app(g(Math.sqrt(r2))+c)]]));
 let t=[0,.025,.05,.075,.1,.125],q=box(t,t),a=range(321).map(i=>[q.x(i*eta/320),q.y(eta*g(Math.sqrt(1-i/320)))]);
 set('chart',square(q.s+'<polygon fill="#cde6e1" points="'+a.join(' ')+'"/>'+path(a,teal)+line(55,340,375,20,steel)+dot(q.x(u),q.y(c),rust,5)+label('U   /   conditional entropy on y')));
 let z=axes(ticks,[0,.5,1,1.5,2],420,24,250);
 let plot=(b,e,col)=>path(range(401).map(i=>[z.x(b*b+e*i/400),z.y(g(Math.sqrt(b*b+e*i/400))+e*g(Math.sqrt(1-i/400)))]),col,2.5);
 set('entropy',svg(z.s+plot(0,1,blue)+plot(d,eta,teal)+dot(z.x(.5),z.y(2*g(Math.SQRT1_2)),ink,4)+dot(z.x(r2),z.y(c+g(Math.sqrt(r2))),rust,5)+label('Squared radius   /   entropy sum in bits',294),420,303)+'<p>Attainable peak at r² '+app(star)+'. The marker gives your split. The full envelope assumes all limiting splits are available.</p>');
}
on('p',entropy);for(let [k,p]of [['cho',.5],['det',0],['opt',(1-Math.sqrt(star))/2]])click(k,()=>{put('p',p);entropy()});
orbit();gate();points();horizon();entropy();
set('files',table(['Download','SHA-256'],Object.entries(source).map(([k,[sha,s]])=>['<a download="'+k.split('/').at(-1)+'" href="data:application/octet-stream;base64,'+s+'">'+k+'</a>','<code>'+sha+'</code>'])));
const H=get('hex'),stockR=H.stock.map(t=>Math.hypot(...cart(t.map(rat)).slice(1))),hp=i=>(6-i%6)%6;
const hb=H.exponents.map((e,i)=>-Math.log2(stockR[hp(i)])-Number(e)*Math.log2(rat(H.g)));
opts('hy',range(6).map(i=>[i,'S'+i]));put('hy',2)
function hex(){
 let t=n('hx'),i=hp(t),j=n('hy'),row=H.pairs[6*i+j],e=H.exponents[t];
 let m=range(6).map(k=>[k,...range(6).map(l=>{let a=H.pairs[k*6+l];return '<span style="color:'+(a[4]<0?steel:teal)+';font-weight:'+(l===j?850:500)+'">'+(a[4]<0?'×':'S'+a[4])+'</span>'})]);
 set('pairtest','<div class="scroll">'+table(['i / j',...range(6)],m,i)+'</div><p class="note">× means refused. S gives the output phase. Each row has a different hit.</p>');
 set('facts',metrics([['Index',t],['Current phase','S'+i],['Grade index',i%3],['Sheet',i<3?0:1],['−log₂ radius · bits','≈ '+hb[t].toPrecision(4)]]));
 let out=row[4];set('hxgate',notice(out>=0,'S'+i+' times S'+j+' · '+(out>=0?'accepted at phase S'+out:row[2]==='0'?'refused at zero depth':rat(row[2])<0?'refused at negative depth':'refused inside the cone')));
 set('hxexact','Input = g<sup>e</sup> S'+i+' with g = '+H.g+' and e = '+e+'.<br>S'+i+' = ('+H.stock[i].join(', ')+').<br>Product with S'+j+' has d = ('+row[2]+') g<sup>e</sup> and r² = ('+row[3]+') g<sup>2e</sup>.');
 let z=axes([0,128,256,384,512],[0,16,32,48,64],455,34,248),y=r=>z.y(Math.log10(r));
 set('decades',svg(z.s+line(z.x(0),y(1.5),z.x(512),y(1.5),blue)+path(hb.map((v,k)=>[z.x(k),y(v)]))+dot(z.x(t),y(hb[t]),rust,5)+text(56,20,'log₁₀ (range in bits)','start')+text(234,299,'Chronological index'),455,310))
}
on('hx hy',hex);hex();
