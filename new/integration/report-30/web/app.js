'use strict'
const id=x=>document.getElementById(x),txt=(x,y)=>id(x).textContent=y,put=(x,y)=>id(x).innerHTML=y,
 on=(x,f)=>id(x).onclick=f,act=(x,b)=>id(x).classList.toggle('on',b),
 D=db.atlas,L=D.lines,E=D.edges,Q=db.bank.Q,ink='var(--ink)',mint='var(--green)',amber='var(--amber)',gray='var(--rule)',sky='var(--blue)',
 sign=x=>x<0?'−':'+', seq=n=>Array.from({length:n},(_,i)=>i),opt=(a,b=a)=>'<option value="'+a+'">'+b+'</option>',
 rect=(x,y,w,h,c,extra='')=>'<rect x="'+x+'" y="'+y+'" rx="3" width="'+w+'" height="'+h+'" fill="'+c+'" '+extra+'/>',
 line=(x,y,z,w,c=gray,r=1)=>'<path d="M'+x+' '+y+'L'+z+' '+w+'" stroke="'+c+'" stroke-width="'+r+'"/>',
 dot=(x,y,r,c)=>'<circle cx="'+x+'" cy="'+y+'" r="'+r+'" fill="'+c+'"/>',
 T=(x,y,v,cls='',a='middle',s=14)=>'<text x="'+x+'" y="'+y+'" text-anchor="'+a+'" class="'+cls+'" style="font-size:'+s+'px">'+v+'</text>',
 B=(x,y)=>Q[x]^Q[y]^Q[x^y],
 eta=(x,y)=>seq(8).reduce((t,i)=>t^(x>>i&1?pop((db.bank.J[i]&y&((1<<i)-1))|(y&(1<<i))):0),0),
 pop=x=>x===0?0:1^pop(x&(x-1)), pc=(a,b)=>((a+1)*10+b+1),
 edge=i=>pc(...E[i]),tr=i=>[...new Set(D.triples[i].flatMap(t=>E[t]))].map(i=>i+1).join('')
