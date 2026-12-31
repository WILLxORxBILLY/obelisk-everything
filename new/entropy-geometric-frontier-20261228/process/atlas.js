
const W37=@stationary@,P=@pull@,O=@descent@,Z=@audit@,V=@visits@,Q=@rounds@;
const get=i=>$(i).value, assign=(i,x)=>$(i).value=x, sum=ar=>ar.reduce((a,b)=>a+b,0),
 mix=c=>sum(c.map(([a,b])=>4*a*b/(a+b)))/sum(c.flat()),
 rect=(x,y,w,h,c)=>'<rect x="'+x+'" y="'+y+'" width="'+w+'" height="'+h+'" fill="'+c+'"/>',
 orbit=x=>O.orbits.find(c=>c.includes(x)),col=[teal,blue,gold], rec=()=>O.records[val('rec')];
set('rec',O.records.map((r,i)=>'<option value="'+i+'">'+(i+1)+' · '+r.action.length+' labels</option>').join(''));assign('rec',9)
let current,activeCells;
function readout(){
 let j=get('lawsel'),key=get('sign'),phase=['phase','big','count','raw'].includes(j),full=phase&&j!='phase',
 A=full?8:1,f=full?(j=='raw'?1:512):0,M={},L=rec().labels;
 $('lab').querySelector('[value=phase]').disabled=!phase;
 if(!phase&&get('lab')=='phase')assign('lab','clean')
 let l=get('lab'),source=phase?P.X:j=='orbit'?orbit(val('seed')):range(64).filter(x=>Z.laws[j][x])
 source.forEach((x,i)=>{
   let t=par(x&(key=='h'?51:1)),k={e:inc(x),clean:'All',colour:L[x],tag:P.tags[x],hit:par(x&60)?'Hit':'Refused',both:par(x&15)+2*par(x&60),phase:i%2,full:t?'−':'+'}[l];
   (M[k]??=[0,0])[t]++
 })
 let c=Object.values(M),w=source.length,n=A*w+286*f,mu=sum(c.map(([a,b])=>a-b)),d=Math.abs(A*mu+252*f)/n,u=A*w/n*mix(c),r2=d*d+u,C=A*sum(c.map(([a,b])=>(a+b)*g((a-b)/(a+b))))/n;
 let graph=c.length<=6?c.map((r,i)=>{
    let h=i*35,y=h+16,a=313*r[0]/sum(r)
    return txt([5,y+5],Object.keys(M)[i],'start')+rect(92,y-9,a,18,teal)+rect(92+a,y-9,313-a,18,red)+line([248.5,y-11],[248.5,y+11],ink,1.1)
 }).join(''):''
 set('cellBars',(graph?svg(graph,35*c.length):'')+'<p class="note">Teal is positive. Rust is negative. Each bar is normalized separately.</p>')
 set('cells',table([['Cell','+','−','Mean','Bits'],...c.map(([a,b],i)=>[Object.keys(M)[i],a,b,frac(a-b,a+b),fmt(g((a-b)/(a+b)))])]))
 set('cell',Object.keys(M).map((e,i)=>'<option value="'+i+'">'+e+'</option>').join(''))
 activeCells=c;plane()
 let resid=3*r2*r2-64*u
 set('read',stats([['Depth d',fmt(d)],['U',fmt(u)],['r²',fmt(r2)],['Axial H',fmt(g(d))],['Spectral S',fmt(g(Math.sqrt(r2)))],['Conditional C',fmt(C)]]))
 set('context',({raw:'One unit per word, before any production.',count:'512 units per inert flat, one per active word.',big:'150,528 accepted units in the limiting ratio. 111,615 range refusals are excluded.',phase:'One active address, complete forward lap.',orbit:'Projected D orbit through '+val('seed')+'. Change the seed in section 05.',all:'All nonzero profiles after convergence. Flat seeds have vanished in the limit.',hit:'32 nonzero profiles pass mask 60. Refusals excluded.',silent:'31 nonzero profiles fail mask 60.'})[j]+' '+(full?'Eight active addresses. ':'')+'3r⁴ − 64U = '+fmt(resid)+'. '+(Math.abs(resid)<1e-9?'The scalar equation holds.':'Off the crossing.'))
 current=[d,d===1?0:Math.abs(d-6/7)<1e-12&&Math.abs(u-4/147)<1e-12?4/39:Math.min(1,u/(1-d*d))]
}
function plane(){
 let [a,b]=activeCells[val('cell')],m=(a-b)/(a+b),t=Math.acos(m),C=[217,116],T=x=>[217+92*Math.cos(x),116+92*Math.sin(x)]
 set('plane',svg(line([80,116],[354,116],light)+line([217,10],[217,224],light)+path(seq(x=>T(x*tau)),light,1.4)+line(C,T(0),ink,2)+dot(T(0),4,ink)+(a*b?path(seq(x=>T(x*t)),teal,3)+line(C,T(t),teal,2.5)+dot(T(t),5,teal):txt([165,84],'Pure'))+txt([332,107],'1')+txt([245,222],'residual','start'),237))
 set('quarter',a*b?'Defect '+frac(4*a*b,(a+b)**2)+' · '+(a==b?'90° quarter turn':(t*360/tau).toFixed(3)+'° clockwise'):'Pure cell · no residual plane.')
}
each('lab lawsel sign',readout);each('cell',plane)
function setup(law,label){assign('lawsel',law);assign('lab',label);assign('sign','h');assign('rec',9);reuse()}
click('crossB',()=>setup('count','clean'));click('lost',()=>setup('all','colour'));click('back',()=>setup('hit','colour'));click('clock',()=>setup('count','phase'))
click('project',()=>{choose(...current);$('root').scrollIntoView()})
function plot(lines,xlabel,lo=-1,hi=1,labels=['0','½','1']){
 let p=(x,y)=>[58+x*378,225-204*(y-lo)/(hi-lo)]
 return svg(range(5).map(i=>{let y=lo+(hi-lo)*i/4;return line(p(0,y),p(1,y),light)+txt([49,p(0,y)[1]+4],+y.toFixed(2),'end')}).join('')+
 lines.map(([points,c,w=2.2])=>path(points.map(a=>p(...a)),c,w)+dot(p(...points.at(-1)),4,c)).join('')+labels.map((x,i)=>txt([p(i/2,0)[0],248],x)).join('')+txt([244,277],xlabel),293)
}
function growth(){
 let t=val('level'),curve=Q[get('rule')],q=curve[t];set('timeN',t);
 set('shares',svg(q.p.map((v,i)=>rect(15+6.83*i,224-v*5900,5.65,v*5900,par((i+1)&51)?red:teal)).join('')+
 line([11,224-5900/63],[449,224-5900/63],blue,1.4)+txt([228,27],'Blue rule · 1/63')+txt([229,252],'Profiles 1 through 63', 'middle'),273))
 set('total',q.bits+' bits for the nonzero total · K = '+q.k.toFixed(9)+' · mean of mask 51 = '+fmt(sum(q.p.map((a,i)=>a*(1-2*par((i+1)&51))))))
 set('kp',plot([[curve.map((a,i)=>[i/10,Math.log10(a.k-1)]),light],[curve.slice(0,t+1).map((a,i)=>[i/10,Math.log10(a.k-1)]),blue]],'log₁₀(K − 1) at successive steps',-5,1.5,['0','5','10']))
 set('exact','Nonzero total<br>'+q.mass+'<br>Positive<br>'+q.ab[0]+'<br>Negative<br>'+q.ab[1])
 let k=val('batch'),vs=V.batches[k-1];set('batchN',k)
 set('partial',plot([[[[0,-1/63],[1,-1/63]],blue,1],[vs,red]],'Fraction of the final inventory',-1,1))
 set('peak','At the end of the first sign group the running mean is '+fmt(vs[2][1])+'. At the end of the same batch it is '+fmt(vs[3][1])+'. Lines join the actual cuts.')
}
each('level rule batch',growth);let timer;
function stop(){clearInterval(timer);timer=null;set('grow','Play levels')}
click('grow',()=>{if(timer)return stop();if(val('level')===10)assign('level',0);growth();set('grow','Pause');timer=setInterval(()=>{assign('level',val('level')+1);growth();if(val('level')===10)stop()},690)})

