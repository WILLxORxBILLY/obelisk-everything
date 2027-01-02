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
  text(x+26,402-h,n,16,W,'center')
  text(x+26,442,(i%2?'−':'+')+(1+(i>>1)),16,G,'center')
 }
 let y=414-(N/10)*295/(q+1)
 line([53,y],[809,y],W,2,[5,5]);text(77,75,'DASHED    /    ideal count '+f(N/10,1),16,W)
 text(430,476,'Signed axis',16,W,'center')
 stats([['Records',N],['Price L',f(.94+k,8)],['Exact gap',8*s*(10-s)+' / '+10*N*N]])
}
