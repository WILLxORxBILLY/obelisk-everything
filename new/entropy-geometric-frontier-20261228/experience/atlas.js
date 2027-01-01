
;(()=>{
const A=@charge@,F=@limits@,K=@geometry@,E=@edges@,R=@roles@,J=@seeds@;
const opt=id=>$(id).selectedIndex, target=()=>A[val('dim')];
let flip=0,captured=false,a=1,b=-1,choice=0,coords;
function showsum(){
 let t=target(),q=2**val('dim'),[y,p,h,r,s]=t.sample[opt('yN')];
 if(flip){r^=y;s^=y}
 let u=[[85,55],[85,212],[365,55],[365,212]],c=flip?red:blue;
 let graph=line(u[0],u[1],teal,3)+line(u[2],u[3],teal,3)
 for(let x of [0,1])for(let y of [2,3])graph+=line(u[x],u[y],c,flip?3:1.2)
 graph+=[p,h,r,s].map((v,i)=>dot(u[i],24,light)+txt([u[i][0],u[i][1]+5],v)).join('')
 graph+=txt([41,136],'⊕ '+y)+txt([416,136],'⊕ '+(t.w^y))+txt([225,26],flip?'All four cross hits':'All four silent')+txt([225,267],'Volume '+t.w+'     /     same second sum')
 set('pairs',svg(graph,282));set('rp','First pair '+p+', '+h+'  ·  second '+r+', '+s+'  ·  Z = '+(flip?'−1':'+1'))
 set('price',stats([['Acts',q*(q-1)],['Pairs',t.labels.length*q/4],['Bits',t.labels.length*q/8]]))
 set('late',captured?'Authenticated probe assumed. B('+p+', '+r+') = '+flip+'. A literal phase test needs a separate reference.':'XOR-only record · both signs possible. Worst-case error ≥ ½ even with random guessing.')
 set('take',captured?'Hide the cross bit':'Read the cross bit')
}
click('swap',()=>{flip^=1;showsum()});click('take',()=>{captured=!captured;showsum()});each('yN',showsum)
function load(){set('yN',target().labels.map(v=>'<option>'+v+'</option>').join(''));showsum();render()}
function render(){
 const rr=K[val('dim')],packet=choice===2,two=!choice;
 let m=two?[a,b]:packet?[...Array(269).fill(1),...Array(17).fill(-1),...Array(8).fill(0)]:rr.neg.map(i=>1-2*i/rr.den)
 let d=two?Math.abs(a+b)/2:6/7,U=two?1-(a*a+b*b)/2:4/147,r=two?1-((a-b)/2)**2:16/21,C=sum(m.map(g))/m.length
 coords=[d,two&&d===0&&Math.abs(r-.5)<1e-10?.5:two?(d>=1?0:U/(1-d*d)):4/39]
 let pt=(d,r)=>[48+380*d,237-207*r];
 set('region',svg(path([...seq(x=>pt(x,2*x-x*x)),pt(0,1),pt(0,0)],teal,1,1,'#d9eeea')+path(seq(x=>pt(x,(1+x*x)/2)),gold,2)+path(seq(x=>pt(Math.sqrt(x-3*x*x/64),x)),red,2)+line(pt(0,0),pt(1,0))+line(pt(0,0),pt(0,1))+dot(pt(6/7,16/21),7,red)+dot(pt(d,r),5,ink)+txt([20,35],'r²')+txt([48,258],'0')+txt([428,258],'1')+txt([240,258],'Depth d')+txt([159,62],'Two-label range')+txt([232,284],'Gold · equal variance      Rust · shell'),295))
 set('interpret',two?'Two acquired means':packet?'Packet · 294 named cells':'Seven periods · '+m.length+' sums')
 let sizes=[m.filter(v=>v==1).length,m.filter(v=>v==-1).length,m.filter(v=>Math.abs(v)<1).length]
 set('shares',two?bars([['Cell 0 · plus',(1+a)/2,teal],['Cell 1 · plus',(1+b)/2,teal]]):table([['Pure +','Pure −','Mixed'],sizes]))
 set('st38',stats([['Depth',fmt(d)],['U',fmt(U)],['r²',fmt(r)],['S',fmt(g(Math.sqrt(r)))],['C',fmt(C)],['S + C',fmt(g(Math.sqrt(r))+C)]]))
 set('ex38',two?'Equal shares on the two labels. '+(d===0&&Math.abs(r-.5)<1e-10?'Exact limiting equilibrium. Irrational biases require an infinite history.':'Offsets in the sliders parameterize countermodels.'):
 'Same coordinates d = 6/7, U = 4/147, r² = 16/21. '+(packet?'Each active cell is fair.':'C exceeds 4/147. Keeping the first sum is different from keeping an original name.'))
 for(let [key,v] of [['a',a],['b',b]]){assign('c'+key,v*1000);set(key+'s',two?fmt(v):'inactive')}
}
each('ca cb',()=>{a=val('ca')/1000;b=val('cb')/1000;choice=0;render()});each('dim',load)
for(let [id,v] of [['Smax',1],['Cmax',0],['bothPeak',Math.SQRT1_2]])click(id,()=>{a=v;b=-v;choice=0;render()})
click('match',()=>{choice=1;render()});click('actual',()=>{choice=2;render()});click('jump',()=>{choose(...coords);$('root').scrollIntoView()});load()
function star(){
 let j=J[opt('starN')],i=val('ix'),x=P.X8[i],p=j.seeds[x];set('ixTxt',i+' · X = '+x)
 set('SeedTable',table([['Grade','Hit phases'],...Object.entries(j.seeds).map(([a,b])=>[a==x?'→ '+a:a,b.length?b.join(', '):'absent'])]))
 set('opener','Marks '+j.G.join(', ')+'. '+(p?'This tapped grade can open the specified silent mate if transferred.':'Adding this grade alone cannot open that mate.'))
 let h=j.hits[1];set('starBars',bars([['Positive · '+h[0],h[0]/256,teal],['Negative · '+h[1],h[1]/256,red],['Defect U',h[0]*h[1]/16384,blue],['C bits',g((h[0]-h[1])/256),gold]]))
}
each('starN ix',star);click('vol',()=>{let j=J[opt('starN')];assign('ix',j.seeds[j.w][0]);star()})
click('nextSeed',()=>{let j=J[opt('starN')],i=val('ix');do{i=(i+1)%512}while(!j.seeds[P.X8[i]]);assign('ix',i);star()});star()
function paid(){
 let [rank,frame]=get('frame').split(' '),z=R[rank].frames[frame].stages,i=val('pre'),k=opt('policy'),w=0,t=0,pts=[],grid=''
 $('frame').disabled=k===0||k===2;set('pn',i);
 for(let j=0;j<512;j++){
    let q=z[j],n=[1,rank==='6'?E.g[j]:par(q.X&((22^41^73^134^97^146^148^104))),E.records[0].pay[j],+(q.M[15]>0),q.M[15],sum(q.hits)][k]
    let pt=[12+j%32*14,10+Math.floor(j/32)*14]
    if(j==i)grid+=dot(pt,7,ink)+dot(pt,6,'#fff')
    grid+=dot(pt,n?Math.min(5.4,3.75+.18*n):2.1,!n||j>i?light:q.s==1?teal:red)
    if(j<=i){w+=n;t+=n*q.s;if(w)pts.push([24+j*.795,102-t*81/w])}
 }
 set('grid38',svg(grid,231));set('prefix',svg(line([24,21],[24,183],steel)+line([24,102],[432,102],light,2)+path(pts,blue,1.65)+(w?dot(pts.at(-1),4,red):'')+txt([11,26],'+1')+txt([11,188],'−1')+txt([24,206],'0')+txt([432,206],'511')+txt([228,206],'Departure phase'),216))
 set('pay38',stats([['Positive',(w+t)/2],['Negative',(w-t)/2],['U',w?fmt(1-(t/w)**2):'—'],['C bits',w?fmt(g(t/w)):'—']]))
 set('reason',(['Every phase once.','The unit actually changes the tapped profile. Frame choice leaves this hit unchanged.','Two extra comparison masks. Both directions cancel on every paid edge in rank six.','At least one independent pair has four cross hits.','Count every ordered all-one pair, including the reverse order.','All first, middle and last changes, counted separately.'])[k]+' '+(w?'The retained cell is the active name.':'No exposure.'))
}
each('policy frame pre',paid);paid()
let tid=null
function stop38(){clearInterval(tid);tid=null;set('watch','Play')}
click('watch',()=>{if(tid)return stop38();if(val('pre')===511)assign('pre',0);paid();set('watch','Pause');tid=setInterval(()=>{assign('pre',Math.min(511,val('pre')+4));paid();if(val('pre')===511)stop38()},75)})
click('lap',()=>{stop38();assign('pre',511);paid()})
function rare(){
 let j=val('stage38')-1,[k,n,p,x,y,lam]=F.stages[j],inside=p/n,bias=(x-y)/(+x+ +y);
 set('k38',k.toLocaleString('en-US'))
 set('grow38',bars([['Inside twelve',inside,teal],['Positive hits',x/(+x+ +y),blue]]))
 set('growtxt',table([['Population',n],['Positive hit',x],['Negative hit',y]])+'<p class="note">Support · '+F.support.join(', ')+'</p>')
 let pt=(x,y)=>[27+16*x,201-165*y]
 set('curve38',svg(line(pt(0,0),pt(25,0),steel)+line(pt(0,1),pt(25,1),light)+line(pt(j,1),pt(j,-.07),steel)+[teal,red].map((c,i)=>{let pts=F.stages.map(([k,n,p,x,y],t)=>pt(t,i?(x-y)/(+x+ +y):p/n));return path(pts,c,2)+dot(pts[j],5,c)}).join('')+txt([11,40],'1')+txt([11,205],'0')+txt([28,230],'1')+txt([427,230],'26')+txt([220,230],'Stage exponent j'),241))
 set('late38','Teal · population on the twelve. Rust · historical hit bias '+fmt(bias)+'. Both tend to one while the worst service ratio approaches two thirds. Totals are exact, graphs rounded.')
}
each('stage38',rare);rare()
})()

