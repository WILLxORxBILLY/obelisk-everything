const grid=(ys,Y,a=70,b=810,n=3)=>ys.forEach(y=>{line([a,Y(y)],[b,Y(y)],L);text(a-13,Y(y)+5,f(y,n),14,G,'right')})
if(ix===0){
 let ids=D.axes[m.floor((t-1)/8)],sign=r(3).map(i=>((t-1)>>i)&1?-1:1),rest=r(5).filter(i=>!ids.includes(i));
 let p=D.cube.map(v=>{
   let b=ids.map((a,i)=>v[a]*sign[i]),k=b.filter(x=>x>0).length;
   let x=v[rest[0]],y=v[rest[1]];
   return [...tr([b[0]+.120*x,b[1]-.090*x,b[2]+.165*y],118,310,264),k]
 })
 for(let i of r(32))for(let j of r(i)){
   let n=m.log2(i^j);
   if(!Number.isInteger(n))continue;
   let a=p[i],b=p[j],u=m.min(a[3],b[3]);
   line(a,b,rest.includes(4-n)?'#60818d':u>=2?'#35897f':u===1?'#355466':L,rest.includes(4-n)?1.3:.85,u===1?[3,5]:[])
 }
 for(let a of p.sort((x,y)=>x[2]-y[2]))dot(a,[5,5,9,14][a[3]],['#627581','#627581',P,T][a[3]])
 text(605,102,'LIMITING SHARE PER SITE',14,G)
 for(let j of r(3)){
   let y=154+j*84;
   dot([624,y],[14,9,5][j],[T,P,'#627581'][j]);text(654,y+4,['4 × 121 / 1072','12 × 49 / 1072','16 × 0'][j],19,W);
   text(654,y+28,['Three matches','Two matches','Fewer than two'][j],15,G);
 }
 text(605,412,'New mass   ≈   10 δ / 9',17,T)
 stats([['Preferred axes',ids.map((x,i)=>(sign[i]>0?'+':'−')+(x+1)).join('  ')],['Unused axes',rest.map(i=>i+1).join('  ·  ')],['Occupied clusters',26],['Minimum at order δ²','26 sites']])
}
if(ix===2){
 const v=D.b[t],z=(w,u,d)=>tr([(w-.5)*1.58,(u-.125)*6,1.4*d],157,331,260)
 let axes=[[1,0,-.42],[0,.25,-.42],[0,0,.6]],o=z(0,0,-.42);
 for(let i=0;i<5;i++)for(let j=0;j<2;j++)line(z(j?0:i/4,j?i/16:0,-.42),z(j?1:i/4,j?i/16:.25,-.42),'#245361')
 axes.forEach((p,i)=>{let l=z(...p);line(o,l,G,1.4);text(m.max(17,m.min(l[0],620)),m.max(57,m.min(l[1]+15,445)),['w','m','d'][i],18,P,'center')});
 let pts=D.b.map((v,i)=>[...z((v[0]+v[1])/2048,(v[2]+v[3])/2048,(v[4]+v[5])/2048),i]);
 for(let [x,y,b,i] of pts.slice().sort((a,b)=>a[2]-b[2])){c.globalAlpha=.75+.15*b;dot([x,y],4.6+1.5*b,T);c.globalAlpha=1}
 for(let i of [12,13])dot(pts[i],7,P);
 let [x,y]=pts[t];c.beginPath();c.arc(x,y,12,0,7);c.strokeStyle=W;c.lineWidth=2;c.stroke();
 text(646,88,'LABEL   '+t,19,W);text(646,116,'All partners certified',16,T);
 for(let i=0;i<3;i++){let a=174+62*i;text(646,a,['TRACE    w','PRODUCT    m','SPLIT    d'][i],13,G);text(646,a+25,v[2*i]+'   to   '+v[2*i+1],20,W)}
 text(646,404,'Units of 1 / 1024',16,G)
 let e=D.e.filter(x=>x[0]===t||x[1]===t)
 stats([['Label',t],['New partners',e.length],['New accepted leaves',e.reduce((a,b)=>a+b[3],0)],['Open pairs',0]])
}
if(ix===3){
 const a=r(92).map(()=>r(92).fill(0)),row=r(734).fill(0);
 for(let [i,j,q,n] of D.e){let x=i>>3,y=j>>3;a[x][y]+=n;a[y][x]=a[x][y];if(i===t)row[j]=n;if(j===t)row[i]=n}
 rect(58,65,368,368,'#163845');
 for(let i of r(92))for(let j of r(92))if(a[i][j]){c.globalAlpha=.3+.7*m.min(1,m.log10(1+a[i][j])/6);rect(58+i*4,65+j*4,4,4,T)}
 c.globalAlpha=1;
 for(let i of [0,184,368,552,733]){text(58+i/2,455,i,14,G,'center');text(46,70+i/2,i,14,G,'right')}
 line([58,67+4*(t>>3)],[426,67+4*(t>>3)],W,1,[4,3])
 text(476,85,'ADDITIONAL LEAVES   /   ROW '+t,15,T);
 for(let j of [0,2,4,6]){let y=360-j*37;line([513,y],[824,y],L);text(505,y+4,'10'+['⁰','','²','','⁴','','⁶'][j],13,G,'right')}
 row.forEach((v,i)=>{if(v){let x=513+.42*i;line([x,360],[x,359-37*m.log10(v)],P,1.4)}})
 text(513,383,'0',14,G);text(819,383,'733',14,G,'right');text(665,405,'Partner label',15,W,'center');
 text(476,450,'Blank row = parent proof suffices',15,G)
 stats([['Parent only','264,074'],['New pairs','5,671'],['New leaves','7,860,721'],['Full bulk floor','2⁻³⁵']])
}
if(ix===4){
 let X=x=>68+x*319,Y=y=>428-(y-.3)*285,h=t/100;
 function val(n,x,hinge=true){
   let a=D.cube.map(e=>x*e.slice(0,n).reduce((a,b)=>a+b,0)).sort((a,b)=>b-a),q=1e3,s=0
   for(let i of r(32)){s+=a[i];q=m.min(q,(100/3-s)/(i+1))}
   return a.reduce((v,y)=>{let p=.03*m.max(q+y,0);return v+40*p*p-2.4*y*p},n*.68*x*x+(n===1&&hinge?.16*x*x:0))
 }
 grid([.4,.6,.8,1,1.2,1.4],Y,68,807,1)
 for(let j of [0,.5,1,1.5,2])text(X(j),452,j,15,G,'center')
 c.save();c.beginPath();c.rect(66,81,746,347);c.clip()
 for(let [j,col] of [[1,P],[2,'#b389d8'],[3,T],[0,O]]){
    let a=j||1,u=x=>[X(x),Y(val(a,x,!!j))]
    curve(u,0,2.3,col,j?[]:[6,5],2.6);dot(u(h),6,col)
 }
 c.restore()
 for(let [i,n] of ['1 axis','2 axes','3 axes','1 without hinge'].entries())text(108+i*170,67,n,16,[P,'#b389d8',T,O][i])
 text(420,480,'Common component   h',15,W,'center')
 stats([['Section h',f(h,2)],['Three-axis value',f(val(3,h),5)],['True minimum','65 / 134'],['False witness','13 / 34']])
}
if(ix===5){
 let X=x=>100+(x-12)*82,Y=y=>413-(y-.1644)*317000
 grid([.1644,.1646,.1648,.165,.1652,.1654],Y,93,790,4)
 for(let j of [12,14,16,18,20])text(X(j),445,j,15,G,'center')
 for(let i of r(3)){
  let a=D.paths.slice(12*i+4,12*i+9),col=[T,P,'#d7a8f3'][i]
  line([100,Y(a[0][2])],[790,Y(a[0][2])],col,1.5,[4,3])
  for(let [x,y] of a)dot([X(x),Y(y)],6.5,col)
  text(790,Y(a[0][2])-7,['C1','C2','Fixed'][i],14,col,'right')
 }
 line([X(t),69],[X(t),414],W,1,[4,4]);text(436,477,'Exterior parameter    p = 2⁻ⁿ',16,W,'center')
 stats([['n',t],...r(3).map(i=>[['C1 limit','C2 limit','Fixed limit'][i],f(D.paths[12*i][2],9)])])
}
if(ix===6){
 let x=i=>67+60*i;
 for(let j of r(13)){let ok=j%3!==2;dot([x(j),100],ok?8:6,ok?T:O);text(x(j),132,j,15,ok?T:O,'center')}
 line([x(t/100),63],[x(t/100),114],W,2)
 text(66,171,'Available',15,T);text(172,171,'Missing',15,O);text(780,171,'Desired   '+f(t/100,2),15,W,'right')
 let X=n=>94+(n-12)*14.2,Y=v=>416-17300*v
 grid([0,.005,.01],Y,90,790,3)
 line([94,Y(25/2592)],[775,Y(25/2592)],O,1.3,[6,4])
 for(let [n,i,v] of D.coins)dot([X(n),Y(v)],6.3,i?O:T)
 for(let n of [12,18,24,30,36,48,60])text(X(n),444,n,14,G,'center')
 text(440,212,'Extra curvature   ·   two realized decoder sequences',17,W,'center')
 text(440,475,'Number of fresh readings   h',15,G,'center')
 stats([['Grid distance',f(m.min(...r(13).filter(i=>i%3!==2).map(i=>m.abs(i-t/100))),2)],['Aligned limit','0'],['Missing limit','25 / 2592'],['Each sample','h records']])
}
if(ix===7){
 let k=m.round(t/5),a=D.bias[39*21+k]
 for(let [d,b,v,o] of D.bias){
    rect(80+8*(d*1000-1),65+16*(20-20*b),8.2,16.1,v>=.94?(o>=.94?'#257877':T):'#22455e')
 }
 for(let j of [0,5,10,15,20])text(67,76+16*(20-j),f(j/20,2),14,G,'right')
 for(let j of [1,20,40,60,80,90])text(76+8*j,423,f(j/1000,3),14,G,'center')
 line([80,73+(20-k)*16],[800,73+(20-k)*16],W,1,[4,4])
 dot([396,73+(20-k)*16],6,W);text(432,450,'Mass parameter   d',15,G,'center')
 text(86,479,'Prior exclusion',15,'#65b8b6');text(317,479,'New exclusion',15,T);text(604,479,'Test undecided',15,P)
 stats([['Sign bias',f(a[1],2)],['Prior lower',f(a[3],6)],['Joint lower',f(a[2],6)],['Actual L',f(a[4],6)]])
}
if(ix===8){
 for(let i of r(80))for(let j of r(80)){
   let n=D.frame[i][j],x=n/18
   rect(42+j*4.55,70+i*4.55,4.7,4.7,n?'rgb('+(29+210*x**2)+','+(106+52*x)+','+(151-85*x)+')':T)
 }
 text(220,463,'0    ·    7    ·    8    ·    10    ·    13    ·    14    ·    17    ·    18',14,W,'center')
 let x=u=>492+315*u,y=v=>176-8300*v,a=t/100,h=729/335/64
 line([492,y(0)],[807,y(0)],G,1,[4,3])
 line([492,y(-.025)],[807,y(-.025+h)],P,3)
 line([x(a),78],[x(a),410],G,1,[4,4]);dot([x(a),y(-.025+a*h)],8,T)
 text(646,64,'Action derivative   S′',16,W,'center')
 text(483,y(0)+4,0,15,G,'right')
 text(500,408,'−1/40',16,T)
 text(809,87,'193/21440',15,O,'right')
 text(495,454,'Shared',15,W);text(809,454,'Independent',15,W,'right')
 dot([x(536/729),176],4,O)
 stats([['Fresh',t+'%'],['Excess C′',f(a*h*64,6)],['Action S′',f(-.025+a*h,7)],['Size T′',f(.9+4*a*h,7)]])
}
if(ix===9){
 let masks=D.state[t-1],bin=x=>x.toString(2).padStart(3,'0'),lab=x=>[0,0,0,1,0,1,1,2][x],keys=[]
 for(let i of r(8)){
   let y=105+i*41
   text(66,y+21,bin(i),17,W,'center')
   let k=masks.map(j=>lab(i^j)).join('')
   if(!keys.includes(k))keys.push(k)
   masks.forEach((j,l)=>{
       let x=100+l*61,b=lab(i^j)
       rect(x,y,55,35,['#244653',P,T][b])
       text(x+27,y+23,[0,49,121][b],17,b?B:G,'center','bold')
       if(!i)text(x+27,89,bin(j),15,G,'center')
   })
   text(622,y+22,'S'+(keys.indexOf(k)+1),17,T,'center')
 }
 line([661,60],[661,440],L)
 text(62,73,'Bits',15,G,'center');text(617,73,'State',15,G,'center')
 for(let [i,v] of ['Absent','Light','Heavy'].entries()){
    rect(687,131+55*i,25,25,['#244653',P,T][i]);text(725,150+55*i,v,16,W)
 }
 text(690,322,'Numerator',15,G);text(690,345,'over 1072',16,W)
 text(80,463,'Column headers    /    XOR mask on the preferred triple',15,G)
 stats([['Attainable masks',masks.length],['Current labels',3],['Future states',keys.length],['Both, full menu',32]])
}
if(ix===10){
 const X=v=>82+(v-7)*53,Y=v=>413-(v-.155)*11200
 grid([.155,.16,.165,.17,.175,.18,.185],Y,82,805)
 for(let j of [7,9,11,13,15,17,19])text(X(j),439,j,15,G,'center')
 const price=u=>{let p=2*u/(.9+m.sqrt(.81+1321*u/80));return (41/1280+1321/(320*36))*(p/u)**2}
 for(let [v,col] of [[4225/23328,P],[128725/781488,T]])line([82,Y(v)],[805,Y(v)],col,1.2,[6,5])
 curve(v=>[X(v),Y(price(2**(-v)))],7,20.5,P,[],2)
 let [power,u,s,b]=D.branches[t-1]
 line([X(-m.log2(u)),76],[X(-m.log2(u)),415],W,1,[4,4])
 for(let j of r(9)){
    let x=D.branches[j][1],a=X(-m.log2(x))
    dot([a,Y(D.paths[j][1])],t-1===j?10:6,T)
    dot([a,Y(price(x))],t-1===j?10:6,P)
 }
 text(775,100,'42 sites   ·   symmetric',16,P,'right')
 text(775,332,'26 sites   ·   selected',16,T,'right')
 text(433,474,'−log₂ δ     /     approaching the word budget  →',16,G,'center')
 stats([['T',f(b,10)],['S   ·   selected',f(s,11)],['S   ·   symmetric',f(1/80-u/36+price(u)*u*u,11)],['Limiting gap / δ²','25625/1562976']])
}
