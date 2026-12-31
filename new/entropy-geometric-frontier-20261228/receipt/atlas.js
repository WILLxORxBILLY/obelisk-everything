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
function degrees(){
 let n=val('F'),r=3-opt('bank'),v=2**(3-r)-1;
 set('frank',n);
 let nodes=new Set(C.flat.slice(0,n).flat());
 set('flats',svg(range(286).map(i=>dot([14+20.4*(i%22),14+19*Math.floor(i/22)],7,nodes.has(i)?i<269?teal:red:light)).join(''),256));
 let xy=i=>[82+(i&1)*209+(i>>2)*83,78+(i>>1&1)*142-(i>>2)*50],z='';
 for(let i of range(8))for(let j of [1,2,4])if(i&j)z+=line(xy(i),xy(i^j),j<2**r?teal:light,4);
 for(let i of range(8)){let [x,y]=xy(i);z+=dot([x,y],19,ink)+dot([x,y],17,'white')+txt([x,y+5],i)}
 set('cube',svg(z,256));set('degrees',(285-n)+' flat dimensions + '+v+' address dimensions = <b>'+(285-n+v)+'</b> free after requiring every zero merger on the common positive law and one original crossing. '+(285-n+v?'Alternatives remain.':'The full counted law follows under these hypotheses.'))
}
const opt=id=>$(id).selectedIndex, E=@equilibrium@,P=@path@,K=@challenge@,C=@merge@;
const phases=range(512),b=E.minus,fine=x=>String(x).length<17?String(x):nice(+Q(x)),out=x=>nice(+Q(x));
function tiles(color,sel=-1,ring=i=>false){
 let pos=i=>[13+14*(i%32),10+14*(i>>5)],z=phases.map(i=>dot(pos(i),5.6,color(i))+(ring(i)?dot(pos(i),2,'white'):'')).join('');
 if(sel>=0)z+=dot(pos(sel),8,ink)+dot(pos(sel),5.7,color(sel))+(ring(sel)?dot(pos(sel),2.4,'white'):'');
 return svg(z,235)
}
const loadPoint=u=>{choose(6/7,u*49/13);$('root').scrollIntoView()};
function trace(){
 let mode=opt('mode'),p=P.paths[mode],i=val('phase'),k=val('cut'),s=p.stages[k],key=[286,...p.commands[i]],same=j=>p.commands[j].slice(0,k-1).join()==p.commands[i].slice(0,k-1).join();
 let row=k?p.tree[k].find(t=>t.key.join()==key.slice(0,k).join()):{m:"6/7",units:150528};
 set('cutval',s.name);set('pointer',i);set('tiles',tiles(j=>!k||same(j)?b[j]?red:teal:light,i));
 set('active',table([['Installed word',E.phaseWords[i]],['Prefix',key.slice(0,k).join(' · ')||'Empty'],['Count units in fibre',row.units],['Signed mean',row.m]]));
 let a=+Q(s.U);
 set('cum',bars([['Variance U',a,teal],['Resolved V',+Q(s.V),blue],['Spectral S',s.S,ink],['Conditional C',s.C,teal],['Information I',s.I,red]]));
 set('cum2',table([['U exactly',fine(s.U)],['Label entropy',fmt(s.H)],['Joint entropy',fmt(s.H+s.C)],['S + C',(s.S+s.C).toFixed(10)],['Squared radius',fmt(36/49+a)]]));
 set('local','At '+s.name.toLowerCase()+' · '+s.cells+' attained cells. The latest field resolves <b>'+out(s.gain)+'</b> of variance and <b>'+nice(s.info)+'</b> bit about the sign.');
 set('steps','<table><tr><th>Field</th><th>Variance gain</th><th>Bits gained</th><th>Dispersion cost</th></tr>'+p.stages.slice(1).map((r,j)=>'<tr class="'+(j+1===k?'focus':'')+'"><td>'+r.name+'</td><td>'+fine(r.gain)+'</td><td>'+nice(r.info)+'</td><td>'+nice(r.jensen)+'</td></tr>').join('')+'</table>');
 set('policy',['Private reads at offsets 1, 3 and 7 select a toggle direction, address and lag of 2 or 5. The reply compares membership and delayed sign. The final flag is the seven-axis mark.','Hold command and lag fixed. Release the optimal code in the answer field.','The final mark lets the recipient undo the code and recover the sign.','Choose a successful operation by the code. The constant reply adds nothing.','Hold command and lag fixed. Give the true sign.'][mode]+' Dispersion costs use the full future policy. Their sum plus radial gap '+nice(p.radial)+' equals the final unrestricted gap '+nice(p.gap)+' bit.');
 click('project',()=>loadPoint(a));
}
function peak(){
 let n=val('errors'),k=256-2*n,z=k/256,t=E.values[k],X=x=>22+408*x,Y=y=>222-(y-.368)*33000,score=x=>g(Math.sqrt(36/49+4/147*(1-x*x)))+4/147*g(x);
 set('nerr',n);let shape='';
 for(let t of [.369,.371,.373])shape+=line([55,Y(t)],[438,Y(t)],light)+txt([4,Y(t)+5],t,'start');
 set('peak',svg(shape+path(seq(x=>[X(x),Y(score(x))],200),teal,3)+dot([X(55/64),Y(score(55/64))],7,blue)+dot([X(z),Y(score(z))],5,red)+txt([X(0),237],'0')+txt([X(1),237],'1')+txt([X(.82),25],'55/64'),248));
 let flags=[],count=[0,0];for(let i of phases)flags[i]=n===18?E.mark[i]:+(count[b[i]]++<n);
 set('marked',tiles(i=>b[i]?red:teal,-1,i=>flags[i]));
 set('point',table([['Bias',frac(k,256)],['r²',t.t],['S + C',(t.S+t.C).toFixed(12)]]));
 set('counts',table([['Code 0 · plus / minus',(256-n)+' / '+n],['Code 1 · plus / minus',n+' / '+(256-n)]]));
 set('masknote','White dots flip the sign. '+(n===18?'Use residues 16–23 and 31 modulo 128 of the raw word.':'For illustration take the first '+n+' phases of each sign. This ranking is supplied.'));
 set('score',(n===18?'Finite optimum. ':'Below finite optimum. ')+'Gap to weighted equilibrium '+(1e6*(score(Math.sqrt(112/151))-t.S-t.C)).toFixed(6)+' microbits. An average of 221/256 would force unequal leaves and a lower sum.');
 click('plotopt',()=>loadPoint(4/147*(1-z*z)))
}
function reuse(){
 let i=val('actual'),j=4*val('panel')+2,l=val('lag'),car=opt('reader'),dif=P.dist[car?0:l],X=u=>17+.835*u,Y=v=>196-542*v;
 set('aval',i);set('jval',j);set('lagval',l);
 let plot=phases.map(t=>dot([X(t),Y(car?0:+Q(P.lag[t]))],1.8,blue)).join('');
 set('loss',svg(line([17,196],[444,196],steel)+plot+line([X(l),14],[X(l),196],red)+dot([X(l),Y(car?0:+Q(P.lag[l]))],6,red)+txt([21,220],'0')+txt([434,220],'511'),230));
 set('lagout',table([['Active changes',dif+' / 512'],['Gap in union',P.lag[car?0:l]],['Bits lost',fmt(g(1-dif/768)-g(1-dif/256)/3)]]));
 let offsets=[0,j,256,256+j],made=[],cur=phases.slice(),result=[];
 for(let t of offsets){
   let v=b[(i+t)%512];made.push(v);
   cur=cur.filter(k=>b[(k+t)%512]===v);
   let units=made.includes(1-v)?0:512;
   result.push(['Lag '+t,v?'−':'+',cur.length,frac(cur.length,cur.length+units)])
 }
 set('replies',table([['Offset','Reply','Active left','P(active)'],...result]));
 set('classout','Active identified after '+(made.findIndex(x=>x!==made[0])+1)+' replies. Four-bit parity '+parity(made)+'.');
}
const parity=bits=>bits.reduce((v,x)=>v^x,0);
function issue(){
 let n=val('setting'),[i,j,k,l,t]=C.tests[n],v=i===1||i===2?0:.5,w=4378/8760,fail=K.fail.find(r=>r[0]===n);
 set('testval',n);set('shares',bars([['Flat 1 · selected',(1+v)/2,teal],['Flat 1 · common',(1+w)/2,red],['Flat 2 · selected',(1-v)/2,teal],['Flat 2 · common',(1-w)/2,red]]));
 set('which','Fractions of the two-flat total. The pair holds 2/294 under either law.');
 set('intervene',table([['Flat pair',i+' · '+j],['Address / lag / mask',[k,l,t].join(' / ')],['Selected loss',0],['Common loss',fail?fail[1]:'0']]));
 set('verdict','Selected tests pass 4,380 / 4,380. Common tests pass 4,378 / 4,380. '+(fail?'<b class="bad">The two verdicts disagree here.</b>':'Try flat 1 or flat 2 to expose the discrepancy.'))
}
function audit(){
 let n=val('fraction'),x=n/100,s=opt('motion')?-1:1;
 set('xval',frac(n,100));let Y=[[1,1],[1+x,1+s*x],[1-x,1-s*x]];
 set('audit',svg(Y.map(([p,q],i)=>{let x=82+i*148;return dot([x,88],Math.sqrt(2*p*q/(p+q))*47,teal)+txt([x,176],['Parent','First','Second'][i])+txt([x,202],p.toFixed(2)+' / '+q.toFixed(2))}).join(''),222));
 set('jensen',table([['Mean reciprocal rise',frac(588*n*n,10000-n*n)],['Mean area drop / π',s===1?'0':frac(n*n,1470000)]]));
 let tests=opt('design')?K.area:K.rec;
 $('probe').max=tests.length-1;let a=val('probe'),[l,pos,neg]=tests[a];set('pid',a);
 set('masks',tiles(i=>b[(i+l)%512]?neg>=286?red:light:pos>=286?teal:light));
 set('picked','Test '+(a+1)+' of '+tests.length+' · lag '+l+' · plus name '+pos+' · minus name '+neg+'. Colored phases belong to the stated active endpoints. Flat names 0–285 contribute separately.')
}
each('mode cut phase',trace);each('errors',peak);each('lag reader actual panel',reuse);each('setting',issue);each('F bank',degrees);each('motion fraction design probe',audit);
for(let [id,n]of [['one',4112],['two',4113],['common',0]])click(id,()=>{$('setting').value=n;issue()});
for(let [id,n]of [['best',18],['perfect',0],['blank',128]])click(id,()=>{$('errors').value=n;peak()});
click('next',()=>{$('cut').value=(val('cut')+1)%7;trace()});click('again',()=>{$('lag').value=0;reuse()});
click('maxlag',()=>{$('lag').value=133;$('reader').selectedIndex=0;reuse()});
trace();peak();reuse();issue();degrees();audit();
function compareLaws(){
 let W=K.laws[opt('population')],a=+Q(W.a),d=+Q(W.d);
 set('alt',table([['Active share U',W.a],['Depth d',W.d],['Conditional C',fmt(a)],['Spectral S',fmt(W.S)],['Axial H',fmt(W.H)],['Merge loss',W.loss]]));
 let X=t=>40+390*t,Y=t=>205-116*t;
 set('densities',svg(line([40,205],[430,205],steel)+line([40,22],[40,205],steel)+line([40,Y(1)],[430,Y(1)],teal,2)+path(seq(h=>[X(h),Y(1.5*h*(2-h))]),blue,3)+txt([80,Y(1)-8],'Wall')+txt([326,24],'Volume')+txt([35,225],'0')+txt([430,225],'1')+txt([16,37],'1.5')+txt([18,93],'1'),235));
 click('relocate',()=>{choose(d,a/(1-d*d));$('root').scrollIntoView()})
}
each('population',compareLaws);compareLaws();
