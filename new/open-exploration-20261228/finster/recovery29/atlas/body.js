const rat=s=>{let [a,b]=String(s).split('/');return +a/(b?+b:1)};
const rows=(xs,Y,a=85,b=818,fmt=x=>x)=>{for(let x of xs){line([a,Y(x)],[b,Y(x)],L);text(a-12,Y(x)+6,fmt(x),16,G,'right')}};
const ticks=(xs,X,y,fmt=x=>x)=>xs.forEach(x=>text(X(x),y,fmt(x),16,G,'center'));
const cursor=(x,a=95,b=421)=>line([x,a],[x,b],W,1,[4,6]);
const legend=(x,y,n,col,sz=16)=>{line([x,y],[x+28,y],col,4);text(x+40,y+6,n,sz,W)};
const fmtSci=x=>x.toExponential(3).replace('e-','e−');
if(ix===0){
 const proj=[[8,1,8],[11,-4,-7],[-1,-7,3],[4,3,-3],[2,-6,-1]];
 const drawGraph=(g,x,name)=>{
   let pos=g.coords.map(u=>r(3).map(j=>u.reduce((s,v,l)=>s+v*proj[l][j],0))),scale=164/m.max(...pos.map(p=>m.hypot(...p))),points={},groups={};
   g.labels.forEach((i,k)=>points[i]=tr(pos[k],scale,x,239));
   g.layers.forEach((a,j)=>a.forEach(i=>groups[i]=j));
   let col=i=>groups[i]===0?O:groups[i]===t?T:groups[i]<t?P:'#55737b';
   let count=0;
   for(let [a,b] of [...g.edges].sort(([a,b],[u,v])=>points[a][2]+points[b][2]-points[u][2]-points[v][2])){
      let h=m.max(groups[a],groups[b]);if(h<=t)count++;
      let color=h>t?'#375563':h===0?'#be8d53':h===t?'#48afa0':'#6688a5';
      line(points[a],points[b],color,h<=t?1.8:1);
   }
   for(let i of [...g.labels].sort((a,b)=>points[a][2]-points[b][2])){
      dot(points[i],groups[i]<=t?10.5:8,col(i));
   }
   let n=g.labels.filter(i=>groups[i]<=t).length;
   text(x,67,name,19,W,'center','bold');
   text(x,433,n+' of '+g.labels.length+' sites     ·     '+count+' of '+g.edges.length+' edges',17,W,'center');
   return [n,g.layers[t]?.length||0]
 };
 line([430,57],[430,440],L);
 let w=drawGraph(D.W,215,'W    /    FIVE SIGNED AXES'),d=drawGraph(D.D,645,'D    /    EVEN SIGN WORDS');
 for(let [j,name,col] of [[0,'Anchors',O],[1,'New sites',T],[2,'Already forced',P],[3,'Pending','#55737b']]){
   dot([102+j*179,468],7,col);text(118+j*179,474,name,16,W)
 }
 stats([['W sites reached',w[0]+' / 10'],['D sites reached',d[0]+' / 16'],['New sites',t?w[1]+d[1]:'10 anchors'],['Remaining sites',26-w[0]-d[0]]])
}
if(ix===1){
 let X=x=>86+724*(x-2)/48,Y=y=>98-y*3.15,a=.999*8/27;
 rows([0,-20,-40,-60,-80,-100],Y,86,810,j=>'10^'+j);ticks([2,10,20,30,40,50],X,444);
 text(444,478,'−log₁₀ p     /     smaller splits →',17,W,'center');
 legend(90,65,'Cross demand floor',O);legend(370,65,'Actual cross ceiling',T);
 cursor(X(t),98,416);
 for(let [z,col] of [[x=>m.log10(a)-x,O],[x=>-1-2*x,T]]){
   line([X(2),Y(z(2))],[X(50),Y(z(50))],col,3.5);dot([X(t),Y(z(t))],7,col);
 }
 text(616,191,'Linear in p',18,O);text(560,371,'Quadratic in p',18,T);
 let [p,lo,hi,gap]=D.loss[t-2].map(rat);
 stats([['Positive split p','10^−'+t],['Demand ≥',fmtSci(lo)],['True excess ≤',fmtSci(hi)],['Full overcharge / p ≥',f(D.loss[t-2][4]/1e5,5)]])
}
if(ix===2){
 let [q,ell,Gmin]=D.law[t].map(rat),X=x=>425+383*x,Y=y=>402-7.05*y;
 text(180,88,'CHANGE PER PAIR',16,G,'center','bold');
 for(let i of r(2))for(let j of r(2)){
   let a=45+136*j,b=115+136*i,v=(i?1-q:q)*(j?1-q:q);
   rect(a,b,132,132,i===j?'#0d625a':'#663e31');
   text(a+66,b+30,'XY'[i]+'XY'[j],15,W,'center');
   text(a+66,b+68,i===j?'+39.52':'−4',26,i===j?T:O,'center','bold');
   text(a+66,b+103,'w = '+f(v,4),15,W,'center')
 }
 text(181,424,'w = independent weight',16,G,'center');
 rows([0,10,20,30,40],Y,425,808);ticks([0,.25,.5,.75,1],X,431);
 legend(425,69,'Actual surplus',T);legend(618,69,'Gram floor',P);
 cursor(X(q),114,402);
 for(let [fn,col] of [[x=>43.52*(x*x+(1-x)*(1-x))-4,T],[x=>4+8*(2*x-1)**2,P]]){
   curve(x=>[X(x),Y(fn(x))],0,1,col);dot([X(q),Y(fn(q))],7,col)
 }
 text(610,468,'Probability q of X',17,W,'center');
 stats([['Cross price',0],['Population price',f(ell,5)],['Actual surplus',f(ell-4,5)],['Gram floor',f(Gmin,5)]])
}
if(ix===3){
 let X=x=>88+630*(x-1),Y=y=>421-622*y,limit=x=>(m.sqrt(x)-1)**2;
 let [s,q,d,cf]=D.domains[t-150].map(rat);
 const fill=(u,l,cap,col)=>poly([...r(100).map(j=>[X(1+j*l/99),Y(cap(1+j*l/99))]),...r(100).map(j=>[X(1+l-j*l/99),Y(u(1+l-j*l/99))])],col);
 fill(limit,1.15,x=>m.min(.55,x-1),'#374d55');
 fill(limit,1,x=>m.min(.29,x-1),'#115854');
 rows([0,.1,.2,.3,.4,.5],Y,88,812,j=>f(j,1));ticks([1,1.2,1.4,1.6,1.8,2],X,448,j=>f(j,1));
 text(66,70,'d',18,W,'right','bold');text(446,478,'Mean square radius   K',17,W,'center');
 curve(x=>[X(x),Y(limit(x))],1,2.15,P);line([X(1),Y(0)],[X(1.55),Y(.55)],G,2,[5,4]);
 line([X(1.29),Y(.29)],[X(2),Y(.29)],T,2);
 line([X(2),Y(limit(2))],[X(2),Y(.29)],T,2);
 line([X(2),Y(.2)],[X(2),Y(1/3)],O,4);dot([X(2),Y(d)],9,O);
 text(380,293,'Certified band',20,T,'center','bold');text(500,228,'d = 0.29',17,T);
 text(223,117,'Impossible',17,G,'center');text(593,125,'Outside the band',17,W,'center');
 text(632,406,'Constant radius',16,P,'center');
 dot([X(197/125),Y(12/125)],6,W);text(X(197/125)-10,Y(12/125)+4,'10-site check',16,W,'right');
 stats([['Upper radius s',f(s,2)],['Mass on s',f(q,5)],['Spread d',f(d,5)],['Coefficient of V',f(cf,5)]])
}
if(ix===4){
 const rad=t*m.PI/180,delta=x=>2*m.sin(x*m.PI/360),X=x=>514+1.65*x,Y=y=>394-132*y,proj=p=>tr(p,157,230,245);
 for(let i of r(11)){
   let a=m.PI*(i-5)/12;
   curve(b=>proj([m.cos(a)*m.cos(b),m.cos(a)*m.sin(b),m.sin(a)]),0,2*m.PI,L,[],1)
 }
 for(let i of r(12)){
   let b=m.PI*i/6;
   curve(a=>proj([m.cos(a)*m.cos(b),m.cos(a)*m.sin(b),m.sin(a)]),-m.PI/2,m.PI/2,L,[],1)
 }
 curve(a=>[230+157*m.cos(a),245+157*m.sin(a)],0,2*m.PI,G,[],1.4);
 function arrow(A,B,col){
    line(A,B,col,4);
    let x=B[0]-A[0],y=B[1]-A[1],h=m.hypot(x,y);
    if(h<13)return;
    x/=h;y/=h;
    poly([B,[B[0]-16*x+7*y,B[1]-16*y-7*x],[B[0]-16*x-7*y,B[1]-16*y+7*x]],col)
 }
 const origin=proj([0,0,0]),wedge=proj([0,0,1]),split=proj([m.sin(rad),0,-m.cos(rad)]);
 arrow(origin,wedge,T);arrow(origin,split,O);dot(origin,6,W);
 curve(u=>proj([m.sin(u),0,-m.cos(u)]),0,m.PI,W,[],1);
 legend(84,448,'Wedge',T);legend(228,448,'Split',O);
 text(662,83,'RESIDUAL LENGTH',17,G,'center','bold');
 rows([0,.5,1,1.5,2],Y,514,811);ticks([0,45,90,135,180],X,422,x=>x+'°');
 curve(x=>[X(x),Y(delta(x))],0,180,P);
 cursor(X(t),123,394);dot([X(t),Y(delta(t))],7,P);
 text(665,460,'Angle from opposition',17,W,'center');
 stats([['Angle',t+'°'],['Wedge / p','1/3'],['Split / p','1/3'],['Residual / p',f(delta(t)/3,6)]])
}
if(ix===5){
 let a=D.ring.map(p=>p.map(rat)),z=0,sz=37;
 const pen=(v)=>{let col=v>=0?[98,225,199]:[255,185,105],u=m.sqrt(m.abs(v));return 'rgb('+col.map((x,i)=>m.round(u*x+(1-u)*[14,48,59][i])).join(',')+')'};
 for(let i=0;i<8;i++){
   for(let j=0;j<8;j++){
    let x=(1+a[i][0]*a[j][0]+a[i][1]*a[j][1])/2,b=(-1)**(i+j)*x**(t+1);z+=b/64;
    rect(62+j*sz,99+i*sz,sz-1,sz-1,pen(b));
   }
   text(80+i*sz,84,i+1,15,W,'center');text(48,122+i*sz,i+1,15,W,'right');
 }
 for(let i=0;i<296;i++)rect(62+i,417,1,12,pen(i/147.5-1));
 for(let v of [-1,0,1])text(210+v*148,453,v,15,W,'center');
 let X=x=>464+21*x,Y=v=>389-2380*v;
 text(634,84,'INDEPENDENT GRAM MEAN',16,G,'center','bold');
 rows([0,.025,.05,.075,.1],Y,464,800,v=>f(v,3));
 for(let i=0;i<=16;i++){
   let v=rat(D.gram[i]);line([X(i),Y(0)],[X(i),Y(v)],i===t?O:P,9);dot([X(i),Y(v)],5,i===t?O:P)
 }
 ticks([0,4,8,12,16],X,420);text(632,454,'Overlap power  h',17,W,'center');
 stats([['Power h',t],['Ordered pairs',64],['Diagonal share','0.125000'],['Gram mean',f(m.max(0,z),7)]])
}
if(ix===6){
 const v=2+.01*t;
 const panel=(left,x,tag)=>{
    const grid=left?D.mesh:D.cells,a=u=>left?2/(1-u/5):2+.5*u;
    const X=s=>x+584*(s-2),Y=s=>390-584*(s-2);
    let pal=left?['#205266','#347986','#5cbcba','#e2f1c8']:['#753f30','#a85d39','#dd8955','#ffbb6b','#fff2c8'],active=0;
    for(let [i,j,n] of grid){
       let xl=a(i/n),xr=a((i+1)/n),yb=a(j/n),yt=a((j+1)/n);
       if((v>yb-1e-10&&v<yt-1e-10)||(t===50&&yt===2.5))active++;
       let spaced=n<64?1.1:-.35;
       rect(X(xl),Y(yt),X(xr)-X(xl)-spaced,Y(yb)-Y(yt)-spaced,pal[m.log2(n)-(left?6:4)]);
    }
    for(let g of [2,2.25,2.5])text(x-11,Y(g)+5,g,15,G,'right');
    ticks([2,2.25,2.5],X,415);
    line([x-3,Y(v)],[x+295,Y(v)],W,2.2);
    dot([x-1,Y(v)],5,W);dot([x+293,Y(v)],5,W);
    text(x+146,77,tag,17,W,'center','bold');
    text(x,465,'Depth',16,W);
    pal.forEach((col,i)=>{rect(x+55+i*49,450,18,18,col);text(x+80+i*49,465,i+(left?6:4),16,W)});
    return active
 };
 let left=panel(true,84,'191    /    ROOTED TESTS'),right=panel(false,491,'194    /    SPLIT COEFFICIENTS');
 stats([['Horizontal axis','r²'],['Section at t²',f(v,2)],['191 cut / total',left+' / '+D.mesh.length],['194 cut / total',right+' / '+D.cells.length]])
}
if(ix===7){
 let X=x=>88+713*x,Y=y=>417-y*250,d=t/1000;
 const old=z=>.4995*z+.68*(.999*z)**2,nu=z=>.42*z*z;
 rows([0,.2,.4,.6,.8,1,1.2],Y,88,801);
 ticks([0,.2,.4,.6,.8,1],X,444);
 text(444,479,'Wedge norm   d',17,W,'center');
 legend(90,73,'Earlier angular test',O);legend(413,73,'Reduced angular test',T);
 cursor(X(d),102,417);
 for(let [fn,col] of [[old,O],[nu,T]]){
    curve(x=>[X(x),Y(fn(x))],0,1,col);dot([X(d),Y(fn(d))],7,col)
 }
 stats([['Wedge d',f(d,3)],['Earlier test',f(old(d),8)],['New test',f(nu(d),8)],['Ratio',f(old(d)/nu(d),3)]])
}
if(ix===8){
 let X=x=>90+10700*(x-.035),Y=y=>425-y*870,u=t/1000;
 let h=x=>(m.sqrt(.00021)+m.sqrt(.00012))/m.sqrt(x);
 rows([0,.1,.2,.3,.4],Y,90,786);
 ticks([.035,.05,.06,.07,.08,.09,.1],X,449);
 text(442,480,'Assumed lower bound on mean positive overlap',17,W,'center');
 line([90,Y(.375)],[786,Y(.375)],O,3,[6,5]);text(788,Y(.375)-11,'Required ceiling on the lower sector',16,O,'right');
 line([90,Y(.227)],[786,Y(.227)],P,2.5);text(788,Y(.227)-12,'Two-set estimate',16,P,'right');
 curve(x=>[X(x),Y(h(x))],.035,.1,T);text(777,Y(.115)-6,'Weighted estimate',16,T,'right');
 cursor(X(u),80,425);dot([X(u),Y(h(u))],7,T);
 stats([['Overlap floor',f(u,3)],['Row reserve ≤','0.000015'],['Two-set bound','< 0.227'],['Weighted bound ≤',f(D.weighted[t-35]/1e5,5)]])
}
if(ix===9){
 let X=x=>95+988*(x-1.9),Y=y=>413-7.8*(y-25);
 rect(95,Y(65),X(2.6)-95,Y(25)-Y(65),'#394d55');
 rect(X(2),Y(65),X(2.5)-X(2),Y(40)-Y(65),'#115854');
 line([X(2),Y(40)],[X(2.5),Y(40)],T,3);
 rows([25,30,35,40,45,50,55,60,65],Y,95,X(2.6));
 ticks([1.9,2,2.1,2.2,2.3,2.4,2.5,2.6],X,441);
 text(83,71,'−log₁₀ p',16,W,'center');text(446,475,'Projected radius square   r²',17,W,'center');
 text(440,Y(54),'Certified for arbitrary orientations',20,T,'center','bold');
 text(440,Y(32),'Outside this bound',18,W,'center');
 line([X(2),Y(t)],[X(2.5),Y(t)],O,3);dot([X(2),Y(t)],6,O);dot([X(2.5),Y(t)],6,O);
 stats([['Split p','10^−'+t],['n at ratio 10⁻⁷','10^−'+(t+7)],['r² − R²','2.3 × 10^−'+(2*t+1)],['Guaranteed gain',t>=40?'10^−'+(2*t+2):'Outside']])
}
if(ix===10){
 const x=t/100,X=x=>95+354*x,Y=y=>331-435*y,k=228/155;
 rows([-.2,-.1,0,.1,.2,.3,.4,.5],Y,95,803);ticks([0,.25,.5,.75,1,1.25,1.5,1.75,2],X,443);
 text(445,478,'Normalized offset   x = −a / d²',17,W,'center');
 legend(94,69,'Positive part',T);legend(436,69,'Below zero',O);
 line([X(0),Y(.456)],[X(k),Y(0)],T,4);line([X(k),Y(0)],[X(2),Y(0)],T,4);
 line([X(k),Y(0)],[X(2),Y(-.164)],O,3,[5,6]);
 line([X(k),110],[X(k),Y(0)],G,1.5,[4,5]);text(X(k)-8,145,'228 / 155',17,W,'right');
 text(363,199,'0.456 − 0.31x',19,T);
 cursor(X(x),110,418);dot([X(x),Y(m.max(0,.456-.31*x))],7,W);
 stats([['x',f(x,2)],['Scaled linear term',f(-.31*x,4)],['Before clipping',f(.456-.31*x,4)],['Positive part',f(m.max(0,.456-.31*x),4)]])
}