;(()=>{
const A=@axis@, read=()=>A[$('starN').selectedIndex];
function win(){
 let m=read(),p=val('from38'),k=m.starts[p];
 set('phase38',p+' · volume '+m.w);set('hist38',svg(range(16).map(i=>{let n=m.starts.filter(v=>v==i+1).length;return rect(14+27*i,176-n,22,n,k==i+1?red:teal)+txt([25+27*i,170-n],n)+txt([25+27*i,195],i+1)}).join('')+txt([226,220],'Number of consecutive phases'),236))
 set('win38',k+' taps through phase '+((p+k-1)%512)+'. Profiles '+range(k).map(i=>P.X8[(p+i)%512]).join(', ')+'. Closure permits a true axis. No firing or transfer is automatic.')
 set('joint38',table([['Read','True · 15','Exceptional · 45'],['One axis','8/15','24/45'],['Two both hit','4/15','16/45'],['Old edge','8/15','16/45']]))
 set('five38','Exceptional subset for volume '+m.w+' · phases '+m.phases.join(', ')+' give '+m.inputs.join(', ')+'. The complete closure lacks every true axis despite inconsistent quadratic equations.')
}
$('starN').addEventListener('input',win);each('from38',win);click('worst',()=>{let a=read().starts;assign('from38',a.indexOf(Math.max(...a)));win()});win()
})()
