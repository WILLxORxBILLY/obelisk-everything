const V=D.V,E=D.E,center=(x,y,a,z=16,col=W)=>text(x,y,a,z,col,'center')
function grid(x0,x1,y0,y1,n=7,k=5){
 let X=x=>83+(x-x0)*708/(x1-x0),Y=y=>411-(y-y0)*310/(y1-y0)
 for(let j=0;j<=n;j++){
  let x=x0+(x1-x0)*j/n
  line([X(x),101],[X(x),411],L);center(X(x),437,+f(x,3),15,G)
 }
 for(let j=0;j<=k;j++){
  let y=y0+(y1-y0)*j/k
  line([83,Y(y)],[791,Y(y)],L);text(70,Y(y)+5,+f(y,4),15,G,'right')
 }
 return [X,Y]
}
function tick(x,y,a,b,col=W){line([x,411],[x,y],col,1.4,[4,4]);dot([x,y],7,col)}
const sum=arr=>arr.reduce((a,b)=>a+b,0),pow=x=>x*x
if(ix===0||ix===7){
 let k=t-1,root=V[k],basis=[[1,0,.15],[0,1,.2],[-.1,0,1],[.64,-.72,.54],[-.71,-.42,.55]]
 let v=V.map(q=>tr(r(3).map(h=>basis.reduce((s,x,i)=>s+(1-2*(q>>i&1))*x[h],0)),53,214,243))
 let wt=D.tri[k],on=i=>ix===0?wt[i]>0:D.K[k][i]>0
 for(let [i,j] of E)line(v[i],v[j],L)
 if(!ix){
  let pts=V.map((x,i)=>i).filter(i=>wt[i]>0)
  poly(pts.map(i=>v[i]),T+'44',T,2.7)
 }else for(let i of r(16))if(i!==k)line(v[i],v[k],on(i)?T:O+'66',on(i)?2:1)
 for(let i of r(16).sort((a,b)=>v[a][2]-v[b][2]))dot(v[i],i===k?14:on(i)?11:6,i===k?W:on(i)?T:ix?O:G)
 center(216,464,'Translate    '+root.toString(2).padStart(5,'0'),17,W)
 line([430,60],[430,455]);if(!ix){
   let list=[]
   for(let i of r(10)){
    let a=sum(V.map((y,j)=>+((y>>(i>>1)&1)===(i%2))*wt[j])),price=.21+2.5*a
    list.push(price)
    let y=93+34*i
    text(488,y+13,(i%2?'−':'+')+(1+(i>>1)),16,G,'right')
    rect(505,y,240,17,L);rect(505,y,price*110,17,T)
    text(807,y+14,f(price,3),16,W,'right')
   }
   line([505+110*.94,83],[505+110*.94,431],O,2,[4,4])
   center(637,67,'Signed axis    /    price on packet',16,G);center(633,455,'Amber line    0.94',15,O)
   stats([['Sites',V.filter((x,i)=>wt[i]>0).join(' / ')],['Lowest potential',f(m.min(...list),3)],['Tight rows',list.filter(v=>m.abs(v-.94)<1e-8).length],['Self price',f(.94+D.K[k][k],5)]])
 }else{
   center(639,65,'16 × 16     /    K',17,W)
   for(let i of r(16))for(let j of r(16)){
     rect(493+j*19,91+i*19,17,17,i===j?W:D.K[i][j]>0?T:O+'bb')
   }
   c.setLineDash([]);c.strokeStyle=W;c.lineWidth=2;c.strokeRect(490,88+19*k,308,23)
   text(481,105+19*k,root,14,W,'right')
   for(let i of r(16))center(501+19*i,415,V[i],13,i===k?W:G)
   center(638,458,'Rows and columns indexed by translate',15,G)
   stats([['Diagonal',f(D.K[k][k],5)],['Positive neighbors',D.K[k].filter(q=>q>0).length-1],['Negative entries',D.K[k].filter(q=>q<0).length],['Minimum entry',f(m.min(...D.K[k]),3)]])
 }
}
if(ix===1){
 let [X,Y]=grid(0,120,0,3,6,6)
 function row(a,j){
   let h=73*a/40000
   return ((j?2.71:.21)+.14*5*h+(j?0:8*h))/(1+5*h)
 }
 for(let j of r(2)){
   curve(u=>[X(u),Y(row(u,j))],0,120,j?W:T)
   tick(X(t),Y(row(t,j)),0,0,j?W:T)
 }
 line([83,Y(.94)],[791,Y(.94)],O,1.8,[4,4])
 text(83,69,'Five high rows',17,W);center(430,69,'Five low rows',17,T);text(791,69,'Threshold   0.94',17,O,'right')
 center(437,473,'Added mass    /    percent of completing amount')
 let h=73*t/40000
 let exact=(10.315+2*5*h*.21+pow(5*h)*.14+5*8*h*h)/pow(1+5*h)
 stats([['Low price',f(row(t,0),5)],['High price',f(row(t,1),5)],['Normalized price',f(exact,5)],['Flat',t>=100?'Yes':'No']])
}
if(ix===2){
 function pal(v){return 'rgb('+[245-167*v,149+70*v,82+109*v].map(m.round).join(',')+')'}
 let pack=D.blocks.filter(x=>t/200+.5>=x[2]&&(t/200+.5<x[5]||t===100&&x[5]===1))
 for(let j of [0,1]){
  let l=66+419*j
  center(l+155,68,j?'Weight of the active branch':'Lower margin   /   log scale',17,W)
  for(let [a,b,d,A,H,F,w,v] of pack){
    let x=l+310*a,y=404-310*H,h=310*(H-b),s=310*(A-a)
    rect(x,y,s+.25,h+.25,pal(j?w/1024:m.max(0,m.min(1,(m.log10(v/18432000000)+5)/5))))
    c.strokeStyle=B+'bf';c.lineWidth=.8;c.strokeRect(x,y,s,h)
  }
  for(let i=0;i<=4;i++){
    center(l+310*i/4,424,i/4,14,G);text(l-6,409-310*i/4,i/4,14,G,'right')
  }
  for(let k=0;k<155;k++)rect(l+2*k,445,2,9,pal(k/154))
  text(l,476,j?'0':'10⁻⁵',14,O);text(l+310,476,'1',14,T,'right')
 }
 stats([['Cosine',f(t/100,2)],['Cells in slice',pack.length],['Slice floor',(m.min(...pack.map(r=>r[7]))/18432000000).toExponential(4)],['Global floor',(D.blocks[0][7]/18432000000).toExponential(4)]])
}
if(ix===3){
 let [X,Y]=grid(0,1,0,5,5,5),price=x=>4*(pow(x)+pow(1-x)),u=t/100
 line([83,Y(4)],[791,Y(4)],P,2,[4,3])
 line([83,Y(.94)],[791,Y(.94)],O,2,[4,4])
 poly([[83,Y(.94)],...r(201).map(i=>[X(i/200),Y(price(i/200))]),[791,Y(.94)]],T+'2a')
 curve(x=>[X(x),Y(price(x))],0,1,T)
 tick(X(u),Y(price(u)),0,0,W)
 text(83,68,'Independent draws',17,T);center(432,68,'Retained site',17,P);text(791,68,'Target   0.94',17,O,'right')
 center(437,472,'Probability of the first projection')
 stats([['Off-diagonal K','−0.94'],['Collision',f(price(u)/4)],['Price',f(price(u))],['Excess',f(price(u)-.94)]])
}
if(ix===4){
 let [X,Y]=grid(1,2.5,.4,1.8,6,7),g=x=>1.105*x/m.sqrt(2.5)-.105,d=x=>m.sqrt((4*x*x+.14*pow(x*x-1)-.315)/10),k=x=>g(x)-.06*pow(t/100)*(x-1)
 curve(x=>[X(x),Y(d(x))],1,2.5,W)
 curve(x=>[X(x),Y(g(x))],1,2.5,O,[3,4],2)
 curve(x=>[X(x),Y(k(x))],1,2.5,T)
 text(83,68,'Balanced diagonal',17,W);center(436,68,'Tangent',17,O);text(791,68,'With split',17,T,'right')
 let a=m.sqrt(2.5)
 line([X(a),411],[X(a),Y(1)],G,1,[4,5]);dot([X(a),Y(1)],7,O)
 center(436,471,'Radius R')
 stats([['Bound at R = 1',f(k(1),6)],['At D radius',f(k(a),6)],['At R = 2',f(k(2),6)],['At R = 2.5',f(k(2.5),6)]])
}
if(ix===5){
 let [a,b,g,h,key,p]=D.ledger[t-1],u=(a+b)/2,v=(g+h)/2
 function pal(n){let w=m.max(0,m.min(1,(m.log10(n)-3)/6));return 'rgb('+[243-197*w,140+59*w,77+107*w].map(m.round).join(',')+')'}
 for(let j of [0,1]){
  let x=j?m.max(0,m.min(5.25-.3,u-.15)):0,y=j?m.max(0,m.min(1.2,v-.15)):0
  let l=68+417*j,w=j?.3:5.25,z=j?.3:1.5,X=k=>l+310*(k-x)/w,Y=k=>394-294*(k-y)/z
  c.save();c.beginPath();c.rect(l,100,310,294);c.clip()
  for(let [a,b,g,h,k,n] of D.ledger){
    if(b<x||a>x+w||h<y||g>y+z)continue
    rect(X(a),Y(h),X(b)-X(a)+.3,Y(g)-Y(h)+.3,k==='outside'?B:k==='corner'?P:pal(n))
    c.strokeStyle=B+'77';c.lineWidth=.55;c.strokeRect(X(a),Y(h),X(b)-X(a),Y(g)-Y(h))
  }
  poly([[X(0),Y(0)],[X(0),Y(1.5)],[X(1.5),Y(1.5)]],B+'cc')
  c.restore()
  c.beginPath();c.arc(X(u),Y(v),11,0,7);c.strokeStyle=B;c.lineWidth=5;c.stroke();c.strokeStyle=W;c.lineWidth=2;c.stroke()
  for(let k=0;k<=3;k++){
    center(X(x+k*w/3),417,+f(x+k*w/3,3),14,G);text(l-7,Y(y+k*z/3)+4,+f(y+k*z/3,3),14,G,'right')
  }
  center(l+155,75,j?'Detail    /    g against x':'Domain    /    g against x',17,W)
 }
 for(let j=0;j<240;j++)rect(220+1.75*j,451,2,10,pal(1e3*10**(6*j/239)))
 text(209,462,'10⁻⁶',15,O,'right');text(652,462,'1',15,T)
 stats([['Case',key],['Margin floor',(p/1e9).toExponential(4)],['x interval',f(a,4)+'–'+f(b,4)],['g interval',f(g,4)+'–'+f(h,4)]])
}
if(ix===6){
 let [X,Y]=grid(2,2.5,.9,1.55,5,5)
 function row(a,b){
   let g=(a-1)*(b-1),u=s=>m.max(0,pow(1+s*m.sqrt(a*b))-g)
   return .14*g+(b===2?(u(1)+u(-1)+8*u(0))/10:(u(1)+10*u(.2)+5*u(-.6))/16)
 }
 text(83,68,'W at a = 2',17,T);center(438,68,'D at a = 2.5',17,W);text(791,68,'Target   0.94',17,O,'right')
 line([83,Y(.94)],[791,Y(.94)],O,2,[4,3])
 for(let b of [2,2.5]){
  let color=b===2?T:W
  curve(a=>[X(a),Y(row(a,b))],2,2.5,color)
  tick(X(t/100),Y(row(t/100,b)),0,0,color)
 }
 center(437,470,'Squared probe radius')
 stats([['Squared radius',f(t/100,2)],['W potential',f(row(t/100,2),6)],['D potential',f(row(t/100,2.5),6)]])
}
if(ix===8){
 let [s,q,p,v]=D.prices[t-1],Y=u=>389-275*m.log10(1+1000*u)/3.5
 center(217,78,'Price excess    /    log₁₀ (1 + 1000 × gap)',16,W)
 center(638,78,'Attaining packet masses',17,W)
 for(let g of [0,.001,.01,.1,1]){
  line([69,Y(g)],[413,Y(g)]);text(60,Y(g)+5,g,14,G,'right')
 }
 for(let j of r(16)){
  let c=j===t-1?O:T,y=Y(D.prices[j][1]-.94)
  rect(71+21*j,y,16,391-y,c)
  center(79+21*j,415,j+1,13,c)
  let u=103+20*j
  text(491,u+12,V[j],14,G,'right')
  rect(505,u,235,14,L);rect(505,u,235*p[j]/m.max(...p),14,T)
  text(816,u+12,f(p[j],4),14,p[j]?W:G,'right')
 }
 center(239,461,'Packet count',16,W);center(639,461,'Translation    /    fraction',16,W)
 stats([['Available',t],['Minimum price',f(q,7)],['Excess',f(q-.94,7)],['D sites used',v.filter(a=>a>0).length]])
}
