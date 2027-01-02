function grid(a,b,x,y,xf,yf){
 let X=q=>a+q*(b-a)/x,Y=q=>419-q*327/y
 for(let j=0;j<=5;j++){
  let u=X(j*x/5),v=Y(j*y/5)
  line([a,v],[b,v],L);line([u,92],[u,419],L)
  text(a-12,v+5,yf(j*y/5),15,G,'right');text(u,444,xf(j*x/5),15,G,'center')
 }
 return [X,Y]
}
if(ix===0){
 for(let [j,A] of [D.W,D.D].entries()){
  let a=218+422*j,k=t%A.length
  let basis=[[1,0,.15],[0,1,.2],[-.1,0,1],[.64,-.72,.54],[-.71,-.42,.55]]
  let v=A.map(q=>tr(r(3).map(h=>q.reduce((s,x,i)=>s+x*basis[i][h],0)),j?54:140,a,255))
  let count=0
  for(let high of [false,true])for(let i=0;i<v.length;i++)for(let l=0;l<i;l++)
    if(A[i].reduce((s,x,h)=>s+x*A[l][h],0)==j&&((i==k||l==k)===high)){
       line(v[i],v[l],high?T:L,high?2.5:1.2);count++
    }
  r(v.length).sort((a,b)=>v[a][2]-v[b][2]).forEach(i=>dot(v[i],i==k?13:8,i==k?O:T))
  text(a,463,(j?'D  /  DEMICUBE':'W  /  FIVE AXES')+'     •     '+count+' EDGES',16,W,'center')
 }
 line([430,70],[430,467])
 stats([['Signed sites','10   /   16'],['Contacts per site','8   /   10'],['Price L','0.94   /   0.94']])
}
if(ix===1){
 let d=(t-100)/(t+100),color=[O,P,T]
 let h=(x,k)=>(2*(k-1)*x)/(4+m.sqrt(16+4*(1+x*x-k*d*d)*(k-1)))
 let [X,Y]=grid(85,800,1,.25,x=>f(x,1),y=>f(y,2))
 for(let j of [2,1,0]){
  let z=D.cuts[j],v=r(241).map(i=>[X(i/240),Y(h(i/240,z))])
  poly([[85,419],...v,[800,419]],color[j]+'43')
  curve(x=>[X(x),Y(h(x,z))],0,1,color[j],[],j?3:4)
 }
 ;['197','202','198'].forEach((n,j)=>text(94+236*j,67,n+'     ρ ≤ '+f(D.cuts[j],6),16,color[j]))
 text(430,477,'x    /    positive fraction',16,W,'center')
 stats([['At x = 1', 'max y'],...D.cuts.map((z,j)=>[['Original','New mean test','Pointwise test'][j],f(h(1,z),7)])])
}
if(ix===2){
 let [X,Y]=grid(85,800,1,12,x=>f(x,1),y=>f(y,1))
 let g=(x,z=t)=>1e3*m.sqrt((x+2.5*(z/100)**2)/14075)
 poly([[85,419],...r(241).map(i=>[X(i/240),Y(g(i/240))]),[800,419]],T+'32')
 curve(x=>[X(x),Y(g(x))],0,1,T)
 curve(x=>[X(x),Y(g(x,0))],0,1,O,[6,4],2)
 line([X(.5),419],[X(.5),Y(g(.5))],P,2);dot([X(.5),Y(g(.5))],7,P)
 text(87,68,'GUARANTEED     /     selected bias',16,T);text(794,68,'zero bias',16,O,'right')
 text(430,477,'x    /    normalized squared splitting',16,W,'center')
 stats([['Bias fraction',f(t/100,2)],['Limit at x = 0',f(g(0),3)+' mrad'],['Limit at x = ½',f(g(.5),3)+' mrad']])
}
if(ix===3){
 for(let j of [0,1]){
  let a=75+j*408,[X,Y]=grid(a,a+308,100,j?24:20,x=>x,y=>f(y,1))
  let label=j?'SAVING   ×   10⁶':'EXCESS   ×   10³'
  text(a,69,label,16,j?O:T)
  let p=(i,k)=>[X(i),Y((D.prices[i][k]-.94)*(j?-1e6:1000))]
  for(let i=1;i<=100;i++){
   line(p(i-1,j+1),p(i,j+1),j?O:T,3)
   if(!j&&i%5==0)dot(p(i,0),4,P)
  }
  line([X(t),419],p(t,j+1),G,1.6,[3,3]);dot(p(t,j+1),7,j?O:T)
 }
 text(430,477,'ε    ×    10⁴',16,G,'center')
 stats(D.prices[t].map((x,i)=>[['Actual ≈','Bound ≈','Relaxation'][i],f(x,9)]))
 text(812,92,'',12)
}
if(ix===4){
 let N=2**t,q=m.floor(N/10),s=N%10,k=8*s*(10-s)/(10*N*N)
 for(let i=0;i<10;i++){
  let x=73+73*i,n=q+(i>=10-s),h=n*295/(q+1)
  rect(x,414-h,53,h,i>=10-s?O:T)
  text(x+26,441-h,n,16,B,'center')
  text(x+26,442,(i%2?'−':'+')+(1+(i>>1)),16,G,'center')
 }
 let y=414-(N/10)*295/(q+1)
 line([53,y],[809,y],W,2,[5,5]);text(77,75,'DASHED    /    ideal count '+f(N/10,1),16,W)
 text(430,476,'Signed axis',16,W,'center')
 stats([['Records',N],['Price L',f(.94+k,8)],['Exact gap',8*s*(10-s)+' / '+10*N*N]])
}
if(ix===5){
 let k=t%5,row=t-t%5
 for(let i=0;i<20;i++)for(let j=0;j<20;j++){
  let v=D.pure[i][j],q=v<1?L:i===j?W:v>8.91?T:'#287681'
  rect(57+j*18,68+i*18,16,16,q)
 }
 c.strokeStyle=O;c.lineWidth=2;c.strokeRect(54,66+t*18,362,20)
 r(4).forEach(i=>{text(49,108+90*i,'ABCD'[i],15,W,'right'); text(102+90*i,449,'ABCD'[i],15,W,'center')})
 let v=r(5).map(i=>[627+129*m.sin(2*m.PI*i/5),231-129*m.cos(2*m.PI*i/5)])
 v.forEach((p,i)=>{
   let j=(i+1)%5,q=v[j],on=(i==k||j==k)
   line(p,v[(i+2)%5],L,1.3,[4,5])
   line(p,q,on?O:T,4)
   text((p[0]+q[0])/2+((p[0]+q[0])/2-627)*.2,(p[1]+q[1])/2+((p[1]+q[1])/2-231)*.24+6,'½',21,on?O:T,'center')
 })
 v.forEach((p,i)=>{dot(p,18,i==k?O:T);text(...[p[0],p[1]+5],''+(row+i),14,B,'center','bold')})
 text(627,233,'GROUP  '+'ABCD'[row/5],17,W,'center')
 text(627,416,'Edge    '+f(D.pure[0][1],4)+'     /     Diagonal    '+f(D.pure[0][2],4),16,T,'center')
 text(627,444,'Between groups    0.01',15,G,'center')
 text(430,479,'White   Self      •      Mint   Neighbor      •      Teal   Second neighbor      •      Dark   Other group',15,G,'center')
 stats([['Ordinary cover',12],['Fractional cover',10],['Positive index',20]])
}
if(ix===6){
 const b=t/1e5,q=D.arc,delta=m.acos(1-q/b),v=8*m.PI/delta
 let r0=180
 function proj(a){return tr(a,r0,225,254)}
 function path(fct,col,w=1,stop=m.PI*2,start=0){
   let p=fct(start)
   for(let j=1;j<=140;j++){let a=fct(start+(stop-start)*j/140);line(proj(p),proj(a),col,w);p=a}
 }
 for(let j=0;j<6;j++)path(x=>[m.cos(x)*m.sin(j*m.PI/6),m.cos(x)*m.cos(j*m.PI/6),m.sin(x)],L)
 for(let j=-3;j<=3;j++){let a=j*m.PI/8;path(x=>[m.cos(x)*m.cos(a),m.sin(x)*m.cos(a),m.sin(a)],L)}
 let centers=D.axes.map(a=>a.map(x=>x/m.sqrt(3)))
 for(let e of centers){
  let u=[e[1],-e[0],0].map(x=>x*m.sqrt(1.5)),z=[e[2]*u[1],-e[2]*u[0],e[1]*u[0]-e[0]*u[1]]
  let dir=x=>e.map((y,i)=>m.sqrt(1-b)*y+m.sqrt(b)*(m.cos(x)*u[i]+m.sin(x)*z[i]))
  line([225,254],proj(e),'#427781',1.4,[4,3]);path(dir,P,2.5);path(dir,T,5,delta/2,-delta/2)
  dot(proj(e),4,W)
 }
 let X=x=>502+305*(x-420)/220,Y=y=>402-278*(y-9)/6
 for(let n of [9,10,12,14,15]){
  line([502,Y(n)],[807,Y(n)],n==10?O:L,1.4)
  text(490,Y(n)+5,''+n,14,n==10?O:G,'right')
 }
 for(let j of [420,530,640])text(X(j),427,f(j/1e5,4),15,G,'center')
 curve(i=>[X(i),Y(8*m.PI/m.acos(1-q*1e5/i))],420,640,T,[],3)
 dot([X(t),Y(v)],8,v<=10?T:O)
 text(653,92,'Minimum fractional cost',18,W,'center')
 text(653,459,'Circle parameter b',15,W,'center')
 text(225,466,'Mint    /    certified arcs',16,T,'center')
 stats([['Arc angle',f(delta*180/m.PI,2)+'°'],['Fractional cost',f(v,4)],['Actual min L',f(D.circles[t-420][1],6)]])
}
if(ix===7){
 let A=r(5).map(i=>[117+155*i,148]),B0=r(5).map(i=>[117+155*i,327])
 for(let i=0;i<5;i++){
  let j=(i+1)%5,p=A[i],q=B0[j],on=i<t
  line([p[0]-17,p[1]],[q[0]-17,q[1]],on?O:L,on?3:1.5,on?[]:[5,5])
 }
 for(let u of [A,B0])u.forEach(([x,y],i)=>{
  let on=u==A&&i<t
  text(x,y+(u==A?-42:50),'ABCDE'[i]+(u==A?' +':' −'),18,W,'center')
  line([x-17,y],[x+17,y],P,3)
  dot([x+17,y],12,T)
  if(on){line([x-26,y-9],[x-8,y+9],S,4);line([x-26,y+9],[x-8,y-9],S,4)}
  else dot([x-17,y],12,T)
 })
 text(430,426,'Amber    selected pair      /      Red    one optimal deletion      /      Mint    retained mark',16,G,'center')
 let gap=D.repairs[t]
 text(430,470,'Minimum minus 47/50     '+(gap>0?'+':'')+gap.toExponential(7),21,gap>0?T:O,'center','bold')
 stats([['Contacts',t],['Forced labels',t],['Lower table',gap>0?'Pass':'Below']])
}
