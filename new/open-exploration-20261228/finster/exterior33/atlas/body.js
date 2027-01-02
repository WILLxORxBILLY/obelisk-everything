const center=(x,y,a,z=16,col=W)=>text(x,y,a,z,col,'center'), sum=x=>x.reduce((a,b)=>a+b,0),inner=(a,b)=>sum(a.map((v,i)=>v*b[i])),sq=u=>u*u
function grid(x0,x1,y0,y1,n=7,k=5,left=83,right=791){
 let X=x=>left+(x-x0)*(right-left)/(x1-x0),Y=y=>409-(y-y0)*310/(y1-y0)
 for(let j=0;j<=n;j++){
  let x=x0+(x1-x0)*j/n
  line([X(x),99],[X(x),409],L);center(X(x),435,+f(x,3),15,G)
 }
 for(let j=0;j<=k;j++){
  let y=y0+(y1-y0)*j/k
  line([left,Y(y)],[right,Y(y)],L);text(left-10,Y(y)+5,+f(y,4),15,G,'right')
 }
 return [X,Y]
}
function tick(x,y,col=W){line([x,409],[x,y],G,1,[4,4]);dot([x,y],7,col)}
function trial(id,s){
 let big=id==2,N=big?16:10,a=big?2.5:2,q=a-1,
 V=big?D.V.map(j=>r(5).map(i=>(1-2*(j>>i&1))/m.sqrt(2))):r(10).map(j=>r(5).map(i=>i===j>>1?(2*(j%2)-1)*m.sqrt(2):0)),
 b=r(5).map(i=>id==1?1/m.sqrt(5):+(i==0)),
 d=V.map(v=>inner(v,b)),on=d.map(x=>big?x>0:x<0),u=m.sqrt(1+s*s),g=d.map(x=>sq(m.sqrt(q)*u+s*x)),
 v=V.map((x,i)=>x.map((y,j)=>y+(m.sqrt(q)*s+(u-1)*d[i])*b[j])),
 p=d.map(x=>1/N-(.56*q+16/N)*m.sqrt(q)*x*s/(8*a)),
 c=v.map((x,i)=>v.map((y,j)=>.14*g[i]*g[j]+m.max(0,sq(1+inner(x,y))-g[i]*g[j]))),
 h=m.abs(m.sqrt(1+g[on.indexOf(true)])-m.sqrt(a)),w=sum(p.map((y,i)=>on[i]?y*(2+g[i]):0)),
 price=inner(p,c.map(row=>inner(p,row))),cost=(price-.94)/sq(h*w)
 if(m.min(...p)<=0||m.abs(sum(p)-1)>1e-12||price<=.94||!Number.isFinite(cost))throw Error('Invalid boost')
 let [ref,limit]=D.upper[id][m.round(1000*s)-1]
 if(m.abs(ref-price)>2e-12||m.abs(limit-cost)>5e-7)throw Error('Independent price check failed')
 return {v,p,N,on,c,g,h,cost,price,V,w,a}
}
function geometry(obj,k,patch){
 let {V,N,a}=obj,bas=[[1,0,.15],[0,1,.2],[-.1,0,1],[.64,-.72,.54],[-.71,-.42,.55]],
 proj=x=>tr(r(3).map(h=>sum(bas.map((e,i)=>e[h]*x[i]))),N==10?112:76,215,246),
 u=V.map(proj),v=patch?u:obj.v.map(proj)
 for(let i of r(N))for(let j of r(i))if(m.abs(inner(V[i],V[j])-a+2)<1e-6)line(v[i],v[j],patch&&(i==k||j==k)?O:L,patch&&(i==k||j==k)?2:1)
 for(let i of r(N).sort((a,b)=>v[a][2]-v[b][2])){
  if(!patch){line(u[i],v[i],G,1.4);dot(u[i],2.7,G)}
  dot(v[i],patch?(i===k?15:8):10*m.sqrt(obj.p[i]*N),patch?(i===k?O:T):obj.on[i]?T:O)
 }
 center(215,464,patch?'Selected center    '+(N==10?'W':'D')+' '+(k+1):'Teal   marked         Amber   other sites',16,W)
 line([430,60],[430,450])
}
if(ix===0){
 let [X,Y]=grid(1,20,-2.5,0,19,5)
 text(83,68,'10 words',17,T);center(328,68,'16 demicube sites',17,O);text(791,68,'Index collision    1/n',17,G,'right')
 curve(x=>[X(x),Y(-m.log10(x))],1,20,G,[5,4],2)
 text(513,68,"20-site control",16,P);for(let n of [16,10,20]){
  let color=n===10?T:n==16?O:P,q=i=>n==20?(1-(i-1)*19/581)/i:(n-i)/(i*(n-1))
  for(let i=1;i<(n==20?21:n);i++){
   if(i+1<(n==20?21:n))line([X(i),Y(m.log10(q(i)))],[X(i+1),Y(m.log10(q(i+1)))],color,2)
   dot([X(i),Y(m.log10(q(i)))],i==t?8:4,color)
  }
  if(n!=20)center(X(n),396,'0',18,color)
 }
 line([X(t),86],[X(t),409],W,1.3,[6,4])
 center(435,468,'Sites kept    /    zeros labeled separately',16,W)
 stats([['Active subset',t],['Uniform weight',f(1/t,6)],['W minimum',t>10?'Outside W':D.frames.W[t-1]],["D minimum",t>16?"Outside D":D.frames.D[t-1]],["20-site control",f((1-(t-1)*19/581)/t,6)]])
}
if(ix===1){
 let n=t<=10?10:16,k=(t-1)%10
 if(n==16)k=t-11
 geometry(trial(n==10?1:2,.02),k,true)
 center(642,78,'Per patch    /    maximum count',18,W)
 for(let i=0;i<100;i++)rect(505+28*(i%10),105+28*(i/10|0),23,23,i%11===0?O:(i%10>m.floor(i/10)?P:T))
 center(642,413,'10 diagonal   +   45 real   +   45 imaginary',17,W)
 center(642,448,n+' centers    ×    100 slots',16,G)
 stats([['Frame',n===10?'W':'D'],['Radius','0.15'],['Centers',n],['Site bound',100*n]])
}
if(ix===2){
 let [X,Y]=grid(0,80,-21,0,8,7),row=D.ph[t-1],label=x=>x.toExponential(4).replace('-','−')
 for(let j of [2,3]){
   let col=j==2?T:O
   for(let [i,w] of D.ph.entries())dot([X(i+1),Y(m.log10(m.abs(w[j])))],i+1===t?8:3.2,col)
 }
 line([X(t),94],[X(t),409],W,1.3,[4,4]);text(83,68,'Three phases   /   positive',17,T);text(790,68,'Four phases   /   signed negative',17,O,'right')
 center(435,468,'Phase index k    /    80 certified instances')
 stats([['Phase step',f(2*m.atan(t/1000),6)+' rad'],['Second minor',label(row[1])],['Third minor',label(row[2])],['Four-site test',label(row[3])]])
}
if(ix===3){
 let [X,Y]=grid(1,5,-24,0,4,6),res=x=>{
    let s=10**(-2*x),l=(5-s-m.sqrt((5-s)**2-16))/2
    return sq(s*l/((4-l)*(1+m.sqrt(l))))
 }
 curve(x=>[X(x),Y(-2*x)],1,5,O,[6,5],2)
 curve(x=>[X(x),Y(m.log10(res(x)))],1,5,T,[],4)
 text(83,68,'h²   /   scale reference',17,O);text(791,68,'Modulus sum minus twice the geometric mean',17,T,'right')
 tick(X(t/10),Y(m.log10(res(t/10))))
 center(435,469,'−log₁₀ h     /     vertical values in log₁₀ units')
 stats([['Sine h',(10**(-t/10)).toExponential(3)],['Residue',res(t/10).toExponential(4)],['Residue / h⁴',f(res(t/10)*10**(.4*t),7)],['Limit','1/36']])
}
if(ix===4){
 let sel=D.cells.filter(q=>q[4]===6).sort((a,b)=>a[5]-b[5]),[x,y,x1,y1,key,w]=sel[m.round((sel.length-1)*t/100)]
 let u=(x+x1)/2e6,v=(y+y1)/2e6,pal=[B,'#364369','#d3cbf9',P,O,'#e399b6',T]
 for(let j of [0,1]){
  let l=67+425*j,a=j?u-.55:0,b=j?v-.55:0,dx=j?1.1:16,dy=j?1.1:7,X=z=>l+315*(z-a)/dx,Y=z=>390-291*(z-b)/dy
  c.save();c.beginPath();c.rect(l,99,315,291);c.clip()
  for(let [p,q,h,k,i] of D.cells){
   let o=X(p/1e6),e=Y(k/1e6),width=X(h/1e6)-o,height=Y(q/1e6)-e
   rect(o,e,width+.3,height+.3,pal[i]);c.strokeStyle=B+'8f';c.lineWidth=.52;c.strokeRect(o,e,width,height)
  }
  c.restore();c.beginPath();c.arc(X(u),Y(v),9,0,7);c.strokeStyle=B;c.lineWidth=5;c.stroke();c.strokeStyle=W;c.lineWidth=2;c.stroke()
  for(let k=0;k<=3;k++){
   center(X(a+k*dx/3),414,+f(a+k*dx/3,3),14,G);text(l-8,Y(b+k*dy/3)+4,+f(b+k*dy/3,3),14,G,'right')
  }
  center(l+157,74,(j?'Detail':'Full slice')+'   /   G against V',17,W)
 }
 for(let [i,z] of ['Infeasible','Affine','Cubic trace','Variable slope'].entries()){
   rect(79+i*177,451,17,13,pal[[1,3,4,6][i]]);text(105+i*177,463,z,15,W)
 }
 stats([['Slice cells',D.cells.length],['Selected slope',f(w/1e6,6)],['V interval',f(x/1e6,3)+'–'+f(x1/1e6,3)],['G interval',f(y/1e6,3)+'–'+f(y1/1e6,3)]])
}