let sq=90,index=540,only8=false,undo=false,restore=false,guard=true
for(const k of ['left','right']){put(k,seq(10).map(i=>opt(i,tr(i))).join(''));id(k).onchange=()=>pick(+id('left').value*10+ +id('right').value)}
function pick(n){sq=n;index=n*6;draw()}
function graphs(){
 let s='',l=L[index]
 for(let a=0;a<2;a++){
 let c=a?363:115,lo=a?D.R:D.L,vs=seq(5).map(i=>[c+77*Math.sin(i*Math.PI*.4),84-66*Math.cos(i*Math.PI*.4)])
 const edges=D.triples[a?l.right:l.left]
 E.forEach(([x,y],i)=>{let k=edges.indexOf(i),v=a?l.perm.indexOf(k):k;s+=line(...vs[x],...vs[y],k<0?gray:[sky,mint,amber][v],k<0?1:5)})
 vs.forEach(([x,y],j)=>{s+=dot(x,y,16,'#143a4a')+T(x,y+5,lo[j],'v')})
 }
 put('graphs',s+T(239,76,'edge')+T(239,96,'pairing'))
}
function draw(){
 let l=L[index],s=''
 id('left').value=l.left;id('right').value=l.right
 for(let i=0;i<10;i++){
 s+=T(76+36*i,22,tr(i))+T(37,50+i*36,tr(i))
 for(let j=0;j<10;j++){
 let n=10*i+j,x=59+36*j,y=28+36*i,v=L.slice(6*n,6*n+6).reduce((t,l)=>t+l.loss,0)
 s+=rect(x,y,33,33,v===3?'#743b28':'#164354','data-n="'+n+'" '+(n===sq?'stroke="#f4ff7f" stroke-width="3"':''))+T(x+16.5,y+22,v,v===3?'v a':'v g')
 }}
 put('squares',s+T(235,414,'Bad equations per six-line square · triangle indices'))
 graphs()
 put('lineBtns',seq(6).map(i=>'<button data-i="'+i+'" class="'+(index%6===i?'on':'')+'">L'+(i+1)+'</button>').join(''))
 s=T(7,37,'Grade','v','start')+T(7,90,'Alice','v','start')+T(7,137,'Bob','v','start')
 l.g.forEach((g,i)=>{let x=150+118*i;s+=rect(x-48,9,96,45,'#183d52')+T(x,39,g,'v','middle',22)
 let m=l.alice[i]!==D.bob[g]
 s+=T(x,95,sign(l.alice[i]),m?'a v':'g v','middle',30)+T(x,140,sign(D.bob[g]),'v','middle',30)+T(x,171,m?'miss':'match',m?'a':'g')})
 put('trio',s+line(4,108,470,108))
 txt('result','Product '+sign(l.phase)+'1  ·  '+(l.loss?'one mismatch':'all three match'))
 txt('reason',l.loss?'Alice flips the first sign. Keeping Bob’s three signs would violate her required product.':'The common table already has the required product. Each sign stays the same.')
 route()
}
on('squares',e=>{if(e.target.hasAttribute('data-n'))pick(+e.target.dataset.n)})
on('lineBtns',e=>{if(e.target.dataset.i!==undefined){index=sq*6+ +e.target.dataset.i;draw()}})
on('pinned',()=>pick(90));on('worst',()=>{sq=seq(100).find(i=>L.slice(6*i,6*i+6).filter(l=>l.loss).length===3);index=L.findIndex((l,i)=>Math.floor(i/6)===sq&&l.loss);draw()})
function route(){
 let l=L[index],r=only8?db.operators.cost[1].paths[index]:l.word,word=r.concat([...r].reverse()),m=word.length,
 s='',fails=0,xy=(i,k)=>[37+i*446/m,62+76*k]
 act('all',!only8);act('eight',only8);act('undo',undo)
 txt('lineName','Line '+(index+1)+'  ·  '+r.length+' forward turns')
 for(let i=0;i<=m;i++){
 let x=xy(i,0)[0];s+=T(x,24,i?(i>m/2&&undo?'−':'')+word[i-1]:'start',i>m/2?'a v':'v')
 if(i===m/2)s+=rect(x-19,32,38,209,'#09857422')
 }
 l.g.forEach((g,k)=>{
 let p=g,h=1
 for(let i=0;i<=m;i++){
 let [x,y]=xy(i,k)
 if(i){let a=word[i-1];if(B(a,p)){h*=(-1)**(eta(a,p)^(i>m/2&&undo?1:0));p^=a}}
 if(i<m)s+=line(x,y,xy(i+1,k)[0],y,gray,2)
 s+=dot(x,y,m>8?12:17,h>0?'#d3efe8':'#ffe1cf')+T(x,y+4,sign(h)+p,h>0?'g v':'a v','middle',m>8?12:14)
 }
 if(h<0)fails++
 })
 put('route',s+T(260,266,'Input    →    local product panel    →    returned grade','v')+T(260,288,'Numbers above the paths identify charged lifts.'))
 txt('ending',fails+' wrong signs · '+(undo?'Inverse lifts undo the basis change.':'Forward lifts in reverse order. All grades return.'))
}
on('witness',()=>{index=0;only8=false;undo=false;for(;index<L.length;index++){route();if(!id('ending').innerText.startsWith('0'))break}sq=Math.floor(index/6);draw()})
on('all',()=>{only8=false;route()});on('eight',()=>{only8=true;route()});on('undo',()=>{undo=!undo;route()})
function matrix(el,style,h=30){
 let s='',x0=72,y0=29,w=h+5,black=el==='erasures'
 for(let i=0;i<10;i++){
 s+=T(x0+w*(i+.5)-1,20,edge(i),'v')+T(x0-25,y0+h*(i+.5)+4,edge(i),'v')
 for(let j=0;j<10;j++){
 let x=x0+j*w,y=y0+i*h,g=D.grid[i][j],a=style(g,10*i+j)
 s+=rect(x,y,w-2,h-2,a[0])+T(x+(w-2)/2,y+h*.66,a[1],a[2]+' v','middle',13)
 }}
 put(el,s+T(x0+w*5,y0+10*h+21,black?'Bob signs · edges indexed by vertex pairs':'Grades in the chosen subspace'))
}
function erase(){
 let z=db.completion.turns[id('actor').value],lost=z[0]
 matrix('erasures',(g,i)=>lost.includes(i)?['#fbe2c8',restore?sign(D.bob[g]):'?','a']:['#d0ede7',sign(D.bob[g]),'g'])
 txt('repair',restore?'Erase again':'Recover signs');txt('erased',restore?'100 / 100 recovered':'84 / 100 retained')
 txt('info','Turn '+id('actor').value+' sends hidden grade '+z[2]+' to product grade '+z[1]+'. Six complete '+(new Set(lost.map(i=>i%10)).size===4?'rows':'columns')+' remain. Saturated triangles prescribe each missing sign uniquely.')
}
put('actor',Object.keys(db.completion.turns).map(a=>opt(a)).join(''));id('actor').onchange=erase
on('repair',()=>{restore=!restore;erase()})
function cost(){
 const k=+id('bits').value,cuts=db.reference.cuts,c=cuts[k],t=+id('time').value,b=guard?240:120
 let s='',sp=[0]
 for(const a of c.basis)sp=sp.concat(sp.map(v=>v^a))
 for(let v=0;v<=5;v++){let y=43+v*37;s+=T(47,y+5,(100-10*v)+'%','','end')+line(56,y,572,y)}
 cuts.forEach((d,i)=>{
 let x=86+i*56,y=228-d.best*1.85
 s+=rect(x-20,y,40,229-y,i===k?mint:'#237890')+rect(x-24,12,48,251,'transparent','data-n="'+i+'"')+T(x,y-9,(d.score/2)+'',i===k?'v g':'v')+T(x,254,i,i===k?'g v':'v')+T(x,286,'×'+d.factor,'a v')
 })
 put('steps',s+T(48,254,'bits','','end')+T(48,286,'dim','','end'))
 matrix('known',g=>sp.includes(g)?['#174c49',g,'g']:['#183545','·',''],24)
 txt('basis',c.basis.join(' · ')||'No inputs');txt('acq',c.best+' / 100 signs fixed')
 txt('fraction',k+' bits  ·  '+(c.score/2)+'%');act('vertex',guard)
 let A=BigInt(c.factor)*BigInt(b)**BigInt(t)
 txt('price',A.toLocaleString('en-US'));txt('formula','Alice  ·  '+c.factor+' × '+b+'^'+t+' dimensions')
 txt('qubits',(A-1n).toString(2).length+' qubits')
}
put('time',seq(24).map(i=>opt(i+1)).join(''));id('time').value=2;id('time').onchange=cost;id('bits').oninput=cost
on('vertex',()=>{guard=!guard;cost()});on('steps',e=>{if(e.target.dataset.n!==undefined){id('bits').value=e.target.dataset.n;cost()}})
function point(z){
 const l=c=>1/(z-c)
 function abc(g){
 let u=g(4),d=(g(20)-u)/8
 return [u+(g(100)-u)/16+d*5/9,u+(g(-4)-u)/2+d*4/9,2*Math.sqrt(5)*d/9]
 }
 let [a,b,h]=abc(l),u=Math.hypot(a-b,2*h),m=(a+b+u)/2,[x,y,w]=abc(c=>l(c)**2)
 let F=m*m/((x+y+((a-b)*(x-y)+4*h*w)/u)/2)
 return [F,.5+(z-F/m)/200,z]
}
function at(F){
 if(F<=.0625)return [.0625,1,100]
 if(F>=1)return [1,.5+(6+Math.sqrt(244)/3)/200,0]
 let l=100,h=100000
 for(let i=0;i<55;i++){let m=(l+h)/2;if(point(m)[0]<F)l=m;else h=m}
 return point((l+h)/2)
}
function curve(){
 let F=+id('fid').value/10000,[f,p,z]=at(F),X=x=>66+498*x,Y=y=>341-(y-.5)*600,s=''
 for(let i=0;i<=5;i++)s+=line(66,Y(.5+.1*i),564,Y(.5+.1*i))+T(56,Y(.5+.1*i)+5,50+i*10+'%','','end')+T(X(i/5),362,(i/5).toFixed(1))
 s+=T(314,387,'Required local overlap with the pure frame','v')
 s+=line(66,Y(14/15),564,Y(14/15),amber,1.5)+T(555,Y(14/15)-9,'Classical free answers  ·  14/15','a','end',13)
 let coords=seq(251).map(i=>{let [f,p]=at(.0625+.9375*i/250);return X(f)+','+Y(p)})
 s+='<polyline points="'+coords.join(' ')+'" stroke="var(--green)" stroke-width="4" fill="none"/>'
 for(const [z,a,b] of db.frontier.numerical)s+=dot(X(a),Y(b),4,sky)
 s+=line(X(f),Y(p),X(f),342,ink,1)+dot(X(f),Y(p),8,ink)+dot(X(f),Y(p),4,'white')
 put('plot',s);txt('fout',F.toFixed(4));txt('pay',(100*p).toFixed(4)+'%')
 txt('dual',F===1?'Pure endpoint · spectral limit':F===.0625?'Top Bell eigenstate · score 1':'Supporting parameter z ≈ '+z.toFixed(5))
 txt('constraint',F===1?'Alice is pure. Bob can optimize his own state but cannot share any entanglement with her.':'The native score crosses 14/15 at a local overlap between 0.354280380 and 0.354280381. The upper envelope is attainable throughout.')
}
put('bands',[100,20,4,-4,-20].map((c,i)=>T(43,18+i*31,c,'v','end')+rect(55,5+i*31,db.orbit.spectrum[c]*2.15,16,c===100?amber:mint)+T(64+db.orbit.spectrum[c]*2.15,18+i*31,db.orbit.spectrum[c],'v','start')).join(''))
id('fid').oninput=curve
for(const [i,v] of [['bell',625],['middle',5000],['pure',10000]])on(i,()=>{id('fid').value=v;curve()})
draw();erase();cost();curve()
