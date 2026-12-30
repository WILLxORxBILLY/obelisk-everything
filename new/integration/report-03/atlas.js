;(()=>{
const {front,tests,controls}=D.three, mid=a=>(a[0]+a[1])/(2*front.scale), pts=front.points
let full=false,msk=3
function frontier(){
 let idx=+$('design').value,sel=pts[idx],f=full
 let xmin=f?0:.24,xmax=f?1:.48,ymin=f?1.26:1.269,ymax=f?1.56:1.286
 let X=x=>70+425*(x-xmin)/(xmax-xmin),Y=y=>296-256*(y-ymin)/(ymax-ymin)
 let s=text(70,22,'Cost · bits per update','em',14,'start')
 for(let a of f?[1.27,1.34,1.41,1.48,1.55]:[1.27,1.274,1.278,1.282,1.286])s+=line(70,Y(a),495,Y(a),light)+text(61,Y(a)+4,a.toFixed(3),'',13,'end')
 for(let a of f?[0,.2,.4,.6,.8,1]:[.24,.3,.36,.42,.48])s+=text(X(a),318,a.toFixed(2),'',13)
 s+=text(280,344,'Unused sign · conditional bits','em',14)
 s+=rect(70,Y(hi)-1,425,Math.max(3,Y(lo)-Y(hi)+2),'#a9c5fa',0)
 let cy=Y(mid(front.classic)),[left,right]=front.optimumEta.map(mid)
 s+=line(X(left),cy,X(right),cy,rust,4)+dot(X(left),cy,5,rust)+dot(X(right),cy,5,rust)+text(f?X(right)+25:X(left)-4,cy-13,'Classical minima','hot',12,'start')
 let a=pts.map(t=>[mid(t.eta),mid(t.C)]).reverse(),b=[D.physical.eta,hi]
 a.push(b,[1,1+D.physical.delta])
 s+='<defs><clipPath id="tradeclip"><rect x="65" y="34" width="436" height="268"/></clipPath></defs><g clip-path="url(#tradeclip)">'
 a.forEach(([e,c],i)=>{
  if(i)s+=line(X(a[i-1][0]),Y(a[i-1][1]),X(e),Y(c),green,1.8)
  s+=dot(X(e),Y(c),4,i==pts.length?blue:green)
 })
 s+=dot(X(mid(sel.eta)),Y(mid(sel.C)),8,'none',ink)+'</g>'
 if(!f)s+=text(X(.378),Y(hi)-12,'Coupled','em',12,'start')
 svg('frontPlot',520,354,s,'Achievable quantum cost pairs and classical equality interval')
 $('near').setAttribute('aria-pressed',!f);$('far').setAttribute('aria-pressed',f)
 $('designNum').textContent=(idx+1)+' / 10'
 $('costBox').textContent='C = '+mid(sel.C).toFixed(9)+'   ·   e = '+Math.max(0,mid(sel.eta)).toFixed(9)+'   ·   q = ('+sel.q.join(', ')+') / 1000'
 let z=sel.spectra.map(g=>g.map(mid).reverse()),l=Math.max(...z.flat()),q=''
 for(let h=0;h<=4;h++)q+=line(54,167-34*h,505,167-34*h,light)+text(48,171-34*h,(h*l/4).toFixed(3),'',12,'end')
 z.forEach((g,k)=>g.forEach((v,i)=>q+=rect(58+28*i+8*k,167-136*v/l,7,136*v/l,[green,blue,rust][k],1)))
 for(let i of [1,4,8,12,16])q+=text(40+i*28,186,i)
 svg('flagSpectrum',520,213,q+text(278,207,'Eigenvalue index · largest first','',13),'Signal, row and mean spectra')
}
$('near').onclick=()=>{full=false;frontier()}
$('far').onclick=()=>{full=true;frontier()}
$('design').oninput=()=>{if(+$('design').value>4)full=true;frontier()}
for(let a of front.assignments)$('rule').add(new Option(a.rule,a.rule))
$('rule').value='0011'
function rules(){
 let a=front.assignments.find(t=>t.rule==$('rule').value),s=''
 let groups={}
 for(let v of front.assignments){let k=v.d+':'+mid(v.eta).toFixed(5);(groups[k]??=[]).push(v)}
 for(let k of [0,.25,.5,.75,1])s+=line(55,165-135*k,492,165-135*k,light)+text(48,169-135*k,k.toFixed(2),'',12,'end')
 for(let g of Object.values(groups))g.forEach((v,j)=>s+=dot(275+175*v.d+16*(j-(g.length-1)/2),165-135*mid(v.eta),a===v?7:5,a===v?rust:green))
 for(let k of [-1,0,1])s+=text(275+175*k,189,'d = '+k,'em',14)
 svg('rulesPlot',518,199,s+text(55,14,'Unused bit contribution','em',12,'start'),'Per-label unused information by assignment contrast')
 $('ruleBox').textContent='Contrast '+a.d+'  ·  '+a.pairs.length+' merged pairs  ·  '+mid(a.eta).toFixed(8)+' bit'
}
function tape(){
 let data=controls.telescope[$('tape').value],s=''
 for(let n of [0,4,8,12,16])s+=line(35,188-10*n,505,188-10*n,light)+text(27,192-10*n,n,'',13,'end')
 data.forEach(([total,inc,e],j)=>{
  let x=56+94*j
  s+=rect(x,188-10*total,55,10*total,green,3)
  if(e)s+=rect(x,188-10*total,55,10*e,'#fabd8e',1)
  s+=text(x+28,182-10*total,total,'em',14)+text(x+28,209,'Step '+(j+1),'',13)
 })
 svg('tapePlot',520,222,s+text(35,15,'Bits in tape · peach marks a new unused bit','em',13,'start'),'Conditional tape entropy in bits')
 $('tapeBox').textContent='Steps 2–5   ·   mean cost '+((data[4][0]-data[0][0])/4).toFixed(2)+'   ·   mean split '+(data.slice(1).reduce((s,x)=>s+x[2],0)/4).toFixed(2)
}
function graph3(){
 let k=$('scenario').value,rec=tests.cases[k],n=rec.menus.length
 let s='<defs>'+[green,rust].map((color,i)=>'<marker id="arr3'+i+'" markerWidth="7" markerHeight="7" refX="6" refY="3.5" orient="auto"><path d="M0,0 L7,3.5 L0,7 Z" fill="'+color+'"/></marker>').join('')+'</defs>'
 let pos=n==2?[[113,100],[391,100]]:k=='return'?[[80,106],[251,106],[433,106]]:[[92,47],[92,146],[397,97]]
 rec.letters.forEach((f,m)=>f.forEach((j,i)=>{
   if(j<0)return
   let [x,y]=pos[i],[u,v]=pos[j],a=Math.atan2(v-y,u-x),dx=32*Math.cos(a),dy=32*Math.sin(a)
   let d=i==j?'M'+(u-22)+' '+(v-22)+'c-55 -71 99 -71 44 0':'M'+(x+dx)+' '+(y+dy)+'L'+(u-dx)+' '+(v-dy)
   if(k=='return'&&i!=j)d='M'+(x+dx)+' '+y+' Q'+((x+u)/2)+' '+(i==1?45:167)+' '+(u-dx)+' '+v
   s+='<path d="'+d+'" fill="none" stroke="'+[green,rust][m]+'" stroke-width="2" marker-end="url(#arr3'+m+')"/>'
   if(i!=j)s+=text((x+u)/2,(y+v)/2+(k=='return'?(i==1?-39:46):-10),'a','em',13)
   else s+=text(x+52,y-46,m?'b':'a','em',13)
 }))
 pos.forEach(([x,y],i)=>{let b=Object.keys(rec.menus[i])[0];s+=dot(x,y,30,light,ink)+text(x,y+5,b+' '+rec.menus[i][b],'em',14)})
 svg('promiseGraph',510,192,s,'Legal graph with terminal question names and values')
 $('minimum').textContent=(rec.minimum?'Minimum size   /   '+rec.minimum:'No bounded lift')+'    ·    '+rec.certificate.profiles.length+' compatible subsets'
 $('reason').textContent=({merge:'Two distinct sources arrive with the same command. Two hidden copies of the destination are necessary and sufficient.',absorbing:'A repeatable hold exhausts the destination. Exact dimension through horizon T is T + 1.',differentNames:'The same state can return zero to b and one to c. Missing questions impose no output.',oneKeep:'Only one keep is legal. The physical swap does not license another application.',return:'Repeated XOR reuse reaches three configurations. The zero-stop configuration stays fixed.',separate:'A swap implements a. An independent identity implements b. Each has its own legal domain.',inverse:'The same graph now demands b = a⁻¹. It would have to restore zero and hold one on the same physical input.'})[k]
}
function filters(){
 let n=+$('filterN').value,d=tests.filter[n],s=''
 const x=t=>48+27*t,y=p=>172-145*p
 for(let a of [0,1/3,2/3,1])s+=line(48,y(a),480,y(a),light)+text(42,y(a)+3,a.toFixed(2),'',12,'end')
 for(let i=0;i<=16;i+=2)s+=text(x(i),193,i,'',12)
 for(let [v,col] of [['exposure',green],['posterior',rust]]){
   function val(t){let [a,b]=tests.filter[t][v].split('/');return a/(b||1)}
   s+=path(map(17,t=>(t?'L':'M')+x(t)+' '+y(val(t))),col,2.5)+dot(x(n),y(val(n)),5,col)
 }
 svg('filterPlot',510,206,s+text(246,61,'Exposure','cold',14)+text(256,154,'Conditional replay','hot',14),'Conditional and joint statistics over 16 keeps')
 $('nKeep').textContent=n;$('posterior').textContent='Exposure '+d.exposure+'   /   P(K = 1 | kept) = '+d.posterior
}
function masks(){
 let s='',d=controls.masks[msk]
 for(let n=0;n<6;n++)$('flip'+n).setAttribute('aria-pressed',!!(msk&(32>>n)))
 for(let j=0;j<64;j++){
   let x=38+56*(j%8),y=5+28*(j>>3),v=d.labels[j]
   s+=rect(x,y,52,25,'hsl('+(v*137%360)+' 53% 86%)',4)+text(x+26,y+18,v,'em',14)
 }
 svg('maskPlot',520,235,s,'Predictive classes on 64 point starts')
 $('maskText').textContent='Rank '+d.rank+'   /   Classical and quantum minimum '+d.rows
}
for(let n=0;n<6;n++){let b=document.createElement('button');b.id='flip'+n;b.textContent='abcduv'[n];b.onclick=()=>{msk^=32>>n;masks()};$('toggles').append(b)}
function enumeration(){
 let s=''
 Object.values(tests.counts).forEach((v,i)=>{
   let bad=v.impossible||0,good=Object.values(v).reduce((x,y)=>x+y,0)-bad,y=13+39*i+(i>=3?12:0)
   s+=text(0,y+15,(i<3?'2':'3')+' · '+['Shared','Private','Omitted'][i%3],'em',14,'start')+rect(114,y,4*good,22,green,3)+rect(114+4*good,y,4*bad,22,rust,3)+text(124+4*(good+bad),y+16,good+' / '+bad,'',13,'start')
 })
 svg('enumPlot',516,260,s,'Verified counts of feasible and impossible lifts')
}
$('rule').onchange=rules;$('tape').onchange=tape;$('scenario').onchange=graph3;$('filterN').oninput=filters
frontier();masks();rules();tape();graph3();filters();enumeration()
})()
;(()=>{
const r=D.three.rows,mid=v=>(v[0]+v[1])/(2*r.scale),base=mid(r.base),k=mid(r.kappa),x=e=>70+420*e/.012,f=e=>Math.max(0,k+e/2-Math.sqrt(2*e)),bound=e=>base+f(e)/2,frac=e=>Math.min(1,2*(hi-base)/f(e))
function update(){
 let e=+$('least').value/1e6
 for(let j=0;j<2;j++){
   let y=j?(p=>220-58*(Math.log10(p)+3)):(p=>220-183*(p-1.268)/.066)
   let v=j?frac:bound,s=text(70,18,j?'Maximum fraction · logarithmic scale':'Minimum cost · bits per update','em',14,'start')
   for(let n of j?[.001,.01,.1,1]:[1.27,1.28,1.30,1.32,1.33])s+=line(70,y(n),490,y(n),light)+text(60,y(n)+3,j?100*n+'%':n.toFixed(2),'',12,'end')
   for(let n=0;n<=12;n+=2)s+=text(x(n/1000),242,(n/1000).toFixed(3),'',12)
   if(!j)s+=line(70,y(lo),490,y(lo),blue,3)+line(70,y(hi),490,y(hi),rust,1.6,'4 4')
   s+=path(map(601,n=>(n?'L':'M')+x(n/50000)+' '+y(v(n/50000))),green,2.4)
   s+=line(x(e),34,x(e),221,ink,1,'3 4')+dot(x(e),y(v(e)),5,green)
   s+=text(280,267,'Minimum row split · bits','em',13)
   svg(j?'fractionPlot':'eachPlot',525,283,s,j?'Upper fraction at the current achievable cost':'Row-wise lower bound on cost')
 }
 $('leastVal').textContent=e.toFixed(6)
 $('eachText').textContent='C ≥ '+(Math.floor(bound(e)*1e8)/1e8).toFixed(8)+(bound(e)>hi?'  ·  excludes the current upper cost':'  ·  row test inconclusive')
 $('fracText').textContent='At most '+(Math.ceil(frac(e)*1e6)/1e4).toFixed(4)+'%   /   limiting time-destination fraction'
}
$('least').oninput=update;update()
})()
;(()=>{
function showSharp(){
 let n=+$('depthG').value,plans=D.three.growth.plans,q=plans[$('planG').value].values,x=t=>44+t*14,y=v=>205-Math.log2(v)*5.25
 let s=text(44,15,'log₂ dimension','em',13,'start')
 for(let k of [0,8,16,24,32])s+=line(44,y(2**k),492,y(2**k),light)+text(30,y(2**k)+4,k,'',12)+text(x(k),226,k,'',12)
 s+=path(map(33,k=>(k?'L':'M')+x(k)+' '+y(plans.reset.values[k])),rust,1.5)
 s+=path(map(33,k=>(k?'L':'M')+x(k)+' '+y(q[k])),green,2.5)+line(x(n),28,x(n),205,ink,1,'4 3')+dot(x(n),y(q[n]),5)
 svg('sharpPlot',520,253,s+text(266,248,'Horizon','em',13),'Exact dimension for selected sharp graph')
 $('countG').textContent='T = '+n+'   ·   '+q[n]+' states   ·   '+Math.ceil(Math.log2(q[n]))+' bits'
}
$('depthG').oninput=showSharp;$('planG').onchange=showSharp;showSharp()
})()