if(ix===11){
 const X=x=>86+360*(x-1),Y=y=>423-41*y,B0=104/35;
 const val=r=>{
   let p=(1+r)/2,n=(r-1)*t/100,a=r*r-1+(p*p+n*n)/2,u=r*r-1+p*n,h=(r-1)*p+(r+1)*n,L=u*u+h*h,d=m.sqrt(a*a+B0*(B0-2)*L);
   return d<=6?B0*L/(a+d):12*B0*L/((6+a)**2+B0*(B0-2)*L)
 };
 rows([0,1,2,3,4,5,6,7,8],Y,86,806);ticks([1,1.25,1.5,1.75,2,2.25,2.5,2.75,3],X,448);
 for(let i=0;i<400;i++){
  let r=1+i/200,s=1+(i+1)/200;
  line([X(r),Y(r*r-1)],[X(s),Y(s*s-1)],T,3);
  line([X(r),Y(val(r))],[X(s),Y(val(s))],O,3)
 }
 legend(86,68,'Raw R² − 1',T);legend(380,68,'Pointwise charge',O);
 line([86,Y(1)],[806,Y(1)],W,1.4,[3,5]);text(796,Y(1)-9,'mean threshold',14,W,'right');
 text(446,479,'Raw radius   R',17,W,'center');
 stats([['n / (R − 1)',t+'%'],['Charge at R = √2',f(val(m.sqrt(2)),6)],['At R = 2',f(val(2),6)],['At R = 3',f(val(3),6)]])
}
if(ix===12){
 const k=t/10000,X=x=>86+720*(x-.02)/.13,Y=y=>284-432*(y-.75),W0=x=>.8+4*x/(1+4*x),D0=x=>.625+9*x/(1+4*x);
 rows([.8,.9,1,1.1,1.2,1.3,1.4,1.5],Y,86,806);ticks([.02,.04,.06,.08,.1,.12,.14],X,322);
 for(let i=0;i<260;i++){
  let r=.02+i/2000,s=r+.0005;
  line([X(r),Y(W0(r))],[X(s),Y(W0(s))],T,3);
  line([X(r),Y(D0(r))],[X(s),Y(D0(s))],O,3)
 }
 legend(86,62,'W',T);legend(225,62,'D',O);
 dot([X(7/172),Y(.94)],6,W);text(X(7/172),Y(.94)-22,'7 / 172',16,W,'center');
 rect(X(1/26),363,X(11/76)-X(1/26),32,'#116860');
 rect(X(23/200),416,X(.14)-X(23/200),32,'#116860');
 rect(X(7/172),416,X(23/200)-X(7/172),32,'#40535a');
 text(486,385,'W   /   positive split sector',16,W,'center');text(399,438,'First unrestricted threshold unknown',16,W,'center');text(679,438,'W   /   global',15,W,'center');
 cursor(X(k),92,459);dot([X(k),Y(W0(k))],5,T);dot([X(k),Y(D0(k))],5,O);
 stats([['κ',f(k,4)],['W price',f(W0(k),7)],['D price',f(D0(k),7)],['D minus W',f(D0(k)-W0(k),7)]])
}