function walk(){
 let i=val('edge'),k=val('blocks'),j=(i+1)%512,coord=x=>[13+x%32*14,13+Math.floor(x/32)*14]
 set('edgeN',i+' → '+j);set('blocksN',k)
 set('grid',svg(range(512).map(x=>dot(coord(x),5.3,P.h[x]?red:teal)).join('')+[i,j].map(x=>dot(coord(x),7,ink)+dot(coord(x),3,'white')).join('')+txt([229,252],'Phase order, left to right · four-slide sign'),269))
 let B=n=>n*(n+1)*(2*n+1)/6,T=n=>1536*n+2*B(n),mean=(ar,n)=>2*(1-ar[i]-ar[j])*B(n)/T(n)
 set('neighbours',table([['Phase','Window','X','Visits'],...[i,j].map(x=>[x,P.raw[x],P.X[x],B(k)+3*k])]))
 set('bias',plot([[[[0,0],[1,0]],ink,1.5],...[P.t,P.h].map((ar,z)=>[range(k).map(n=>[(n+1)/k,mean(ar,n+1)]),z?teal:red,z?2:5])],'Completed blocks',-1,1,[0,k/2,k]))
 set('biasN',T(k).toLocaleString('en-US')+' steps · '+k+' net laps.<br>Teal · four slides '+fmt(mean(P.h,k))+'<br>Rust · original '+fmt(mean(P.t,k))+'<br>Signed edge means both zero. Curves can coincide.')
}
$('grid').onclick=e=>{let r=$('grid').querySelector('svg').getBoundingClientRect(),x=Math.round(((e.clientX-r.x)*460/r.width-13)/14),y=Math.round(((e.clientY-r.y)*269/r.height-13)/14);if(x>=0&&x<32&&y>=0&&y<16){assign('edge',32*y+x);walk()}}
click('same',()=>{assign('edge',36);walk()});click('opp',()=>{assign('edge',4);walk()});each('edge blocks',walk)
function reuse(){
 let x=val('seed'),f=rec().labels,K=rec().action,n=K.length;
 set('seedN',x);set('orbs',svg(O.orbits.map((c,j0)=>c.map((v,i)=>{let a=[28+i*53,17+31*j0];return (x===v?dot(a,16,red):'')+dot(a,13,col[f[v]])+'<text text-anchor="middle" x="'+a[0]+'" y="'+(a[1]+5)+'" style="fill:white;font-size:13px">'+v+'</text>'}).join('')).join(''),382))
 set('move','From '+x+' the sign is '+(par(51&x)?'negative':'positive')+' on all '+orbit(x).length+' states of this orbit. Colour update '+K.map((r,i)=>i+' → '+r).join(' · ')+'.')
 let C=range(n).map(()=>range(n).fill(0));P.X.forEach((y,i)=>C[f[y]][f[P.X[(i+1)%512]]]++)
 set('next',table([['now ↓ / next →',...range(n)],...C.map((c,i)=>[i,...c])])+'<p class="note">'+(n===1?'The constant label descends.':'Every pair occurs. The colour alone cannot predict its own successor.')+'</p>')
 let a=Z.records[val('rec')];set('ulist',bars([['512 phases',mix(a.phase),teal],['63 meanings',mix(a.all),red],['Hit',mix(a.hit),blue],['Refused',mix(a.silent),gold]]))
 let bill=r=>[r.lower,r.tourCost,r.listed]
 set('tour',table([['Report','Stationary','One tour','Installed'],['Six bits',...bill(W37[0])],['Colour '+(1+val('rec')),...bill(W37[2+val('rec')])]]))
 let k=val('rank');set('rankN',k);set('spaces',table([['Property','Count'],...Z.ranks[k].map((n,i)=>[['All spaces','Uniform tag · phase','Uniform tag · 63','Fixed tag','Uniform tag · hit','Fair sign · phase','Fair sign · hit','D descends'][i],n])]))
 readout()
}
each('rank rec seed',reuse);click('readrec',()=>{assign('lab','colour');assign('sign','h');assign('lawsel','count');readout();$('law').scrollIntoView()})
function chart(){
 let a=val('aa'),p=val('pp'),i=P.raw.indexOf(p);set('aN',a);set('pN',p)
 let mes=a==0&&p==0?'Zero has no positive production.':a<1||a>294?'Outside the name range. The attempted read is refused.':a<=286?'Flat name '+(a-1)+' · sign '+(a<=269?'+':'−')+'. All 512 windows report the same inert word. Only p = 0 was seeded.':'Active name '+(a-1)+' · phase '+i+' · X = '+P.X[i]+' · original '+(P.t[i]?'−':'+')+' · four-slide '+(P.h[i]?'−':'+')+'. This word was seeded once.'
 set('explain',mes)
 set('fields',svg([['Name a',a],['Window p',p]].map(([lab,v],j)=>txt([4,38+63*j],lab,'start')+range(9).map(k=>{let x=107+39*k,y=32+63*j;return dot([x,y],14,(v>>(8-k))&1?teal:steel)+'<text style="fill:white" x="'+x+'" y="'+(y+5)+'" text-anchor="middle">'+(v>>(8-k)&1)+'</text>'}).join('')).join('')+range(9).map(k=>line([107+39*k,47],[107+39*k,79],blue,1.5)).join('')+txt([233,138],'B((a,p),(b,q)) = a · q + b · p'),158))
}
each('aa pp',chart);for(let[id,n]of [['flat',7],['active',287],['refusal',422]])click(id,()=>{assign('aa',n);chart()})
function inc(x){return P.D.reduce((r,c,i)=>r^((x>>i&1)?c:0),x)}
function identify(){
 const n=val('diff'),xs=[5,9,16,18,0].slice(0,n),e=xs.map(i=>inc(P.X[i])),A=range(64).filter(x=>x&&e.every(y=>!par(x&y)))
 set('diffN',n);set('pivots',table([['Phase','X','X ⊕ DX','Mask 3 of change','Mask 51 of X'],...xs.map((u,i)=>[u,P.X[u],e[i],par(3&e[i]),P.h[u]])]))
 set('leak',A.length+(A.length===1?' nonzero mask remains':' nonzero masks remain')+(A.length<9?' · '+A.join(', '):'')+'. Retaining each change on its marked row discloses the sign. A whole lap gives the same final span regardless of its start.')
}
each('diff',identify);identify();reuse();growth();walk();chart()
