'use strict';
const $=id=>document.getElementById(id),get=id=>+$(id).value,set=(id,t)=>$(id).innerHTML=t;
const green='#007468',ink='#143749',red='#b24226',blue='#457d9b',gold='#ce840a',pale='#d0dede';
function svg(id,W,H,s,alt){set(id,'<svg viewBox="0 0 '+W+' '+H+'" role="img" aria-label="'+alt+'">'+s+'</svg>')}
function rect(x,y,w,h,c,ex=''){return '<rect x="'+x+'" y="'+y+'" width="'+w+'" height="'+h+'" fill="'+c+'" '+ex+'/>'}
function txt(x,y,t,a='middle',cl=''){return '<text x="'+x+'" y="'+y+'" class="'+cl+'" text-anchor="'+a+'">'+t+'</text>'}
function line(x,y,a,b,c=pale,w=1,ex=''){return '<line x1="'+x+'" y1="'+y+'" x2="'+a+'" y2="'+b+'" stroke="'+c+'" stroke-width="'+w+'" '+ex+'/>'}
function dot(x,y,r,c,e=''){return '<circle cx="'+x+'" cy="'+y+'" r="'+r+'" fill="'+c+'" '+e+'/>'}
const seq=n=>Array.from({length:n},(_,i)=>i),val=s=>{let [a,b='1']=s.split('/');return Number(a)/Number(b)},fmt=x=>x===0?'0':x.toExponential(4);
const down=x=>x===0?'0':(Math.floor(x*10**(4-Math.floor(Math.log10(x)))-1e-6)*10**(Math.floor(Math.log10(x))-4)).toExponential(4);
const T=D.transport,F=D.force,opts=(id,l,i=0)=>{set(id,l.map((t,j)=>'<option value="'+j+'">'+t+'</option>').join(''));$(id).selectedIndex=i};
const on=(a,f)=>a.split(' ').forEach(id=>$(id).oninput=f);
function cap(q){let c=1;for(let j=0;j<=q;j++){if((c*2**(q-j))%256)return j;c=c*(q-j)/(j+1)}}
function state(q,r){
 if(q*r<256||r>q)return 0;
 if(r>cap(q))return 1;
 if(q<=25)return 2;
 return r>=20||q===32?3:4;
}
const names=['Volume or Schmidt','Exterior test','Negative certificate','Passes these tests','No verdict here'];
function grid(){
 let q=get('q'),r=get('r'),s='',c=['#ced4d7','#708697',red,green,'#f4d293'];
 for(let i=19;i<=32;i++){
 let x=44+36*(i-19);
 s+=txt(x+17,25,i);
 for(let j=8;j<=32;j++){
 let y=36+14*(32-j);
 if(i===19&&j%2===0)s+=txt(30,y+11,j,'end');
 s+=rect(x,y,34,12,c[state(i,j)],'data-pick="'+i+','+j+'"');
 if(q===i&&r===j)s+=rect(x-1,y-1,36,14,'none','stroke="#081c26" stroke-width="3" pointer-events="none"')+dot(x+17,y+6,3.7,'white','pointer-events="none"')
 }}
 names.forEach((l,i)=>{let x=[12,207,367,12,207][i],y=i<3?414:439;s+=rect(x,y-11,13,13,c[i])+txt(x+19,y,l,'start')});
 svg('grid',570,454,s,'Sent dimension versus retained dimension. The last fully excluded column is 25.');
 $('grid').querySelectorAll('[data-pick]').forEach(t=>t.onclick=()=>choose(...t.dataset.pick.split(',')));
 const h=state(q,r);set('pair','Q = '+q+'   ·   r = '+r+'   ·   Qr = '+q*r);
 set('status',names[h]);set('explain',['An isometry needs 256 joint levels. A single real product input limits actual retained rank to the message size.','At '+q+' sent levels the first failed exterior coefficient has index '+cap(q)+'. Actual rank cannot exceed that index.','Pad to 25 sent levels and 20 retained levels. All 233 squared comparisons would have to sum to a strictly negative value.',(q===32?'Use the square 32 × 8 table. ':'Use the 26 × 20 table. ')+'Unused levels may be padded. No actual encoder follows.','This cell survives the elementary filters. It is outside the padded positive tables displayed here.'][h])
}
function choose(q,r){$('q').value=q;$('r').value=r;grid()}
on('q r',grid);$('cut').onclick=()=>choose(25,20);$('pass').onclick=()=>choose(26,20);$('square').onclick=()=>choose(32,8);grid();
let rev=false;opts('which',T.map(d=>d.q+' × '+d.r),3);
function dual(){
 let h=T[get('which')],p=D['proof-'+h.q+'-'+h.r],u=Math.abs(val(p.cost)),v=val(p.tail)/u;
 let a=h.residual.map(([i,x])=>[i,Math.abs(val(x))/u]).sort((a,b)=>b[1]-a[1]);
 $('jj').max=a.length-1;let j=get('jj'),s=txt(76,20,'Absolute residual / unit','start','val'),X=i=>76+450*i/(a.length-1);
 let lo=Math.floor(Math.log10(a.at(-1)[1])),Y=t=>41+245*Math.log10(t)/lo;
 for(let i=0;i>=lo;i-=Math.ceil(-lo/5)){
 let y=Y(10**i);s+=txt(65,y+4,'10^'+i,'end','tiny')+line(76,y,526,y)}
 for(let i=0;i<a.length;i++){
 let x=X(i),y=Y(a[i][1]);s+=line(x,288,x,y,green,1.1);
 }
 s+=line(X(j),38,X(j),289,red,2)+dot(X(j),Y(a[j][1]),4,red);
 s+=txt(76,309,1,'start')+txt(300,309,'Rank by magnitude')+txt(526,309,a.length,'end');
 s+=rect(76,337,450,17,rev?gold:ink)+rect(76,337,450*v,17,red)+txt(76,378,'Residual charge   '+(100*v).toPrecision(5)+'%','start')+txt(526,378,'Unit   100%','end');
 svg('bars',560,393,s,'Ordered contributions of the residual, on a logarithmic scale.');
 set('term','<h2>'+(rev?'Reversal fails':'Strict exclusion')+'</h2><b>'+p.terms+' vectors · '+p.blocks+' blocks</b><p>Upper ratio &nbsp; '+((rev?1:-1)+v).toPrecision(9)+'</p>Address '+a[j][0]+' · charge '+fmt(a[j][1]));
 set('cost','Unit '+p.cost+'<br>Absolute residual '+p.tail);
}
$('rev').onclick=()=>{rev=!rev;dual()};on('which jj',dual);dual();
function cloud(big=false){
 let w=get('w'),a=D['blocks-'+$('table').value].filter(x=>+x[0][0]===w);
 $('idx').max=a.length-1;
 let top=Math.max(...a.map(t=>t[2]));if(big)$('idx').value=a.findIndex(t=>t[2]===top);
 let [k,n,r]=a[get('idx')],X=x=>54+435*Math.log2(x)/10,Y=y=>305-255*Math.log2(y+1)/7;
 let s=txt(54,21,'Rank + 1   /   log₂','start','val');
 for(let i=0;i<=7;i++)s+=line(54,Y(2**i-1),508,Y(2**i-1))+txt(41,Y(2**i-1)+4,2**i,'end');
 for(let i=0;i<=10;i+=2)s+=txt(X(2**i),329,2**i);
 s+=txt(275,357,'Full matrix order   /   log₂');
 for(let j=1;j<126;j++)s+=line(X(j),Y(j),X(j+1),Y(j+1),gold,1.6);
 let G=new Map();a.forEach(([k,n,r],i)=>{let z=n+','+r;G.set(z,[n,r,1+(G.get(z)?.[2]||0),i])});
 [...G.values()].forEach(([x,y,c,i])=>s+=dot(X(x),Y(y),1.6+Math.sqrt(c)*1.5,blue,'fill-opacity=".55" data-pick="'+i+'"'));
 s+=dot(X(n),Y(r),7,'none','stroke="'+red+'" stroke-width="2" pointer-events="none"');
 svg('cloud',543,370,s,'Exact rank and order of all blocks in one orientation');
 $('cloud').querySelectorAll('[data-pick]').forEach(t=>t.onclick=()=>{$('idx').value=t.dataset.pick;cloud()});
 set('block','<h2>'+k+' &nbsp;·&nbsp; rank '+r+' of '+n+'</h2><b>3,096 of 3,096 passed</b><p>'+a.length+' blocks here, including '+a.filter(t=>!t[2]).length+' zero blocks. The maximum rank here is '+top+'.</p>At this point &nbsp; '+G.get(n+','+r)[2]+' blocks');
 set('orientation','Degree ('+(4-w)+', '+w+') · '+['All four factors use the original tensor.','One factor uses the conjugate.','Two original and two conjugated factors.'][w]+' The four letters label families on A, B, E and Q.');
}
$('large').onclick=()=>cloud(true);on('w table',()=>cloud(true));on('idx',()=>cloud());cloud(true);
const C=[green,red,blue,'#8354a3'],label=w=>w.map(x=>'ABEQ'[x]).join(''),best=[0,1,2,5];
let sel=new Set(best),swap=false;
opts('twins',F.twins.map(g=>g.join(' / ')));opts('word',F.options.map(label),1);opts('start',seq(8),3);
function loops(){
 let j=get('twins'),word=F.options[get('word')].map(i=>swap&&i<2?1-i:i);
 let colors='ABEQ'.split('').map((v,i)=>'<b style="color:'+C[i]+'">'+v+'</b>').join(' · ');
 for(let f=0;f<2;f++){
 let R=F.rows[2*j+f],p=seq(8).map(i=>[224+125*Math.cos((i-3.5)*Math.PI/4),165+125*Math.sin((i-3.5)*Math.PI/4)]);
 let s=txt(20,22,'Address '+R.i,'start','val')+txt(435,22,'Coefficient '+fmt(+R.price),'end','tiny');
 let trace=[get('start')];word.forEach(i=>trace.push(R.edges[i][trace.at(-1)]));
 R.edges.forEach((a,i)=>a.forEach((b,t)=>{if(t<b){
 let [x,y]=p[t],[xx,yy]=p[b],dx=xx-x,dy=yy-y,d=Math.hypot(dx,dy),cx=(x+xx)/2+(i-1.5)*19*dy/d,cy=(y+yy)/2-(i-1.5)*19*dx/d;
 let use=word.some((l,z)=>i===l&&[t,b].includes(trace[z]));
 s+='<path d="M'+x+' '+y+' Q'+cx+' '+cy+' '+xx+' '+yy+'" fill="none" stroke="'+C[i]+'" opacity="'+(use?1:.19)+'" stroke-width="'+(use?4.4:1.8)+'"/>';
 }}));
 p.forEach(([x,y],t)=>{s+=dot(x,y,14,t===trace[0]?'#ffd994':'#fff','stroke="'+ink+'" stroke-width="1.4"')+txt(x,y+4,t)});
 s+=txt(224,322,trace.join(' → ')+'  ·  '+(trace[0]===trace.at(-1)?'returns':'open'),'middle','val');
 svg(f?'right':'left',450,339,s,'Matching trace for address '+R.i);
 }
 let mask=0;sel.forEach(i=>mask|=F.masks[i]);
 set('masks',F.options.map((w,i)=>'<button aria-pressed="'+sel.has(i)+'" class="'+(sel.has(i)?'on':'')+'">'+label(w)+'</button>').join(''));
 [...$('masks').children].forEach((b,i)=>b.onclick=()=>{sel.has(i)?sel.delete(i):sel.add(i);$('word').value=i;loops()});
 let s='';for(let i=0;i<24;i++)s+=rect(i*24+2,5,20,17,(mask>>i)&1?green:red,i===j?'stroke="'+ink+'" stroke-width="3"':'');
 svg('cover',576,28,s,'Green means the two addresses can be separated');
 set('count','<b>'+sel.size+' probes · '+(mask.toString(2).split('1').length-1)+' / 24 separated</b> &nbsp; '+colors+' &nbsp; · trace '+label(word))
}
$('repair').onclick=()=>{sel=new Set(best);loops()};$('clear').onclick=()=>{sel.clear();loops()};$('swap').onclick=()=>{swap=!swap;loops()};on('twins word start',loops);loops();
opts('spec',T.map(d=>d.q+' levels'),3);
function trade(){
 let t=T[get('spec')],z=get('leak')/100,v=Math.max(0,1-z),[tail,eps,fail]=t.values.map(val);
 let X=x=>62+340*x,Y=y=>322-242*y;
 let s='<path d="M62 322L402 322L62 80Z" fill="#f4d6c8"/>';
 for(let i=0;i<=5;i++){let m=i/4;s+=line(X(m),322,X(m),20)+line(62,Y(m),487,Y(m))+txt(X(m),342,m)+txt(49,Y(m)+4,m,'end')}
 s+=line(X(0),Y(1),X(1),Y(0),red,3)+line(X(z),322,X(z),Y(v),ink,2)+dot(X(z),Y(v),7,ink);
 s+=txt(306,63,'No exclusion here','middle','val')+txt(156,260,'Impossible','middle','val')+txt(280,370,'Leakage / intercept')+txt(62,15,'Tail / intercept','start');
 svg('trade',524,384,s,'Normalized tail versus leakage, excluding the triangle below the line');
 set('margin','<h2>At '+t.q+' sent levels</h2>Leakage &nbsp; '+fmt(z*eps)+'<p><b>Forced tail ≥ '+down(v*tail)+'</b></p>At zero tail the worst pair must have failure at least '+down(fail)+'.');
 set('dep','<p><b>Dependency chain</b></p>Signed turns → incidence and Parseval → product error ≤ 192 × leakage → '+t.k+'-direction slice → '+t.r+' retained levels in the clipped comparison → exact weighted inequality.');
}
on('spec leak',trade);$('zero').onclick=()=>{$('leak').value=0;trade()};$('hard').onclick=()=>{$('leak').value=100;trade()};trade();