if(ix===13){
 const X=x=>88+719*x,Y=y=>421-.079*y,rc=m.sqrt(93/23),B0=104/35,lim=1e6*((rc+1)/(B0*(rc-1))-1),a=t/1e6;
 const val=d=>1e6*(4*a+(1.25-d*d)*a*a)/(1+d*d*a*a);
 rect(88,Y(lim),719,421-Y(lim),'#115854');
 rows([0,1000,2000,3000,4000],Y,88,807);
 ticks([0,.2,.4,.6,.8,1],X,445,x=>x==1?'∞':f((1+x)/(1-x),2));
 line([88,Y(lim)],[807,Y(lim)],T,2,[4,4]);
 for(let j=0;j<300;j++)line([X(j/300),Y(val(j/300))],[X((j+1)/300),Y(val((j+1)/300))],O,4);
 text(446,478,'Raw radius R    /    compactified by (R − 1) / (R + 1)',17,W,'center');
 legend(94,68,'T* threshold',T);legend(401,68,'Two-split ratio',O);
 text(441,342,'Certified for mean R² ≤ 2',18,W,'center');
 stats([['α',f(a,6)],['T*',f(1+lim/1e6,10)],['Largest ratio',f(1+val(0)/1e6,10)],['Certificate',val(0)<=lim?'Covered':'Inconclusive']])
}
