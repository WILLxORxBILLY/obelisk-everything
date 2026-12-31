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
const G=@gauge@, C=@merge@, P=@panel@, M=D.models;
const H=(x,y)=>{let z=x.plus(y);return Q(4).times(x).times(y).times(new Fr(z.d,z.n))};
const opt=id=>$(id).selectedIndex;
const laws=M.map(m=>{
 let fl=m.flats.flatMap(([x,n])=>range(n).map(()=>Q(x)));
 let y=[1,-1].map(sign=>range(8).map(i=>Q(m.a).times(Q(m.w[i])).times(Q(1).plus(Q(sign).times(Q(m.z[i])))).times(Q('1/2'))));
 return {fl,y}
});
function measure(k,r){
 let {fl,y}=laws[k],[i,j,a,l,d]=C.tests[r],h=+(D.trace[l]<0);
 let p=fl[i],q=fl[j],u=y[h][a],v=y[1-h][a^d],sep=H(p,q).plus(H(u,v)),all=H(p.plus(u),q.plus(v));
 return {i,j,a,l,d,p,q,u,v,sep,all,loss:all.sub(sep)}
}
function show(){
 let k=opt('law'),r=val('test')-1,{i,j,a,l,d,p,q,u,v,sep,all,loss}=measure(k,r);
 $('choice').selectedIndex=k;set('index',r+1);
 let m=(u-v)/(+u+ +v),B=(p-q)/(+p+ +q);
 let plot=line([45,78],[415,78],ink,1.2)+line([230,26],[230,149],steel);
 for(let [z,c,t] of [[m,teal,46],[B,red,111]])plot+=line([230,t],[230+185*z,t],c,6)+dot([230+185*z,t],6,c);
 set('means',svg(plot+txt([45,96],'−1')+txt([415,96],'+1')+txt([230,18],'Active  '+nice(m))+txt([230,159],'Flat pair  '+nice(B)),177));
 set('bill',table([['Opposite flats',i+' / '+j],['Address · delay',a+' · '+l],['Toggle mask',d||'none'],['Merge test',pass(loss.n)]]));
 let scale=69/Math.sqrt(Math.max(+sep,+all));
 set('disks',svg(dot([115,77],scale*Math.sqrt(+sep),blue)+dot([345,77],scale*Math.sqrt(+all),teal)+txt([115,171],'Separate')+txt([345,171],'United'),183));
 set('areas',table([['Separate U',nice(+sep)],['United U',nice(+all)],['Increase',nice(+loss)]]));
 set('fractions',table([['Flat plus',p],['Flat minus',q],['Active plus',u],['Active minus',v],['Increase',loss]].map(z=>z.map(String))));
 set('out','Original crossings 512 / 512 &nbsp; · &nbsp; lossless merges '+C.trials[k][0]+' / 4380 &nbsp; · &nbsp; '+(loss.n?'The two means differ.':'No extra defect at this setting.'));
 $('bad').disabled=!k;
 for(let [id,U]of [['pull',sep],['unite',all],['old',Q(M[k].U)]])click(id,()=>{let d=+Q(M[k].b);choose(d,+U/(1-d*d));$('root').scrollIntoView()});
 panel()
}
function degrees(){
 let n=val('F'),r=3-opt('bank'),v=opt('fair')?0:2**(3-r)-1;
 set('frank',n);
 let nodes=new Set(C.flat.slice(0,n).flat());
 set('flats',svg(range(286).map(i=>dot([14+20.4*(i%22),14+19*Math.floor(i/22)],7,nodes.has(i)?i<269?teal:red:light)).join(''),256));
 let xy=i=>[82+(i&1)*209+(i>>2)*83,78+(i>>1&1)*142-(i>>2)*50],z='';
 for(let i of range(8))for(let j of [1,2,4])if(i&j)z+=line(xy(i),xy(i^j),j<2**r?teal:light,4);
 for(let i of range(8)){let [x,y]=xy(i);z+=dot([x,y],19,ink)+dot([x,y],17,'white')+txt([x,y+5],i)}
 set('cube',svg(z,256));set('degrees',(285-n)+' flat dimensions + '+v+' address dimensions = <b>'+(285-n+v)+'</b> free after crossing. '+(285-n+v?'Alternatives remain.':'The full counted law follows under these hypotheses.'))
}
function surface(c,t){
 return (261+c)/(1+t)+(17-c)/(1-t)+(8-c)*(1/(2/3+t)+1/(2-t))+c*(1/(2+t)+1/(2/3-t))
}
function gauge(second=false){
 let c=val('att'),t=second===true&&c?+Q(G.second[c][0]):val('shift')/10000;
 if(second===true&&c)$('shift').value=10000*t;
 set('cc',c);set('gg',t.toFixed(7));$('second').disabled=!c;
 let xx=u=>33+(u+.15)*487,yy=v=>218-(Math.min(410,v)-190)*.85;
 let z=line([33,yy(294)],[432,yy(294)],steel)+txt([19,yy(294)+5],294)+line([xx(0),18],[xx(0),215],steel);
 z+=path(seq(u=>{let x=.812*u-.15;return [xx(x),yy(surface(c,x))]},420),teal,2.7);
 for(let a of [0,.2,.4,.6])z+=txt([xx(a),239],a);
 z+=dot([xx(t),yy(surface(c,t))],6,red);
 set('curve',svg(z,254));set('answer','Mass × 294 = <b>'+nice(surface(c,t))+'</b>'+(surface(c,t)>410?' · above plot range':''));
 set('gdata',table([['Labels',269+c],['Plus flat weight',nice(1/(1+t))],['Minus flat weight',nice(1/(1-t))],['Pair reciprocal sum',2],['Pooled reciprocal sum',nice(1.5-t/2)],['Normalized solutions',c?2:1]]));
 set('bracket',c?'Second root t ≈ '+(+Q(G.second[c][0])).toFixed(12)+' · all pair readings survive, the pooled comparison changes.':'No second solution. A positive flat attached to an active address would need nonpositive mass before another normalization.')
}
function setting(k,r){
 let [l,x,y]=r===4381?P.extra:P.masks[r],{fl,y:z}=laws[k],h=+(D.trace[l]<0);
 let at=i=>i<278?fl[P.pure[i]]:i<286?z[1-h][i-278]:z[h][i-286].plus(fl[i-286+17]);
 let p=sum(x.map(at)),q=sum(y.map(at)),U=H(p,q),gap=err(U,Q(M[k].b));
 return {l,x,y,p,q,U,gap}
}
function panel(){
 let k=opt('law'),r=val('record')-1,{l,x,y,p,q,U,gap}=setting(k,r);
 set('num',r+1);
 let pos=i=>[12+i%19*24,13+Math.floor(i/19)*18];
 set('chart',svg(P.cells.map(([i,s],h)=>{let [a,b]=pos(i),on=x.includes(h)||y.includes(h);return dot([a+(s?5:-5),b],on?5.5:4.4,on?s?red:teal:s?'#a2b6bf':light)}).join(''),283));
 let ids=z=>z.map(i=>P.cells[i][0]).join(', ');
 set('rdata',table([['Delay',l],['Plus labels',ids(x)],['Minus labels',ids(y)],['Plus × 294',nice(294*p)],['Minus × 294',nice(294*q)],['Area / π',nice(+U)],['Residual',nice(+gap)],['Crossing',pass(gap.n)]]));
 set('status',P.trials[k][0]+' of 4381 crossings · '+P.trials[k][1]+' of 4382 areas equal the first. '+(r===4381?'This is the additional area question.':''))
}
function acquire(best=false){
 let h=val('horizon'),slots=best===true?[0,1,2,3,4,5,9,10,11,12,13,14,19,35,36,37,38]:range(h+1);
 set('hnum',best===true?'38 · fixed set':h);
 let sig=i=>slots.map(j=>+(D.trace[(i+j)%512]<0)).join('');
 let z='';
 for(let i of range(512)){let x=12+i%32*14,y=10+(i>>5)*12;z+=dot([x,y],5,sig(i)===sig(1)?red:light)}
 set('codes',svg(z,204));
 set('sig',table([['Readings',slots.length],['Distinct signatures',new Set(range(512).map(sig)).size],['Red · same as phase 1',range(512).filter(i=>sig(i)===sig(1)).length],['Phase 41',sig(41)===sig(1)?'collides':'distinct']]))
}
function contact(){
 let j=opt('contact'),u=[100,170],v=[360,170],w=[230,38];
 let z=line(u,w,blue,4)+line(v,w,teal,4)+line(u,v,j?red:light,4);
 [u,v,w].forEach(([a,b],i)=>z+=dot([a,b],26,ink)+dot([a,b],24,'white')+txt([a,b+5],(j===2?[0,269,488]:['x','y','z'])[i]));
 set('triangle',svg(z,204));set('roles',['Moving the reader with the payload keeps x and y on one side. One reciprocal shift survives.','A fixed chart after the turn at x admits the third edge. The return exchanges slots.','With joint raw access row 488 changes sign. Two delays admit the triangle and fix its three reciprocals.'][j])
}
for(let id of ['choice','law'])set(id,M.map(m=>'<option>'+m.name+'</option>').join(''));
each('law test',show);each('F bank fair',degrees);each('att shift',()=>gauge());each('record',panel);
each('choice',()=>{$('law').selectedIndex=opt('choice');show()});
each('horizon',()=>acquire());each('contact',contact);
for(let [id,k]of Object.entries({count:0,tilt:6,unequal:5}))click(id,()=>{$('law').selectedIndex=k;show()});
for(let [id,k]of Object.entries({start:1,tree:4090}))click(id,()=>{$('test').value=k;show()});
click('next',()=>{$('test').value=val('test')%4380+1;show()});click('bad',()=>{$('test').value=1+C.trials[opt('law')][2];show()});
click('second',()=>gauge(true));click('zero',()=>{$('shift').value=0;gauge()});
for(let [id,k]of Object.entries({six:278,mix:279,plus:287,extra:4382}))click(id,()=>{$('record').value=k;panel()});
click('best',()=>{$('horizon').value=38;acquire(true)});
$('law').selectedIndex=6;show();degrees();gauge();acquire();contact();choose(6/7,4/39);