if(ix===5){
 let [X,Y]=grid(0,.14,0,24,7,6,60,483),tr=h=>(140+14*h*h)/sq(1+sq(m.sqrt(2)-h)),q=trial(0,t/1000)
 let v0=374/75,sample=(window.boosts??=Array.from({length:141},(_,i)=>i?trial(0,i/1000):{cost:v0,h:0}))
 for(let j of [0,1])for(let i=0;i<140;i++){
  let val=k=>j?sample[k].cost:tr(sample[k].h)
  line([X(i/1000),Y(val(i))],[X((i+1)/1000),Y(val(i+1))],j?T:O,3)
 }
 text(60,69,'Translation',17,O);text(483,69,'Single boost',17,T,'right')
 tick(X(t/1000),Y(tr(q.h)),O);tick(X(t/1000),Y(q.cost),T)
 center(270,470,'Boost s   /   both prices at matched h')
 line([512,57],[512,454])
 center(680,71,'Optimal small-h limits',17)
 for(let [i,w] of [374/75,922/1125,32432/91875].entries()){
   let y=127+i*105
   text(540,y,['One W mark','Five W marks','Eight D marks'][i],16,W)
   text(816,y,f(w,5),16,W,'right')
   rect(540,y+14,276,17,L);rect(540,y+14,276*w/5,17,[T,P,O][i])
 }
 center(682,450,'Scaled by compact marked mass',15,G)
 stats([['Radial change h',f(q.h,7)],['Translation',f(tr(q.h),5)],['Single boost',f(q.cost,5)],['Ratio',f(tr(q.h)/q.cost,4)]])
}
if(ix===6||ix===7){
 let obj=trial(ix===6?1:2,t/1000),n=obj.N
 geometry(obj,0,false)
 let l=485,a=92,w=316/n,mx=ix===6?.23:.49,mn=ix===6?.075:.185
 let pal=x=>{let h=m.max(0,m.min(1,(x-mn)/(mx-mn)));return 'rgb('+[73+171*h,171-51*h,201-62*h].map(m.round).join(',')+')'}
 center(646,66,'Pair price    /    white diagonal',17)
 for(let i of r(n)){
   let x=l+w*i,y=a+w*i
   rect(l-11,y,5,w-1,obj.on[i]?T:O);rect(x,a-11,w-1,5,obj.on[i]?T:O)
   for(let j of r(n))rect(x,a+w*j,w-1,w-1,i===j?W:pal(obj.c[i][j]))
 }
 for(let i of r(224))rect(535+i,441,1,9,pal(mn+i/223*(mx-mn)))
 text(525,452,mn,15,W,'right');text(768,452,mx,15,W)
 center(647,478,'Off-diagonal color scale',14,G)
 stats([['Marked',obj.on.filter(Boolean).length+' / '+n],['Radial change h',f(obj.h,6)],['Trace-four L',f(obj.price,7)],['Compact I / h²',f(obj.cost,6)]])
}
