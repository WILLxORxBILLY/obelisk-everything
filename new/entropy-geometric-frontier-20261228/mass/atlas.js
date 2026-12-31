const M=D.models,C=@recover@,trace=D.trace,R=range(8),F=range(512);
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
nice=x=>x===0?'0':Math.abs(x)<.0001?x.toExponential(4):x.toFixed(7),
notes=['The supplied counted law. Every old name weighs 1/294.','Every raw active word is equally likely within its history. A second point on the same shell.','The earlier fair-sign countermodel has active mass 12/961. All flat and active names survive.','A rational alternative arbitrarily close to the old point.','One count moves between two positive flats. No old signed moment changes.','Uniform phase hides a difference between address weights.','All original coordinates agree. Opposite tilts at phase zero change the fourth return.','Even equality within each group can coexist with a different active mass when conditional phase fairness is relaxed.','One exceptional column survives every common phase relabeling and every phase-dependent address permutation.'];
function bar8(v,signed=false,ref=0,focus=-1){
 let max=Math.max(...v.map(Math.abs),ref,.00001),x=i=>30+56*i,y=t=>signed?126-t/max*85:220-t/max*161;
 let o=line([6,y(0)],[455,y(0)],steel);
 v.forEach((z,i)=>{o+=line([x(i),y(0)],[x(i),y(z)],i===focus?gold:z<0?red:teal,23)+txt([x(i),y(z)+(z<0?18:-11)],signed?z:Math.abs(z)<.001&&z>0?'<0.01':z.toFixed(3))+txt([x(i),246],i)});
 if(ref)o+='<path d="M5,'+y(ref)+'H452" stroke="'+ink+'" stroke-dasharray="4 4"/>';
 return svg(o,263)
}
const model=()=>$('models').selectedIndex;
function law(){
 let k=model(),m=M[k],l=C.tests[k],b=Q(m.b),a=Q(m.a),U=Q(m.U),v=Q(m.v);
 if(err(U,b).n!==0n||a.times(Q(1).sub(v)).sub(U).n!==0n)throw Error('bad certificate');
 set('cost',stats([['Active a',nice(+a)],['Flat sign b',nice(+b)],['Variance U',nice(+U)],['Radius squared',nice(+Q(m.t))]]));
 set('desc',notes[k]);
 let rows=[['Flat 0',m.flats[0][0]],['Flat 285',m.flats.at(-1)[0]],...R.map(i=>['Address '+i,a.times(Q(m.w[i]))])];
 let values=rows.map(([name,t])=>294*(t instanceof Fr?+t:+Q(t))),max=Math.max(1,...values);
 set('weight',svg(rows.map(([name],i)=>txt([0,22+27*i],name,'start')+line([112,17+27*i],[112+249*values[i]/max,17+27*i],i<2?blue:teal,12)+txt([458,22+27*i],values[i].toFixed(5),'end')).join('')+line([112+249/max,4],[112+249/max,274],gold,1.6),280));
 set('extra',table([['All original delays','512 / 512'],['Coarse windows',l.count+' / 286'],['Opposite readings',l.anchors+' / 2'],['New address',l.post==='0'?'<b>Pass</b>':'<span class="bad">Fail</span>'],['All together',k===0?'<b>Pass</b>':'<span class="bad">Fail</span>']]));
 set('exact',table([['Active mass',m.a],['Flat contribution',m.b],['Second moment v',m.v],['Unresolved U',m.U],['Radius squared',m.t],['Flat weights by run',m.flats.map(([p,n])=>n+' × '+p).join('<br>')],['Address weights within active',m.w.join(', ')],['Phase-zero tilts',m.z.join(', ')]]));
 if(b.sub(Q('6/7')).n===0n&&U.sub(Q('4/147')).n===0n)choose(6/7,4/39);else choose(+b,+U/(1-b*b));
 calls();flags();groupView()
}
function pick(i){$('models').selectedIndex=i;law()}
function calls(){
 let m=M[model()],A=val('addr'),i=val('phase'),j=val('delay'),p=(i+j)%512,z=+Q(m.z[A]),b=A;
 set('at',A);set('it',i);set('jt',j);
 let rows=[['Offset','Phase','Sign','Address']];
 for(let d of [0,4,6,10]){
   let k=(p+d)%512,q=D.raw[k]&1;
   rows.push([d,k,q?'−':'+',b+' → '+(b^q)]);b^=q
 }
 if((A^b)!==(1-trace[p])/2)throw Error('slot trace');
 set('track',table(rows));
 set('endpoint','Net sign '+(trace[p]<0?'−':'+')+' · initial code '+D.raw[i]+' · restored code '+D.raw[i]+'. A private listener permits the same four-slide bit at phase '+p+' in two total turns.');
 set('loads',bar8(m.z.map(t=>1+511*Q(t)),false,1));
 set('loadNote',m.name+' · 1 is the uniform height. Conditional signed mean at this delay and address is '+nice(z*trace[j])+'.');
 let prob=Q(m.a).times(Q(m.w[A])).times(Q(1).plus(Q(i? -1:511).times(Q(m.z[A])))).times(Q('1/512'));
 set('prob','At this start the probability of the raw word under the selected law is '+prob.toString()+'. The chosen delay is a script input.')
}
function flags(){
 let k=model(),m=M[k],a=Q(m.a),L=Q(1).sub(a),idx=val('flag');
 let flat=m.flats.flatMap(([x,n])=>range(n).map(()=>Q(x))),H=C.flags[idx],b=L.sub(Q(2).times(sum(H.map(i=>flat[i]))));
 set('win',idx);
 set('tiles',svg(flat.map((p,i)=>dot([15+20.4*(i%22),13+19*Math.floor(i/22)],7.6,H.includes(i)?red:light)+(k==4&&i<2?dot([15+20.4*i,13],4,blue):'')).join('')+txt([230,277],'Index order, 22 cases per row'),293));
 let r=err(a,b);
 set('flagTest',table([['Law',m.name],['Signed contribution',b.toString()],['First and last index',H[0]+' … '+H[16]],['This crossing',pass(r.n)],['All windows passed',C.tests[k].count+' of 286']]));
 set('windowNote',k==4?'Blue centers mark the only changed masses. Starts 1 and 270 detect the difference.':'Every active mean pooled across addresses is zero in these nine examples. This panel thus tests 3(b² + a)² = 64a.')
}
function region(a,rho){
 let b=(1-a)*rho,t=b*b+a,f=3*t*t-64*a;
 if(Math.abs(f)<1e-13)f=0;
 set('aa',fmt(a));set('bb',fmt(rho));
 let p=(x,y)=>[38+x*6150,230-202*y],floor=x=>Math.sqrt(Math.sqrt(64*x/3)-x);
 set('chart',svg(path([...seq(z=>p(.064*z,Math.min(1-.064*z,floor(.064*z))),250),p(.064,0),p(0,0)],teal,1,1,'#d4eee6')+line(p(0,1),p(.064,.936),ink,2)+line(p(0,0),p(.064,0))+line(p(0,0),p(0,1))+dot(p(4/147,6/7),5,blue)+dot(p(a,b),7,red)+txt([130,94],'F > 0')+txt([277,169],'F ≤ 0')+txt([23,31],'1')+txt([34,253],'0')+txt([413,253],'0.064')+txt([231,277],'Active mass a'),295));
 let err=e=>f+(64*a-6*t*a*(1-a)+12*a*a*b*b)*e**2+3*(a*(1-a)*e*e)**2;
 let lo=0,hi=1;
 for(let i=0;i<68;i++){let x=(lo+hi)/2;if(err(x)>0)hi=x;else lo=x}
 let mn=Math.min(f,0),mx=err(1),pt=(x,y)=>[64+359*x,228-195*(y-mn)/(mx-mn)];
 set('mean',svg(line(pt(0,mn),pt(1,mn))+line(pt(0,0),pt(1,0),steel,1.6)+path(seq(z=>pt(z,err(z))),teal,3)+(f<=0?dot(pt(f===0?0:hi,0),6,red):'')+txt([56,36],mx.toFixed(3),'end')+txt([56,232],mn.toFixed(3),'end')+txt([61,254],'0')+txt([420,254],'1')+txt([230,277],'Common tilt e'),295));
 set('sol','Baseline F = '+nice(f)+'. '+(f>0?'No positive phase law can give zero mean error.':f===0?'Only conditional uniformity can work.':'Mean crossing at e ≈ '+hi.toFixed(10)+'. '+(b?'Individual delays fail for this common tilt.':'With zero flat contribution every delay passes.')))
}
function preset(a,r){$('active').value=Math.round(a*10000);$('ratio').value=Math.round(r*1000);region(a,r)}
function route(){
 let k=$('route').selectedIndex,u=val('contrast'),v=val('amp');
 set('modeN',u);set('ampN',v+'/10');
 let G=F.map((i)=>k===3?0:k===2?C.combinations[i]&3:k===1?C.four[1].offsets.reduce((t,h,j)=>t+(((1-trace[(i+h)%512])/2)<<j),0):C.combinations[i]);
 let h=(mask,a)=>1-2*par(mask&a);
 let W=R.map(a=>(10+v*h(u,a))/80),cc=R.map(j=>G.reduce((t,a,i)=>t+trace[i]*h(j,a),0)),L=G.reduce((t,a)=>t+h(u,a),0);
 let num=(v*cc[u])**2,den=5120**2-(v*L)**2;
 set('masses',bar8(W,false,.125));set('coeff',bar8(cc,true,0,u));
 set('answer','Invisible modes · '+(R.filter(i=>i&&!cc[i]).join(', ')||'none')+'. Squared prediction v = '+frac(num,den)+'. '+(num?'The new record loses the crossing.':'This crossing survives.'))
}
set('models',M.map(m=>'<option>'+m.name+'</option>').join(''));
each('models',law);each('addr phase delay',calls);each('flag',flags);each('route contrast amp',route);each('active ratio',()=>region(val('active')/10000,val('ratio')/1000));
click('step',()=>{$('delay').value=(val('delay')+1)%512;calls()});
for(let [id,i] of Object.entries({count:0,same:6,exception:8}))click(id,()=>pick(i));
click('orig',()=>{$('flag').value=269;flags()});click('other',()=>{$('flag').value=0;flags()});
click('two',()=>{$('flag').value=1;pick(4)});
click('setbase',()=>preset(4/147,126/143));click('interior',()=>preset(.04,.88));click('outside',()=>preset(.012,.92));
const TR=@three@;
const triCache=M.map(m=>{
 let X=m.flats.flatMap(([x,n])=>range(n).map(()=>Q(x))),a=Q(m.a);
 let N=[-1,1].map(s=>R.map(i=>a.times(Q(m.w[i])).times(Q(1).sub(Q(m.z[i]).times(Q(s)))).times(Q('1/2'))));
 return [X,N];
});
function reading(k,r){
 let [j,x,y,e]=TR.questions[r],[X,N]=triCache[k],n=N[(1+trace[j])/2];
 let p=sum(x.map(t=>X[t])),q=sum(y.map(t=>X[t])).plus(sum(e.map(i=>n[i]))),v=p.plus(q);
 let U=p.times(q).times(Q(4)).times(new Fr(v.d,v.n)),d=Q(M[k].b);
 return {p,q,U,d,gap:err(U,d),x,y,e,j}
}
function groupView(){
 let r=val('record')-1,k=model(),{p,q,U,d,gap,x,y,e,j}=reading(k,r);
 $('copylaw').selectedIndex=k;
 set('rnum',(r+1).toLocaleString('en-US'));
 let n=TR.passCounts[k];
 set('rv','<b>'+M[k].name+'</b> &nbsp; · &nbsp; delay '+j+' &nbsp; · &nbsp; '+pass(gap.n)+' &nbsp; · &nbsp; '+n.reduce((u,v)=>u+v).toLocaleString('en-US')+' of 4,381 crossings hold for this law');
 let xy=[[225,110],[112,31],[338,31],[33,126],[111,194],[225,218],[338,194],[418,126]],o='';
 for(let [a,b]of [[0,1],[1,2],[0,2],[0,3],[0,4],[0,5],[0,6],[0,7]]){
  if(j===511&&b===7)continue;
  let on=e.includes(a)&&e.includes(b);
  o+=line(xy[a],xy[b],on?red:a>0||b<3?blue:teal,on?6:2,on?1:.45)
 }
 xy.forEach(([h,t],i)=>o+=dot([h,t],18,e.includes(i)?red:steel)+dot([h,t],15,'#fff')+txt([h,t+5],i));
 set('edgeviz',svg(o,245));
 set('groups',table([['Plus flats',x.join(', ')],['Minus flats',y.join(', ')],['Minus at addresses',e.join(' and ')||'none']]));
 let a=294*p,b=294*q,l=Math.max(9,Math.ceil(a*1.2),Math.ceil(b*1.2)),u=h=>43+375*h/l,v=t=>214-185*t/l,m=2*l/(l-2);
 o=line([43,29],[43,214])+line([43,214],[418,214])+txt([26,23],'q')+txt([438,218],'p');
 for(let t of [0,l/3,l*2/3,l])o+=txt([u(t),235],+t.toFixed(1))+txt([34,v(t)+5],+t.toFixed(1),'end');
 o+=path(seq(t=>{let x=m+(l-m)*t;return [u(x),v(2*x/(x-2))]},200),teal,3)+line([u(a),214],[u(a),v(b)],steel)+line([43,v(b)],[u(a),v(b)],steel)+dot([u(a),v(b)],7,gap.n?red:blue);
 set('abacus',svg(o,245));
 set('rvalues',table([['Mixed p, q × 294',nice(a)+' , '+nice(b)],['Variance U',nice(+U)],['Residual',nice(+gap)]]));
 let total=Q(1).plus(d).times(Q('1/2'));
 set('exread',table([['Outside plus',total.sub(p)],['Mixed plus',p],['Mixed minus',q],['Outside minus',Q(1).sub(total).sub(q)],['Depth',d],['Variance',U],['Residual',gap]].map(row=>row.map(String))))
}
set('copylaw',$('models').innerHTML);
each('record',groupView);each('copylaw',()=>pick($('copylaw').selectedIndex));
for(let [id,v] of Object.entries({initial:1,six:286,link01:287,late:4375}))click(id,()=>{$('record').value=v;groupView()});
click('nextedge',()=>{$('record').value=val('record')%4381+1;groupView()});
click('showalt',()=>pick(5));click('showgoal',()=>pick(0));
pick(6);region(.04,.88);route();
