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
 let X=t=>40+390*t,Y=t=>205-116*t;
 set('densities',svg(line([40,205],[430,205],steel)+line([40,22],[40,205],steel)+line([40,Y(1)],[430,Y(1)],teal,2)+path(seq(h=>[X(h),Y(1.5*h*(2-h))]),blue,3)+txt([80,Y(1)-8],'Wall')+txt([326,24],'Volume')+txt([35,225],'0')+txt([430,225],'1')+txt([16,37],'1.5')+txt([18,93],'1'),235));
const R=@rig@,P=@price@,V=@reuse@,idx=id=>$(id).selectedIndex, aMass=4/147,dep=6/7,peak=Math.sqrt(112/151);
function showDisk(u){choose(dep,u/(1-dep*dep));$('root').scrollIntoView()}
function capture(){
 const i=val('ii'),a=val('aa'),n=val('n'),r=R.series[n],h=R.sign[i],b=r.bits[i],m=idx('fault'),idle=m===4,ok=m===0,t=idle?'–':b?'v':'u',j=b+26,ns=j===26?j+idx('reply'):j;
 set('ad',a);set('ph',i);set('nn',n);
 let chart='';
 for(let k of range(4)){
  let x=62+112*k,live=!idle&&(k>>1)==b,pass=live&&!(m&(1<<(k%2))),color=live?(pass?teal:red):light;
  if(k<3)chart+=line([x,73],[x+112,73],steel,1.7);
  chart+=txt([x,24],['p₀','p₀ + u','p₁','p₁ + v'][k])+dot([x,73],31,color)+dot([x,73],25,'#fffefa')+txt([x,78],!live?'miss':pass?'hit':'omit');
 }
 set('slots',svg(chart,113));
 set('case',table([['Name',idle?'Flat':286+a],['Nine-bit window',idle?'–':R.phase[i].toString(2).padStart(9,'0')],['Sign / intended site',idle?'No request':(h?'−':'+')+' / '+b],['Selector weight',r.weight+' atoms']]));
 const diff=idle||m===3?'0':m===0?t:'p'+(b?'₁':'₀')+(m===1?' + '+t:'');
 set('decision',table([['Live difference',diff],['Carried probe change','0'],['Filter output',ok?t:'0'],['Next turn on k + l',ok?'Move by '+t:'Hold'],['Successful final address',ok?a^(1<<b):'–'],['Bridge actor',idle?81:81+2*(h^b)],['Destination / receipt',ok?j+' / '+(b?837:789):'0 / 0'],['Next destination',ok?ns:'None']]));
 set('bridge',ok?'The fixed address probes see the displacement. Actors 81 and 83 give the same site receipt. Only site 26 uses the adjustable private reply.':'No completed active contact. The filter rejects either single pulse even when an address probe alone could suggest success.');
}
function score(){
 capture();
 let n=val('n'),r=R.series[n],W=P.laws[idx('population')],L=W.values[n],F=t=>[65+365*t.n/128,213-175*(t.total-.368)/.006];
 set('errCount',n);set('score',stats([['Bias magnitude',r.b],['Unresolved U',r.U],['Squared radius',r.t],['S + C',r.total.toFixed(9)]]));
 set('alt',table([['Depth / U','6/7 · 4/147'],['Pair bias',W.beta],['Mass of flat 0',W.pos0],['Mass of flat 1',W.pos1],['Added variance',L[1]]]));
 set('curve',svg([0,1,2,3].map(j=>line([65,213-j*175/3],[430,213-j*175/3],light)+txt([59,218-j*175/3],(.368+.002*j).toFixed(3),'end')).join('')+path(R.series.map(F),teal,2.2)+dot(F(R.series[18]),5,gold)+dot(F(r),7,red)+dot(F(r),3,'white')+[0,32,64,96,128].map(j=>txt([65+365*j/128,238],j)).join('')+txt([252,264],'Errors of each sign'),277));
 set('terms',table([['Spectral S',r.S.toFixed(9)],['Axial H',g(dep).toFixed(9)],['Conditional C',r.C.toFixed(9)],['3r⁴ − 64U',r.residual]]));
 set('merge',table([['Setting',idx('population')?'Shifted':'Counted'],['Idle alone',0],['Pool both',L[1]],['Pool site 0',L[2]],['Pool site 1',L[3]],['Largest',nice(Math.max(...L.map(x=>+Q(x))))]]));
 set('setting','Each site has '+(256-n)+' agreements and '+n+' errors. The site costs one bit given active success. The sign information gained after the name is '+nice(aMass-r.C)+' bit over all starts.');
 set('mix','The ideal weighted score is '+((1+aMass)*g(peak)).toFixed(12)+' bits at r² = 112/151. Keep the choice secret and select 18 with probability '+P.weighted.prob18.toFixed(12)+', otherwise 17. This source is an extra assumption. The best deterministic score is '+R.series[18].total.toFixed(12)+'.');
}
function setn(n){$('nnn').value=$('n').value=n;score()}
each('aa ii fault reply',capture);each('n nnn',ev=>setn(ev.target.value));each('population',score);
for(let [btn,n] of [['clear',0],['best',18],['conceal',128]])click(btn,()=>setn(n));
click('both',()=>{$('population').selectedIndex=1-idx('population');score()});
click('ideal',()=>showDisk(112/151-dep*dep));click('locate',()=>showDisk(+Q(R.series[val('n')].U)));score();
function again(){
 const r=V.routes[idx('route')],g0=r.bits,k=val('lag'),j=idx('mode')?0:k,z=j?9-Math.log2(j&-j):0,o=r.subs[z],T=range(4).map(()=>[0,0]);
 set('delay',k);
 let pic=range(512).map(i=>{
  let x=13+(i%32)*14,y=13+(i>>5)*14,b=g0[i],v=g0[(i+j)%512],h=R.sign[i];T[2*b+v][h]++;
  return dot([x,y],6.5,h?red:teal)+(b!==v?dot([x,y],5.3,'white')+dot([x,y],3.9,h?red:teal):'')+(b!==h?dot([x,y],2.6,'#ffce48'):'');
 }).join('');
 set('tiles',svg(pic,236));set('cells',table([['Sites','Plus','Minus'],...T.map((e,l)=>[(l>>1)+' → '+(l&1),...e])]));
 let v=r.loss.map(x=>+Q(x)),mx=Math.max(...v),points=v.map((v,i)=>[28+411*i/511,183-(idx('mode')?0:143*v/mx)]);
 set('losses',svg(line([28,183],[439,183],steel)+txt([24,20],nice(mx)+' at top of scale','start')+points.map(p=>dot(p,1.8,blue)).join('')+dot(points[k],6,red)+txt([28,207],0)+txt([234,207],256)+txt([439,207],511),218));
 set('recap',table([['One extra loss',r.loss[j]],['Two visits · S + C',(+r.scores[j]).toFixed(10)],['Distinct questions',2**z],['Closed classes',o.cells],['Bits given activity',fmt(o.entropy)],['Closed U',o.U],['Closed S + C',o.total.toFixed(10)]]));
 set('closed',(o.optimum?'Maximum retained. ':'Maximum lost on closure. ')+(idx('mode')?'The reader follows the physical advance and repeats the first comparison.':k===256?'The half-turn exchanges one pair and fixes two labels in the rank 270 design.':'Under the full advance every optimal code needs 512 distinguishable phases. Only the half-turn admits nontrivial closed optimal reuse.'));
}
each('route lag mode',again);for(let [btn,j] of [['single',1],['half',256]])click(btn,()=>{$('lag').value=j;again()});again();
function noise(){
 let j=val('certainty'),r=P.kernels[j],u=j/100,X=t=>52+380*t,Y=t=>223-200*t;
 set('uv',r.u);
 set('band',svg(path([...seq(t=>[X(t),Y(t*t)]),[X(0),Y(0)]],blue,2,1,'#deedee')+path(seq(t=>[X(t),Y(t*t)]),teal,3)+line([X(u),Y(u)],[X(u),Y(0)],red,1.7)+dot([X(u),Y(u*u)],6,red)+[0,.5,1].map(t=>txt([X(t),246],t)+txt([41,Y(t)+4],t,'end')).join('')+txt([240,270],'Reliability u'),287));
 set('prices',table([['Site error',(100-j)/2+'%'],['Site information',fmt(r.price)+' bit'],['Variance U',r.U],['Score S + C',r.total.toFixed(10)],['Deterministic merger',r.robust],['Randomized merger',Q(r.robust).times(new Fr(5n,3n)).toString()]]));
}
each('certainty',noise);click('exact',()=>{$('certainty').value=100;noise()});click('noisyDisk',()=>showDisk(+Q(P.kernels[val('certainty')].U)));noise();
function splitCost(p,q){let n=p+q;return !n||n===256?Q(0):new Fr(BigInt((9*p-119*q)**2),BigInt(4096*n*(256-n)))}
const heatx=p=>36+p*1.68,heaty=q=>226-q*11;
set('heat',svg(range(19).map(q=>range(239).map(p=>{
 let c=+splitCost(p,q);
 return line([heatx(p),heaty(q)-4.3],[heatx(p),heaty(q)+4.3],c?'hsl(197,62%,'+(14+9*(8+Math.log10(c)))+'%)':gold,1.82)
}).join('')).join('')+[0,119,238].map(p=>txt([heatx(p),250],p)).join('')+[0,9,18].map(q=>txt([18,heaty(q)+4],q)).join('')+txt([231,272],'Agreements p · errors q upward')+'<circle id="spot" fill="none" stroke="'+red+'" stroke-width="3" r="9"/>',290));
function split(){
 let p=val('p'),q=val('q'),n=p+q,d=splitCost(p,q);
 set('pp',p);set('qq',q);
 $('spot').setAttribute('cx',heatx(p));$('spot').setAttribute('cy',heaty(q));
 set('gap',table([['Signed determinant',9*p-119*q],['Remaining counts',(238-p)+' / '+(18-q)],['Conditional variance loss',d.toString()],['Packet variance loss',d.times(new Fr(1n,588n)).toString()],['Added bits in this cell',fmt(g(n/128-1))],['Effect',!n||n===256?'Constant':+d?'Peak lost':'Peak preserved']]));
}
each('p q',split);for(let [btn,p,q] of [['free',119,9],['small',66,5],['all',0,18]])click(btn,()=>{$('p').value=p;$('q').value=q;split()});split();
const periodic=@period@;
function periodView(){
 let j=idx('orderCase'),v=idx('implementation'),r=[periodic,R.series[0],R.series[18]][j],
 lab=j===0?(v?periodic.nonlinear:range(512).map(i=>periodic.reads[0].bits[i]+periodic.reads[1].bits[i])):r.bits;
 let data=range(j?2:3).map(k=>[k,0,0]),pair=new Set(),U=+Q(r.U);
 let cells=range(512).map(i=>{
  let x=13+14*(i%32),y=13+14*(i>>5),m=lab[i],z=lab[(i+256)%512];
  data[m][R.sign[i]+1]++;pair.add(m*3+z);
  return dot([x,y],6,[teal,blue,red][m])+(m===z?'':dot([x,y],2.8,'white'))
 }).join('');
 set('orderStats',stats([['JT order',[6,2,'Infinite'][j]],['U',r.U],['Radius squared',r.t],['S + C',(j?r.total:r.vals[108]).toFixed(9)]]));
 set('evidence',svg(cells,236));
 set('group',table([['Label','Plus','Minus'],...data,['All active names','Initial','Closed'],['Classes',j?16:17,28+pair.size]]));
 set('limit',j===0?'432 rows at magnitude 1/2 and 3,664 pure. Here '+(v?'the nonlinear assignment closes with four exceptional classes.':'the two linear contacts close with five exceptional classes.'):j===1?'The complete sign already has zero residual variance. Additional phase distinctions cannot lower it.':'The balanced rank 259 site misses closure by exactly 1/150528 of whole-packet variance.');
 click('periodDisk',()=>showDisk(U));
}
each('orderCase implementation',periodView);periodView();
