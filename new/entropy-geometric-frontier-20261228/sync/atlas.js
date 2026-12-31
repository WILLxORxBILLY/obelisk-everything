const gcd=(u,v)=>v===0n?(u<0n?-u:u):gcd(v,u%v);
class Fr {
 constructor(n,d=1n){let k=gcd(n,d);this.n=n/k;this.d=d/k}
 plus(x){return new Fr(this.n*x.d+x.n*this.d,this.d*x.d)}
 times(x){return new Fr(this.n*x.n,this.d*x.d)}
 sub(x){return this.plus(new Fr(-x.n,x.d))}
 sq(){return this.times(this)}
 toString(){return this.d===1n?String(this.n):this.n+'/'+this.d}
 valueOf(){return Number(this.n)/Number(this.d)}
}
const Q=x=>new Fr(...String(x).split('/').map(BigInt)),sum=r=>r.reduce((a,x)=>a.plus(x),Q(0)),
err=(U,b)=>Q(3).times(b.sq().plus(U).sq()).sub(Q(64).times(U)),
pass=x=>x===0n?'<b>Pass</b>':'<span class="bad">Fail</span>',
nice=x=>x===0?'0':Math.abs(x)<.0001?x.toExponential(4):x.toFixed(7);
const B=@spin@,C=@ceiling@,P=@pair/data@,N=@native/words@,ix=id=>$(id).selectedIndex,cols=[teal,blue,red,gold,'#85539a','#534899',steel,ink];
function locate(u){choose(6/7,u/(1-36/49));$('root').scrollIntoView()}
function clock(){
 const j=val('power'),n=2**j,op=ix('move'),s=ix('polar'),b=[55/64,0,1,.5,Math.sqrt(112/151)][s],a=Math.acos(b),period=['Infinite','4','1','6 with both signs','Infinite'][s];
 set('amount',n);
 let q=t=>[58+37*t,205-174/540*N[0].ranks[t]],v=t=>[58+37*t,205-174/540*N[0].repair[t]];
 set('path',svg([0,256,512].map(k=>line([58,205-k*174/540],[434,205-k*174/540],light)+txt([48,209-k*174/540],k,'end')).join('')+path(range(11).map(q),red,op?1.6:3)+path(range(11).map(v),teal,op?3:1.6)+range(6).map(k=>txt([58+k*74,227],2**(2*k))).join('')+dot((op?v:q)(j),7,op?teal:red)+txt([236,255],'Number of advances'),266));
 let pt=t=>[230+100*Math.cos(t*a),126+100*Math.sin(t*a)];
 set('orb',svg(path(seq(x=>[230+100*Math.cos(x*tau),126+100*Math.sin(x*tau)]),blue,1.6)+line([110,126],[350,126],light)+line([230,12],[230,240],light)+range(Math.min(n,64)).map(i=>dot(pt(n-i-1),2.2,steel)).join('')+line([230,126],pt(n),red,2.7)+dot(pt(0),6,teal)+txt([346,130],'Start','start')+dot(pt(n),5,red)+txt([230,260],'cos(nθ) = '+fmt(Math.cos(n*a))),268));
 let ok=b===1||b===0&&n>=4;
 set('bill',stats([['Physical turns',n*(527+op)],['Phase offset',n%512],['Moved rank',N[0][op?'repair':'ranks'][j]],['JT on this cell',ok?'Returned':'Moved']]));
 set('period','Signed period · '+period+'. Active defect 1 − m² = '+fmt(1-b*b)+'. '+(n<512?'The packet has yet to complete its first lap.':op||n===1024?'The entire physical carrier has returned.':'All phases are back. The four-slide reader still moves.'));
}
each('move power polar',clock);click('lap',()=>{$('power').value=9;clock()});click('twice',()=>{$('power').value=10;clock()});clock();
function tiles(fn){return svg(range(512).map(i=>fn(i,[13+14*(i%32),13+14*(i>>5)])).join(''),236)}
function bank(){
 let i=val('phase'),q=ix('policy'),r=C.rows[q],codes=[...new Set(r.labels)].sort();
 set('iv',i);
 set('traces',tiles((j,p)=>((j%256===i%256)?dot(p,8,ink)+dot(p,7,'white'):'')+dot(p,6,cols[r.labels[j]])+(B.sign[j]?dot(p,2.3,'white'):'')));
 set('identified',table([['Phase','Sign','Code'],...[i,i^256].map(j=>[j,B.sign[j]?'−':'+',r.labels[j]])]));
 set('ctable',table([['Code','Plus','Minus','m'],...r.cells.map((v,k)=>[codes[k],...v,r.beta[k]])]));
 set('ranks',['Eight returning phase probes and a private decoder.','Three returning probes of ranks 248, 246, 248.','Only the unsplit pairs can be pure.','Three returning probes of ranks 248, 248, 3.','Rank 259. The old carrier needs two laps.','The extra rank 127 comparison returns. The first rank 259 reader needs two laps.','The original four-slide rank is 259.'][q]);
 set('bud',stats([['Variance U',r.U],['Spectral S',fmt(r.S)],['Conditional C',fmt(r.C)],['S + C',r.total.toFixed(11)]]));
 set('peak','JT at step 512 · '+(r.dyadic?'identity':'fails')+'. Active label entropy '+fmt(r.H)+' bits. The weighted optimum uses hidden splitting at magnitude √(112/151). The two returning-only optima differ by '+(C.rows[0].total-C.rows[1].total).toExponential(5)+' bit.');
 click('fold',()=>locate(+Q(r.U)));
}
each('phase policy',bank);click('partner',()=>{$('phase').value=val('phase')^256;bank()});bank();
let chart=false;
function split(){
 let b=chart?6/7:val('beta')/1000,z2=chart?4/39:val('gain')/1000,c=Math.sqrt(z2*(1-b*b)),M=2*b*c,limit=M?Math.min(1,Math.max(0,(1-b*b-c*c)/M)):1,
 y=limit*val('tilt')/100,x=Math.sqrt(Math.max(0,1-y*y)),q=b*b+c*c,
 a=Math.sqrt(Math.max(0,q+M*y)),d=Math.sqrt(Math.max(0,q-M*y)),lower=g(b)-g(Math.sqrt(q)),score=g(b)-(g(a)+g(d))/2;
 set('bv',chart?'6/7':b);set('cv',chart?'4/39':z2);set('tv',(Math.asin(y)*180/Math.PI).toFixed(1)+'°');
 let pt=(x,y)=>[230+148*x,168-148*y],ring=(r,k)=>path(seq(t=>pt(r*Math.cos(t*tau),r*Math.sin(t*tau))),k,1.6);
 let pic=line(pt(-1,0),pt(1,0),light)+line(pt(0,-1),pt(0,1),light)+ring(1,steel)+ring(Math.sqrt(q),gold);
 for(let w of [-1,1]){
  let t=pt(w*x*c,b+w*y*c),p=pt(w*Math.sqrt(z2),Math.sqrt(1-z2)*b);
  if(!y)pic+=line(t,p,gold,2.5)+dot(p,6,gold);
  pic+=line(pt(0,b),t,ink,1.8)+dot(t,5,w===1?blue:teal)
 }
 set('chord',svg(pic+dot(pt(0,b),5,red)+txt([230,343],'Length of displacement · '+fmt(c)),350));
 set('entropy',bars([['Parent radius',b,ink],['Child +',a,blue],['Child −',d,teal],['Squared gain',c*c,gold],['Absolute bound',1-g(c),blue],['Fixed-radius bound',lower,teal],['Canonical χ',score,red]]));
 let p0=(1+b)/2,p1=(1-b)/2,t0=Math.sqrt(Math.max(0,1-q)),out=c*c/(4*(1+t0)),axial=1-2*p0*p1+Math.sqrt(p0*p1)*t0,
 perp=(Math.sqrt(p0*(p0-out))+Math.sqrt(Math.max(0,p1*(p1-out))))**2;
 set('hcheck',table([['Cost above bound',fmt(score-lower)],['Accessible, fair transverse',!y?fmt(1-g(c)):'See proof'],['Best joint return · diameter',fmt(axial)],['Best joint return · transverse',fmt(perp)]]));
 set('boundary',(chart?'The counted chart uses 36/49 → 16/21. ':'')+(Math.abs(score-lower)<1e-10?'Equal child radii saturate the sharp bound.':'The tilt creates a strict Jensen gap.')+' The physical preparation and the packet use different systems. The original signed fold loses area when evidence is acquired.');
}
each('beta gain',()=>{chart=false;split()});each('tilt',split);click('trans',()=>{$('tilt').value=0;split()});click('geo',()=>{chart=true;$('beta').value=857;$('gain').value=103;$('tilt').value=0;split()});click('center',()=>{chart=false;$('beta').value=0;split()});split();
function channel(){
 let i=ix('rep'),eta=val('shrink')/600,a=B.spec[i],u=val('sector')/100,max=-1/a[0][0];
 set('eta',frac(val('shrink'),600));set('sectorVal',u);
 set('choi',table([['Slope','Multiplicity','Value'],...a.map(([x,y])=>[x,y,fmt(1+x*eta)])]));
 set('pos','Maximum scaling '+frac(1,-a[0][0])+' · '+(eta<=max?'physical channel':'fails the ancilla test'));
 set('weights',bars([['Canonical',.5,blue],['First sector',u,teal],['Second sector',1-u,gold],['Cost, bits',1-g(.6),ink]])+(u===.5?'Physical conversion possible.':'No joint channel in either direction.'));
}
each('rep shrink sector',channel);click('cp',()=>{$('shrink').value=-600/B.spec[ix('rep')][0][0];channel()});channel();
const rect=(x,y,w,h,c)=>'<rect x="'+x+'" y="'+y+'" width="'+w+'" height="'+h+'" rx="2" fill="'+c+'"/>',word=(n,i)=>n>>i&1;
function triangle(x,y,size,amount,color){
 let out='';
 for(let a of range(6))for(let b of range(6)){
  let u=x+size*b,v=y+size*a,s=amount(a,b);
  if(a<=b)out+=rect(u,v,size-2,size-2,s?color:'#e8efed');
  if(s)out+='<g style="font-weight:bold">'+rect(u+3,v+4,size-8,size-10,'#fcfbf4')+txt([u+size/2-1,v+size/2+4],s)+'</g>'
 }
 return out;
}
set('square',P.coords.map(x=>'<option>'+x.join('')+'</option>').join(''));$('square').selectedIndex=3;
function walk(){
 let q=P.plans[ix('plan')],z=ix('square'),[a,b]=P.coords[z],last=q.queries[9][0];
 $('tick').max=last;let t=val('tick'),seen=q.queries.filter(x=>x[0]<=t);
 set('tickVal',t);
 set('pairings',svg(triangle(21,12,32,(i,j)=>((i===a&&j===b)||(i===a+1&&j===b+1))?'½':'',teal)+triangle(248,12,32,(i,j)=>((i===a&&j===b+1)||(i===a+1&&j===b))?'½':'',red)+txt([116,227],'Aligned')+txt([343,227],'Crossed'),241));
 let pic=range(5).map(i=>txt([89+80*i,17],i)).join('');
 for(let i=1;i<=last;i++){
  let y=26+32*(i-1);pic+=txt([24,y+18],i);
  for(let j of range(5)){
   let on=q.queries.some(([t0,j0])=>t0===i&&j0===j),n=P.rows[i-1][j][z];
   pic+=rect(51+80*j,y,77,29,on?(i<=t?'#b8e1d7':'#dce5ef'):'#edf0ef');
   if(i<=t)pic+=txt([89+80*j,y+20],frac(n,2*4**i))
  }
 }
 set('response',svg(pic,35+last*32));
 set('sensors',table([['Distinct cuts',new Set(q.queries.map(t=>t[1])).size],['Reads so far',seen.length],['Rank so far',q.ranks[seen.length]],['Full determinant',q.det]]));
 let first=seen.find(([i,j])=>P.rows[i-1][j][z]);
 set('schedule','Rows are ticks. Columns are cuts 0–4. '+(first?'First detection at tick '+first[0]+', cut '+first[1]+'.':'No scheduled difference observed yet.'));
 set('lattice','Full schedule · first deadline '+last+' ticks. For Q ≥ '+q.Qmin+' the sharp absolute error limit is strictly below ('+frac(q.gap[0],q.gap[1]*2)+') / Q. This is a uniform reconstruction price. The selected two-input test can be easier.');
}
each('square tick',walk);each('plan',()=>{$('tick').max=$('tick').value=11;$('tick').value=P.plans[ix('plan')].queries[9][0];walk()});click('advance',()=>{$('tick').value=(val('tick')+1)%(+$('tick').max+1);walk()});walk();
let used=1023;
function wire(){
 let s=val('start'),v=P.packet.patterns[s],tol=val('tol'),c=P.cube,m=0;
 set('startVal',s);set('tolVal',tol);
 set('toggles',P.plans[0].queries.map(([t,k],i)=>{
  let on=word(used,i),safe=tol<Math.round(20736*(+Q(B.gaps[i])));
  if(on&&safe)m|=1<<i;
  return '<button id="tap'+i+'" class="'+(on?'active':'')+'" aria-pressed="'+!!on+'">'+(i+1)+' · '+t+'/'+k+(on&&!safe?' ×':'')+'</button>'
 }).join(''));
 for(let i of range(10))click('tap'+i,()=>{used^=1<<i;wire()});
 let q=B.rows[m],numbers=c.base.map((row,i)=>row.map((x,j)=>x+c.deltas.reduce((sum,D,k)=>sum+word(v,k)*D[i][j],0)));
 set('source',svg(triangle(2,14,35,(i,j)=>numbers[i][j]||'',teal)+range(10).map(i=>txt([225,23+23*i],(i+1)+'   '+word(v,i),'start')+txt([298,23+23*i],word(m,i)?'kept':word(used,i)?'lost':'off','start')+txt([452,23+23*i],B.gaps[i],'end')).join(''),247));
 set('seen','Table entries are units of 1/81. The list gives tap number, bit, retention and full gap. Buttons show tap · tick/cut. A cross marks a possible error collision.');
 let f=[0,0];
 set('fibre',tiles((i,p)=>{
  let match=!((P.packet.patterns[i]^v)&m),h=B.sign[i];
  if(match)f[h]++;
  return (i===s?dot(p,8,ink)+dot(p,6.7,'white'):'')+dot(p,5.7,match?h?red:teal:light)
 }));
 set('fstats',table([['Selected fibre',f[0]+' plus · '+f[1]+' minus'],['Mandatory answers retained',m.toString(2).replaceAll('0','').length+' of 10'],['Largest fibre',q[5]],['Best sign prediction',frac(q[4],512)]]));
 set('price',stats([['Classes',q[0]],['U',q[1]],['C',fmt(q[2])],['S + C',q[3].toFixed(9)]]));
 set('fragile',(m===1?'First-site maximum retained.':m&1?'The first-site maximum is lost.':'The first site is unavailable.')+' '+(m===1023?'Exact ten-site service is possible with eight stored bits given the address.':'Missing tap '+(range(10).find(i=>!word(m,i))+1)+' leaves phases '+B.witness[range(10).find(i=>!word(m,i))].join(' and ')+' compatible with one robust record.')+' Raising precision can strictly lower the score.');
 click('fp',()=>locate(+Q(q[1])));
}
each('start tol',wire);
for(let [key,n] of [['first',1],['six',63],['ten',1023],['none',0]])click(key,()=>{used=n;wire()});wire();
function game(){
 let b=val('b'),info=P.prices[b];
 set('paid',b);
 let calc=(i,n)=>n===10?1:n/10+(10-n)/20*(1+[0,1/Math.sqrt(10*(10-n)),1/Math.sqrt(10)][i]),pt=(i,n)=>[44+n*38,224-386*(calc(i,n)-.5)];
 set('game',svg([.5,.75,1].map(y=>line([44,224-386*(y-.5)],[424,224-386*(y-.5)],light)+txt([38,228-386*(y-.5)],y,'end')).join('')+range(3).map(i=>path(range(11).map(n=>pt(i,n)),cols[i],2.5)+dot(pt(i,b),5,cols[i])).join('')+range(11).map(n=>txt([44+38*n,248],n)).join(''),262));
 set('prob',table([['Teal · taps only',info.success],['Blue · measure before index',fmt(calc(1,b))],['Rust · measure after index',fmt(calc(2,b))]]));
 set('rates',table([['Visible locations · classical',b+' bits'],['Hidden locations · classical',fmt(info.I)],['Visible locations · Holevo',fmt(info.public)],['Hidden locations · Holevo',fmt(info.chi)],['Guess all bits with taps',frac(1,2**(10-b))]]));
}
each('b',game);click('buy',()=>{$('b').value=Math.min(val('b')+1,10);game()});game();
