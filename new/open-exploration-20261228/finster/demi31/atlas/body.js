const V=D.V,E=D.E,center=(x,y,a,z=16,col=W)=>text(x,y,a,z,col,'center')
function grid(x0,x1,y0,y1,n=7,k=5){
 let X=x=>83+(x-x0)*708/(x1-x0),Y=y=>411-(y-y0)*310/(y1-y0)
 for(let j=0;j<=n;j++){
  let x=x0+(x1-x0)*j/n
  line([X(x),101],[X(x),411],L);center(X(x),437,ix===7?'10^'+m.round(x):f(x,x1<1?4:2),15,G)
 }
 for(let j=0;j<=k;j++){
  let y=y0+(y1-y0)*j/k
  line([83,Y(y)],[791,Y(y)],L);text(70,Y(y)+5,ix===7?'10^'+m.round(y):+f(y,3),15,G,'right')
 }
 return [X,Y]
}
let phi=(a,k=20)=>.14*(a-1)**2+m.min(4*a*k,4*a+9.6*a*m.max(0,2.5-a)+3.2*a*m.max(0,1.25-a))/16
if(ix===0||ix===6){
 const root=V[t-1],sel=i=>ix===0?D.B[t-1].includes(V[i]):V[i]===root
 let basis=[[1,0,.15],[0,1,.2],[-.1,0,1],[.64,-.72,.54],[-.71,-.42,.55]]
 let v=V.map(q=>tr(r(3).map(h=>basis.reduce((s,x,i)=>s+(1-2*(q>>i&1))*x[h],0)),54,221,247))
 let on=(i,j)=>ix===0?sel(i)&&sel(j):sel(i)||sel(j)
 let omit=ix===0?V.filter(i=>!D.B[t-1].includes(i)&&((i>>((t-1)>>4))&1)===(((t-1)>>3)&1))[0]:-1
 for(let high of [false,true])for(let [i,j] of E)if(on(i,j)===high)line(v[i],v[j],high?T:L,high?2.6:1)
 r(16).sort((a,b)=>v[a][2]-v[b][2]).forEach(i=>dot(v[i],sel(i)?12:7,sel(i)?ix?O:T:omit==V[i]?O:G))
 center(222,459,ix===0?'18 selected contacts   /   80 total':'Selected label    '+root,17,W)
 line([440,66],[440,453])
 if(ix===0){
  for(let i=0;i<16;i++)for(let j=0;j<16;j++){
   let edge=E.some(([a,b])=>i==a&&j==b||i==b&&j==a)
   rect(492+j*20,91+i*20,18,18,i==j?V[i]===omit?O:sel(i)?W:G:edge?on(i,j)?T:'#285664':'#10323d')
  }
  center(651,68,'CONTACT MATRIX',15,G);center(651,453,'White    /    retained diagonal',16,W)
  stats([['Selected vertices',7],['Contact share','18 / 35'],['Price target','47 / 50']])
 }else{
  let out=D.seed.map(b=>+b.includes(root)).join('')
  for(let i=0;i<16;i++){
   let y=67+22*i
   text(504,y+14,V[i],14,i==t-1?O:G,'right')
   D.seed.forEach((b,j)=>rect(519+j*27,y,24,18,b.includes(V[i])?T:L))
   if(i==t-1){c.strokeStyle=O;c.lineWidth=2;c.strokeRect(516,y-2,300,22)}
  }
  D.seed.forEach((b,j)=>center(531+j*27,439,j,13,G))
  center(667,466,'Test index',15,W)
  stats([['Even word',root.toString(2).padStart(5,'0')],['Output',out],['Histories',2]])
 }
}
if(ix===1){
 let a=t/100,[X,Y]=grid(1,2.75,0,12,7,6)
 let old=x=>[12,11,10,8,7,1][D.cuts.filter(b=>b<=x).length-1]
 let neo=x=>r(4).map(q=>q+1).find(k=>phi(x,k)>=.94-1e-12)
 let cut=[1,...[3,2,1].map(k=>1+2*(.94-k/4)/(k/4+m.sqrt((k/4)**2+4*.14*(.94-k/4))))]
 for(let [j,bb] of [D.cuts,cut].entries()){
  let color=j?T:O,K=j?neo:old
  for(let i=0;i<bb.length;i++){
   let lo=bb[i],hi=bb[i+1]||2.75,y=Y(K((lo+hi)/2))
   line([X(lo),y],[X(hi),y],color,4,j?[6,2]:[])
   if(i)line([X(lo),Y(K((bb[i-1]+lo)/2))],[X(lo),y],color,1.3,[4,4])
   dot([X(lo),y],5,color)
  }
 }
 line([X(a),87],[X(a),411],W,1.5,[5,4])
 for(let k of [old(a),neo(a)])dot([X(a),Y(k)],7,W)
 text(84,69,'Original fractional cover',17,O);text(791,69,'Distributed diagonal',17,T,'right')
 center(437,472,'Squared radius a')
 stats([['Squared radius',f(a,2)],['Original k',old(a)],['Distributed k',neo(a)],['Actual L',f(phi(a),6)]])
}
if(ix===2){
 let [X,Y]=grid(1,2.75,0,1.4,7,7),p=(a,k)=>[X(a),Y(phi(a,k))]
 poly([...r(351).map(i=>p(1+i/200)),...r(351).map(i=>p(2.75-i/200,t))],O+'30')
 line([83,Y(.94)],[791,Y(.94)],G,2,[3,5])
 for(let j of [0,1])curve(a=>p(a,j?t:20),1,2.75,j?T:W,j?[7,4]:[],j?3:5)
 text(84,69,'Actual minimum',17,W);center(437,69,'Target 0.94',16,G);text(791,69,'Distributed bound',17,T,'right')
 center(437,472,'Squared radius a')
 stats([['Order',t],['At a = 1',f(phi(1,t),4)],['At a = 2',f(phi(2,t),4)],['At a = 5/2',f(phi(2.5,t),4)]])
}
if(ix===3){
 let lo=67/150,hi=18/35,s=lo+t*(hi-lo)/100,[X,Y]=grid(lo,hi,0,4,5,4)
 let p=u=>[X(lo+u*(hi-lo)),Y(4*u*u)]
 poly([[83,411],...r(101).map(i=>p(i/100)),[791,411]],T+'37')
 curve(p,0,1,T)
 let [x,y]=p(t/100)
 line([x,411],[x,y],W,1.5,[4,3]);dot([x,y],8,t?W:O)
 text(83,69,'Open threshold   67/150',17,O);text(791,69,'Seven-label cover   18/35',17,T,'right')
 center(437,472,'Uniform contact share s')
 stats([['Coverage',f(s,6)],['Width',t?f(4*t*t/1e4,4)+' × 10⁻⁹':'Open'],['Null directions',30],['Split modes',10]])
}
if(ix===4){
 let [i,j,a,b,q]=E[t-1],heat=x=>x<.22?O:x<.36?'#8fb8f4':x<.45?'#278888':x<.52?'#34b8b1':T
 for(let k=0;k<2;k++){
  let x=60+423*k
  center(x+159,71,k?'Equilibrium   t':'Coverage   A',17,W)
  for(let y=0;y<16;y++)for(let z=0;z<16;z++){
   let e=E.find(([a,b])=>a===m.min(y,z)&&b===m.max(y,z)),p=x+z*20,o=90+y*20
   rect(p,o,18,18,y==z?G:e?heat(e[k+2]):'#153746')
   if(y===i&&z===j||y===j&&z===i){c.strokeStyle=W;c.lineWidth=2;c.strokeRect(p-1,o-1,20,20)}
  }
  for(let u of [i,j]){center(x+20*u+9,428,V[u],14,W);text(x-7,104+20*u,V[u],14,W,'right')}
 }
 for(let [i,s] of ['< 0.22','0.22 – 0.36','0.36 – 0.45','0.45 – 0.52','≥ 0.52'].entries()){
  rect(66+i*152,457,14,14,heat([0,.3,.4,.5,.6][i]));text(88+i*152,470,s,14,W)
 }
 stats([['Label pair',V[i]+'  /  '+V[j]],['Coverage A',f(a,6)],['Payment t',f(b,6)],['Reserve',f(a-b,6)]])
}
if(ix===5){
 function pal(n){let u=m.max(0,m.min(1,(m.log10(n)-4)/5));return 'rgb('+[243-197*u,140+59*u,77+107*u].map(m.round).join(',')+')'}
 for(let [j,cells] of [D.bulk,D.corner].entries()){
  let l=63+j*419,x=j?.25:7,y=j?5:1.25,X=k=>l+325*k/x,Y=k=>385-283*k/y
  for(let [a,b,d,e,h,n] of cells){
    let w=X(b)-X(a),v=Y(d)-Y(e)
    rect(X(a),Y(e),w+.3,v+.3,h=='empty'?B:pal(n))
    c.strokeStyle=B+'83';c.lineWidth=.6;c.strokeRect(X(a),Y(e),w,v)
  }
  if(!j)poly([[l,385],[l,102],[X(1.25),102]],B+'bb')
  let [a,b,d,e]=cells[t-1],u=X((a+b)/2),v=Y((d+e)/2)
  c.beginPath();c.arc(u,v,10,0,7);c.strokeStyle=B;c.lineWidth=5;c.stroke();c.strokeStyle=W;c.lineWidth=2.7;c.stroke()
  for(let k=0;k<=4;k++){
    center(X(x*k/4),407,+f(x*k/4,4),14,G);text(l-8,Y(y*k/4)+4,+f(y*k/4,4),14,G,'right')
  }
  center(l+162,75,j?'Corner     /     t against δ':'Bulk     /     g against A',17,W)
 }
 for(let j=0;j<240;j++)rect(220+1.75*j,444,2,10,pal(1e4*10**(5*j/239)))
 text(209,455,'10⁻⁵',15,O,'right');text(652,455,'1',15,T)
 center(430,480,'Local margin floor     /     White circles mark ranked cells',14,W)
 stats([['Bulk cells',D.bulk.length],['Bulk margin',(D.bulk[t-1][5]/1e9).toExponential(5)],['Corner cells',D.corner.length],['Corner margin',(D.corner[t-1][5]/1e9).toExponential(5)]])
}
if(ix===7){
 let [X,Y]=grid(-30,0,-30,0,6,6)
 let d=10**(-t),safe=x=>2*x/(.94+2*x)
 let point=x=>[X(x),Y(m.log10(safe(10**x)))]
 poly([[83,411],...r(301).map(i=>point(-30+.1*i)),[791,411]],T+'36')
 curve(point,-30,0,T)
 let [x,y]=point(-t)
 line([x,411],[x,y],W,1.4,[4,5]);line([83,y],[x,y],W,1.4,[4,5]);dot([x,y],8,W)
 text(83,69,'External mass p',17,T);text(791,69,'Boundary     2d / (0.94 + 2d)',17,W,'right')
 center(265,175,'Inconclusive',18,G);center(619,344,'Certified for this gap',18,T)
 center(437,472,'Guaranteed mean cross gap d')
 stats([['Cross gap d',d.toExponential(2)],['Safe mass p',safe(d).toExponential(5)],['Safe p / d',f(safe(d)/d,6)]])
}
if(ix===8){
 const X=j=>69+47*j,Y=v=>397-293*m.log10(1+100*v)/3
 const gap=j=>10*(1/j-1/16)
 text(65,68,'Minimum excess   /   log₁₀ (1 + 100 × excess)',17,G)
 for(let v of [0,.01,.04,.1,.5,1,2,5,9]){
  line([63,Y(v)],[824,Y(v)],L);text(53,Y(v)+5,v,14,G,'right')
 }
 for(let j=1;j<=16;j++){
  let x=X(j-1),y=Y(gap(j))
  rect(x,y,31,399-y,j===t?O:T)
  center(x+15,425,j,15,j===t?O:W)
  if(j===t)dot([x+15,y],6,W)
 }
 center(437,469,'Sites allowed in each law')
 stats([['Local size',t],['Pooled threshold','0.940000'],['Best local mean',f(.94+gap(t),6)],['Excess',f(gap(t),6)]])
}
