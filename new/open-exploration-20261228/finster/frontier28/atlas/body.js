const grid=(ys,Y,a=86,b=812,n=3)=>ys.forEach(y=>{line([a,Y(y)],[b,Y(y)],L);text(a-13,Y(y)+5,f(y,n),14,G,'right')})
const xt=(xs,X,lab='')=>{xs.forEach(x=>text(X(x),452,String(x),14,G,'center'));text(439,480,lab,15,W,'center')}
const trace=(rows,X,Y,col,wd=3)=>{for(let j=1;j<rows.length;j++)line([X(rows[j-1]),Y(rows[j-1])],[X(rows[j]),Y(rows[j])],col,wd)}
const mark=(x,y,col=W)=>{line([x,65],[x,428],col,1,[4,5]);dot([x,y],6,col)}
if(ix===0){
 let nodes=[],dir=(i,j)=>{let k=6*m.min(i,j)+m.max(i,j),u=[m.sin(13*k+.1),m.cos(7.1*k),m.sin(2*k+.7)],h=m.hypot(...u);return u.map(a=>a*(i<j?1:-1)/h)}
 for(let i of r(6)){
   let u=r(6).filter(j=>j!==i).map(j=>dir(i,j));
   for(let k of r(32))if(r(5).filter(j=>k>>j&1).length===3)for(let l of r(32))if((l&k)===l){let v=r(3).map(a=>u.reduce((s,x,b)=>s+x[a]*(k>>b&1)*(l>>b&1?-1:1),0)/m.sqrt(3));nodes.push([tr(v,114,286,262),i===t?5:2.6,i===t?T:"#426674"])}
   for(let j of r(32)){let signs=r(5).map(k=>j>>k&1?-1:1),v=r(3).map(k=>u.reduce((a,x,b)=>a+signs[b]*x[k],0)/m.sqrt(5));nodes.push([tr(v,114,286,262),i===t?6:3,i===t?P:'#4c717e'])}
   for(let j=i+1;j<6;j++)for(let s of [-1,1]){let hot=i===t||j===t;nodes.push([tr(dir(i,j).map(a=>s*a),114,286,262),hot?10:4,hot?O:'#74909a'])}
 }
 if(nodes.length!==702||nodes.filter(q=>q[1]>=5).length!==122)throw Error("direction counts")
 nodes.sort((p,q)=>(p[1]>=5)-(q[1]>=5)||p[0][2]-q[0][2]);for(let [p,w,col] of nodes)if(w===10)line([286,262],p,col,1);for(let [p,w,col] of nodes)dot(p,w,col)
 let C=r(6).map(j=>[694+105*m.cos(1.047*j),226+105*m.sin(1.047*j)])
 for(let i of r(6))for(let j=i+1;j<6;j++)line(C[i],C[j],i===t||j===t?O:L,2)
 C.forEach((p,i)=>{dot(p,i===t?13:8,i===t?O:G);text(p[0],p[1]-18,i,16,W,'center')})
 text(694,392,'Six centers',17,W,'center');text(694,421,'15 shared axis pairs',16,O,'center')
 stats([['Active center',t],['Signed axes','30'],['Ternary directions','480'],['Full corners','192']])
}
if(ix===2){
 let [[k,l,h,m0],M]=D.cells[t],col={H:T,zero:P,slope:O,local:S,outside:'#314149'},F={1:1,3:.6,5:.5},X={1:1.41422,3:1.4697,5:1.58114},a=2*k*F[k]**2,b=2*l*F[l]**2,o=2*F[k]*F[l]*(h-2*m0)
 let X0=x=>82+366*x/X[k],Y0=y=>428-366*y/X[l]
 for(let [path,method] of M){let x=82,y=428,w=366;for(let u of path){w/=2;x+=(u%2)*w;y-=(u>>1)*w}rect(x,y-w,m.max(w-.55,.58),m.max(w-.55,.58),col[method])}
 for(let z of [1,1.13]){
    if(k===3)line([X0(z),62],[X0(z),428],B,1.2)
    if(l===3)line([82,Y0(z)],[448,Y0(z)],B,1.2)
 }
 for(let sign of [-1,1]){
   let q=null
   for(let i=0;i<=1800;i++){
     let x=i*m.sqrt(a)/1800,y=(-o*x+sign*m.sqrt(m.max(0,(a*b-o**2)*(a-x*x))))/a
     if(y>=0&&y<=X[l]){let p=[X0(x),Y0(y)];if(q){line(q,p,B,4);line(q,p,W,1.5)}q=p}else q=null
   }
 }
 for(let x of [0,.5,1,1.4]){text(X0(x),452,String(x),15,G,'center');text(70,Y0(x)+5,String(x),15,G,'right')}
 text(497,96,'Support sizes',16,G); text(795,96,k+'   ×   '+l,20,W,'right')
 text(497,135,'Overlap',16,G);text(795,135,h,20,W,'right')
 text(497,174,'Disagreements',16,G);text(795,174,m0,20,W,'right')
 let counts=Object.keys(col).map(u=>M.filter(z=>z[1]===u).length)
 Object.entries(col).forEach(([u,color],j)=>{let y=248+40*j;rect(497,y-13,15,15,color);text(524,y,u,16,W);rect(605,y-12,120*counts[j]/M.length,12,color);text(795,y,counts[j],17,W,'right')})
 stats([['Selected relation',t],['Accepted',M.length-counts[4]],['Excluded',counts[4]],['Unproved in domain','0']])
}
if(ix===3){
 let p=t/100,N=1+.52*p,b=1.52*p/N
 ;[p,b].forEach((a,i)=>{
    let x=82+i*418
    text(x+140,86,i?'Reweighted':'Original',20,W,'center')
    ;[1-a,a].forEach((v,j)=>[1-a,a].forEach((u,k)=>{
        let color=[P,G,G,T][j+2*k],xx=x+k*140,yy=121+j*140
        rect(xx,yy,135,135,L);rect(xx,yy+135-135*u*v,135,135*u*v,color);rect(xx+21,yy+46,93,39,B)
        text(xx+67,yy+73,f(u*v*100,1)+'%',22,W,'center');text(x+67+j*140,426,'x = '+j,16,G,'center')
        text(x-15,yy+72,j,16,G,'right')
    }))
 })
 line([390,262],[470,262],O,2);poly([[457,254],[474,262],[457,270]],O)
 text(430,239,'tilt',17,O,'center');text(430,470,'Row and column use the same law',16,G,'center')
 stats([['Mean x',f(p,2)],['N²',f(N)],['New mass at x = 1',f(b)],['Guaranteed excess ≥',f(p/400,6)]])
}
if(ix===4){
 let j=t/1000,X=i=>78+1840*i,Y=i=>434-1840*i,Z=i=>518+1460*i
 let tone=u=>{let g=m.log10(u);let a=g< -6?.07*(g+10):.28+.24*(g+6);return 'rgb('+[241-164*a,126+106*a,91+113*a].join(',')+')'}
 for(let [a,b,u,v,s] of D.mesh)rect(X(a),Y(v),m.max(.3,X(b)-X(a)-.4),m.max(.3,Y(u)-Y(v)-.4),tone(s))
 line([78,Y(j)],[446,Y(j)],B,4);line([78,Y(j)],[446,Y(j)],W,1.7)
 let row=D.mesh.filter(([a,b,u,v])=>u<=j&&(j<v||j===.2&&v===.2)),M=m.min(...row.map(a=>a[4])),V=x=>392-35*(m.log10(x)+10)
 text(518,91,'Section   j = '+f(j,3),18,W)
 for(let i of [0,.05,.1,.15,.2]){text(X(i),458,f(i,2),15,G,'center');text(68,Y(i)+5,f(i,2),15,G,'right');text(Z(i),413,f(i,2),14,G,'center')}
 for(let i of [-10,-8,-6,-4,-2]){let y=V(10**i);text(510,y+4,i,14,G,'right');line([518,y],[810,y],L)}
 for(let [a,b,u,v,s] of row){rect(Z(a),V(s),m.max(1,Z(b)-Z(a)-.35),392-V(s),tone(s))}
 text(661,451,'i   /   first spectral mark',15,W,'center')
 stats([['Cells on section',row.length],['Section minimum',M.toExponential(3)],['Global minimum','8.634e−10'],['Open cells','0']])
}
if(ix===5){
 let d=t/1e4,h=.999*d,j=(a,s)=>a<=-s?0:a<s?.5*(a+s)+.68*(a+s)**2:a*(1+a)+1.72*s*s,
 target=a=>a>=h&&h<=.01?a*(1+a)+.98*h*h:j(a,h),lower=a=>m.max(0,a*(1+a)+.98*d*d),X=x=>86+726*(x+1.5)/3,Y=y=>425-200*y
 grid([0,.4,.8,1.2,1.6],Y,86,812,1);xt([-1.5,-1,-.5,0,.5,1,1.5],X,'Contact offset a / d')
 for(let [func,color,wd] of [[lower,O,3],[a=>j(a,d),P,7],[target,T,2.4]]){
    let u=x=>[X(x),Y(func(x*d)/d)]
    curve(u,-1.5,.999-1e-10,color,[],wd)
    curve(u,.999+1e-10,1.5,color,[],wd)
 }
 for(let [i,z,color] of [[0,'j(d)',P],[1,'J*',T],[2,'trace hinge',O]]){let y=86+i*30;line([105,y],[144,y],color,4);text(156,y+5,z,16,color)}
 line([X(-.5),76],[X(-.5),425],W,1,[4,5]);dot([X(-.5),Y(target(-.5*d)/d)],7,T)
 text(412,84,'All values divided by d',16,G)
 stats([['Wedge d',f(d)],['At a = −d/2',f(-d/2,6)],['J* / d',f(target(-d/2)/d,6)],['Trace hinge / d',f(lower(-d/2)/d,6)]])
}
if(ix===6){
 let h=t/1e4,X=x=>86+726*x/.01,Y=y=>425-11000000*y,p=x=>.003*x*(1-x),w=x=>.0015*x,b=x=>.14*x*x
 grid([0,5,10,15,20,25,30],z=>Y(z/1e6),86,812,0);xt([0,.002,.004,.006,.008,.01],X,'Reduced wedge h')
 for(let [u,col] of [[p,T],[w,P],[b,O]]){curve(x=>[X(x),Y(u(x))],0,.01,col);dot([X(h),Y(u(h))],7,col)}
 line([X(h),62],[X(h),425],W,1,[4,5])
 for(let [i,z,color] of [[0,'Endpoint payment',T],[1,'Uniform bound',P],[2,'Required',O]]){let y=87+i*31;line([105,y],[144,y],color,4);text(156,y+5,z,16,color)}
 stats([['h',f(h)],['Endpoint × 10⁶',f(p(h)*1e6,3)],['Required × 10⁶',f(b(h)*1e6,4)],['Uniform / required',f(w(h)/b(h),3)]])
}
if(ix===7){
 let rows=r(4).map(i=>{let j=-1;return r(4).map(k=>i===k?0:++j===0?1:(t>>(2*i+j-1)&1)?-1:1)})
 let bad=0,gram=rows.map((a,i)=>rows.map((b,j)=>{let z=a.reduce((s,v,k)=>s+v*b[k],0);if(z&&j>i)bad++;return z}))
 ;[rows,gram].forEach((A,k)=>{
    let x=66+k*410;text(x+155,85,k?'Cosines':'Signs before normalization',19,W,'center')
    A.forEach((a,i)=>a.forEach((z,j)=>{
        let u=x+j*80,v=109+i*80,col=k?(i===j?P:z?S:T):z<0?O:z>0?T:G
        rect(u,v,75,75,z===0&&!k?'#16323b':col+'39')
        text(u+38,v+47,k?z===3?'1':z===0?'0':z>0?'2/3':'−2/3':z>0?'+':z<0?'−':'0',k?21:28,col,'center','bold')
    }))
 })
 text(220,465,'Spare axis orthogonal to every row',16,G,'center')
 text(634,465,bad?'Invalid frame   •   pink marks failures':'Valid conference frame',16,bad?S:T,'center')
 stats([['Failed pairs',bad],['Uniform price',f(.94+8*bad/45,6)],['Uniform excess',bad?8*bad+' / 45':'0'],['All weights ≥',bad?'1.14':'0.94']])
}
if(ix===8){
 let z=t/100,g=1/m.sqrt(1-z*z),lot=[],prices=[],sizes=[],lens=[]
 for(let k of [0,1]){
   let q=k?1.5:1,N=k?16:10,root=m.sqrt(q),base=r(N).map(i=>{
       if(!k)return r(5).map(j=>i>>1===j?(i%2?-1:1)*m.SQRT2:0)
       let s=r(4).map(j=>i>>j&1?-1:1);return s.concat(s.reduce((a,b)=>a*b)).map(a=>a/m.SQRT2)
   })
   let pts=base.map(v=>{
       let s=g*(root+z*v[0]),w=v.slice();w[0]=g*(v[0]+z*root)
       let [a,b,c0,d,e]=w,proj=[a+.66*d-.38*e,b+.43*d+.84*e,c0-.61*d+.46*e]
       sizes.push(1+s*s)
       return {s,w,proj}
   })
   let price=0,edges=[]
   pts.forEach((p,i)=>pts.forEach((o,j)=>{
       let dot=p.w.reduce((s,v,l)=>s+v*o.w[l],0),Q=(p.s*o.s)**2
       price+=.14*Q+m.max(0,(1+dot)**2-Q)
       if(j>i&&m.abs(1+dot-p.s*o.s)<1e-10)edges.push([i,j])
   }))
   if(edges.length!==(k?80:40))throw Error('edge count')
   let cen=r(3).map(j=>pts.reduce((s,p)=>s+p.proj[j],0)/N)
   pts.forEach(p=>{p.proj=p.proj.map((v,i)=>v-cen[i]);lens.push(m.hypot(...p.proj))})
   lot.push({pts,edges});prices.push(price/(N*N))
 }
 let low=m.min(...sizes),hi=m.max(...sizes),scale=158/m.max(...lens)
 lot.forEach(({pts,edges},k)=>{
   let x=223+414*k,pp=pts.map(p=>tr(p.proj,scale,x,254))
   text(x,76,k?'D     •     80 edges':'W     •     40 edges',20,W,'center')
   for(let [i,j] of edges)line(pp[i],pp[j],k?'#89b5d495':'#7bdfce9b',1.55)
   r(pts.length).sort((i,j)=>pp[i][2]-pp[j][2]).forEach(i=>{
       let h=(1+pts[i].s**2-low)/(hi-low);dot(pp[i],9,h>.66?O:h>.33?P:T)
   })
 })
 for(let [i,s,col] of [[0,'Lower third',T],[1,'Middle',P],[2,'Upper third',O]]){
    dot([176+i*194,458],7,col);text(194+i*194,463,s,16,col)
 }
 stats([['Minimum r²',f(low,4)],['Maximum r²',f(hi,4)],['Uniform W labels',f(prices[0],6)],['Uniform D labels',f(prices[1],6)]])
}
if(ix===9){
 const [a,b,n,price]=D.patterns[t],u=r(32).filter(j=>j.toString(2).replaceAll('0','').length%2===0)
 const time=i=>i===a||i===b?3/7:1;
 let sum=0,changes=0;
 for(let i of r(16))for(let j of r(16)){
   let edges=(u[i]^u[j]).toString(2).replaceAll('0','').length,flips=(time(i)<1)+(time(j)<1),
       g=i===j?1:edges===2?-1:[-3,3/7,-51/49][flips],s=1.5*time(i)*time(j),cost=.14*s*s+m.max(0,(1+g)*(1+g+2*s))
   let x=j*21,y=i*21+85
   rect(56+x,y,20,20,i===j?'#64818c':edges===2?T:[P,O,S][flips])
   let h=m.sqrt(cost/10.4);rect(470+x,y,20,20,'rgb('+[20+230*h,65+140*h,84-26*h].join(',')+')')
   sum+=cost;if(edges===4&&flips&&i<j)changes++
 }
 if(m.abs(sum/256-price)>1e-10||changes!==n)throw Error('pair matrix')
 for(let j of r(16))for(let base of [56,470]){
   let col=time(j)<1?O:G
   text(base+10+21*j,76,j,13,col,'center');text(base-8,100+21*j,j,13,col,'right')
 }
 text(224,455,'−1   contacts     /     −3   ordinary',16,W,'center')
 text(638,455,'Low    →    high     •     256 ordered pairs',16,W,'center')
 stats([['Reflected rows',[a,b].filter(i=>i>=0).join(', ')||'None'],['Changed nonedges',n],['Preserved contacts',80],['Uniform price',f(price,7)]])
}
if(ix===10){
 let acc=p=>{
  let g=1.25*m.sqrt(1-.16*p*p),c=1.25*g,R=1+g,v=1.5*m.sqrt(R),q=m.sqrt(c)/v,l=q-1/v,a=1/9-l,h=.999*4*p/27;
  let actual=.25*(m.sqrt(25/16*(1+.4*p))-m.sqrt(25/16*(1-.4*p)))**2,compare=v*v*(q*(a+h)+.68*(a+h)**2);
  let self=.14*p*p/4+4*(1.25-g)+(2.58*6.25-.72*3.25)*p*p+.25*p**4
  let L=.25*(.14*(g+1.25)**2+4*R+9+self+2*actual)
  return [(compare-actual)/2,self/4,(compare-actual)/2-self/4,L]
 };
 let X=p=>86+72600*p,Y=x=>425-185000*x,k=t/10000,v=acc(k);
 grid([0,.0005,.001,.0015],Y,86,812,4);xt([0,.002,.004,.006,.008,.01],X,'Positive block split   p');
 for(let [i,col,title] of [[0,P,'Cross excess'],[1,O,'Self correction'],[2,T,'Net loss']]){
    curve(p=>[X(p),Y(acc(p)[i])],0,.01,col)
    line([92+191*i,88],[128+191*i,88],col,4);text(138+191*i,94,title,16,W)
    dot([X(k),Y(v[i])],6,col)
 }
 mark(X(k),Y(v[2]),T)
 stats([['Split',f(k)],['Actual price',f(v[3],7)],['Projected price',f(v[3]+v[2],7)],['Net loss / p',f(v[2]/k,6)]])
}
if(ix===11){
 const X=p=>86+720*p,Y=g=>167-92000*g,F=p=>{
   let b=(1-p)*4/13+p*1061/5012,s=(1-p)*3301/28672+p*145257209/1313865728
   return [b,s,2*(1-8*b+7*b*b)/675,2*(1-8*b+7*s)/675]
 },v=F(t/100),a=F(0)[3],b=F(1)[3],s=-a/(b-a)
 grid([-.002,-.001,0],Y);xt([0,.2,.4,.6,.8,1],X,'Share of count law supported on 0, 1 and 5')
 line([86,Y(0)],[806,Y(0)],W,1.5);line([X(s),105],[X(s),420],O,2,[5,4]);text(X(s)-8,118,'Decoder tie',15,O,'right')
 for(let [j,col,lab] of [[2,T,'Independent histories'],[3,P,'Share N only']]){
   curve(p=>[X(p),Y(F(p)[j])],0,1,col)
   let l=94+(j-2)*245;line([l,74],[l+33,74],col,4);text(l+44,80,lab,16,W);dot([X(t/100),Y(v[j])],7,col)
 }
 stats([['Frame bias',f(v[0],6)],['Independent',f(v[2],7)],['Shared count',f(v[3],7)],['Tie at share',f(100*s,3)+'%']])
}
