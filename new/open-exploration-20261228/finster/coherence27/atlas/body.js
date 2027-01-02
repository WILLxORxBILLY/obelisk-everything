const grid=(ys,Y,a=86,b=812,n=3)=>ys.forEach(y=>{line([a,Y(y)],[b,Y(y)],L);text(a-13,Y(y)+5,f(y,n),14,G,'right')})
const xt=(xs,X,lab='')=>{xs.forEach(x=>text(X(x),452,String(x),14,G,'center'));text(439,480,lab,15,W,'center')}
const trace=(rows,X,Y,col,wd=3)=>{for(let j=1;j<rows.length;j++)line([X(rows[j-1]),Y(rows[j-1])],[X(rows[j]),Y(rows[j])],col,wd)}
const mark=(x,y,col=W)=>{line([x,65],[x,428],col,1,[4,5]);dot([x,y],6,col)}
if(ix===3){
 let M=D.cells[t],col={H:T,zero:P,slope:O,local:S},a=t<5?2:2.5,b=t<3?2:2.5,o=[2,-2,0,1,-1,2.5,1.5,.5,-.5,-1.5,-2.5][t],X=a===2?1.41422:1.58114,Y=b===2?1.41422:1.58114
 for(let [path,method] of M){
   let x=86,y=428,h=366
   for(let k of path){h/=2;x+=(k%2)*h;y-=(k>>1)*h}
   rect(x,y-h,m.max(h-.6,1),m.max(h-.6,1),col[method])
 }
 for(let sign of [-1,1]){
   let q=null
   for(let i=0;i<=1200;i++){
     let x=i*m.sqrt(a)/1200,y=(-o*x+sign*m.sqrt(m.max(0,(a*b-o**2)*(a-x*x))))/a
     if(y>=0&&y<=Y){let p=[86+366*x/X,428-366*y/Y];if(q){line(q,p,B,4);line(q,p,W,1.5)}q=p}else q=null
   }
 }
 for(let x of [0,.5,1,1.4]){text(86+366*x/X,452,String(x),15,G,'center');text(74,433-366*x/Y,String(x),15,G,'right')}
 let lab=['Same axis','Opposite axes','Orthogonal','Positive mixed','Negative mixed',...r(6).map(j=>'Hamming '+j)]
 r(11).forEach(i=>{let y=74+34*i;text(494,y,lab[i],15,i===t?W:G);rect(625,y-11,125*D.cells[i].length/1036,11,i===t?O:L);text(803,y,String(D.cells[i].length),15,i===t?O:G,'right')})
 stats([['Selected',lab[t]],['Rectangles',M.length],['Depth',m.max(...M.map(p=>p[0].length))],['Missing area','0']])
}
if(ix===0){
 let nodes=[],dir=(i,j)=>{let k=6*m.min(i,j)+m.max(i,j),u=[m.sin(13*k+.1),m.cos(7.1*k),m.sin(2*k+.7)],h=m.hypot(...u);return u.map(a=>a*(i<j?1:-1)/h)}
 for(let i of r(6)){
   let u=r(6).filter(j=>j!==i).map(j=>dir(i,j));
   for(let j of r(32)){let signs=r(5).map(k=>j>>k&1?-1:1),v=r(3).map(k=>u.reduce((a,x,b)=>a+signs[b]*x[k],0)/m.sqrt(5));nodes.push([tr(v,103,286,262),i===t?6:3,i===t?signs.reduce((a,b)=>a*b)>0?T:P:'#4c717e'])}
   for(let j=i+1;j<6;j++)for(let s of [-1,1]){let hot=i===t||j===t;nodes.push([tr(dir(i,j).map(a=>s*a),103,286,262),hot?10:4,hot?O:'#74909a'])}
 }
 nodes.sort(([p],[q])=>p[2]-q[2]);for(let [p,w,col] of nodes){if(w===10)line([286,262],p,col,1);dot(p,w,col)}
 let C=r(6).map(j=>[694+105*m.cos(1.047*j),226+105*m.sin(1.047*j)])
 for(let i of r(6))for(let j=i+1;j<6;j++)line(C[i],C[j],i===t||j===t?O:L,2)
 C.forEach((p,i)=>{dot(p,i===t?13:8,i===t?O:G);text(p[0],p[1]-18,i,16,W,'center')})
 text(694,399,'Six centers',17,W,'center');text(694,426,'15 unsigned axes',16,G,'center')
 stats([['Active center',t],['Axes in W','10 signed'],['Corners in D','16 per parity'],['Normalized price','47 / 50']])
}
if(ix===2){
 let a=t*m.PI/180,u=m.sin(2*a),v=m.sin(a),h=x=>2*x+2.72*x*x,C=r(5).map(i=>tr([m.sin(i*1.2566),m.cos(i*1.2566),.51*m.cos(2.513*i)],155,230,250)),d=(i,j)=>i+j===1?u:m.min(i,j)<2&&m.max(i,j)>=3?v:0
 for(let b of [0,1])for(let i of r(5))for(let j=i+1;j<5;j++){
    let z=d(i,j);if(b!==+(z>0))continue
    line(C[i],C[j],z?i+j===1?O:T:L,1+6*z)
 }
 C.forEach((p,i)=>{dot(p,12,i<2?O:P);text(p[0],p[1]-17,i+1,16,W,'center')})
 for(let i of r(5))for(let j of r(5)){
   let x=488+62*j,y=95+62*i,q=d(i,j)
   rect(x,y,59,59,i===j?B:q?i+j===1?'#87512a':'#16615e':L)
   text(x+30,y+35,i===j?'·':f(q*q,2),15,W,'center')
 }
 text(640,440,'Squared wedges',17,G,'center')
 stats([['Omitted square',f(u*u)],['Nine squares',f(4*v*v)],['Partial excess',f(.32*h(v))],['Full price',f(.94+.08*(4*h(v)+h(u)))]])
}
if(ix===4){
 let gamma=t/300
 for(let i=0;i<300;i++)for(let j=0;j<=130;j++){
    let q=10**(-1+5*i/299),z=j/130,b=1.06+2*q+.14*q*q,p=2-q*q+gamma*(1+q)**2*z,g=(m.max(.14,1-1.72*q*q,.14*p,.32*p-.18*q*q)-.94)/b+.25-5*z/12
    rect(88+i*2.4,420-j*2.7,2.6,2.9,g<0?'#ef8690':'hsl('+(177+19*m.min(1,g*4))+',63%,'+(13+52*m.min(1,m.sqrt(g/.45)))+'%)')
 }
 for(let z of [0,.25,.5,.75,1])text(75,425-z*351,z,15,G,'right')
 for(let i=0;i<=5;i++)text(88+144*i,447,[.1,1,10,100,1000,10000][i],14,G,'center')
 text(444,477,'Spectral mark q    •    vertical axis z = squared wedge',15,W,'center')
 dot([232,420],6,W);text(228,111,'+ more slack',16,B);if(t<500)text(660,361,'Red = failure',14,W)
 let Z=1/gamma
 stats([['Coefficient',t===500?'5 / 3':f(gamma)],['Entire domain',t>=500?'proved':'fails'],['Tail z at P = 1',f(Z)],['Tail slack / B',f(.25-5*Z/12)]])
}
if(ix===5){
 let X=k=>60+46*k,Y=v=>424-355*v/3.75,h=k=>{let b=m.floor(16/k),s=16-b*k;return ((k*b*(b-1)/2+s*b)*3.6288+([0,40,8,3][k]||0)*.7904)/128}
 grid([0,1,2,3],Y,86,815,1)
 for(let k=1;k<=16;k++){
   let p=X(k),y=Y(h(k))
   rect(p-15,y,30,m.max(.8,424-y),k===t?O:T);text(p,449,k,15,G,'center')
 }
 text(446,480,'Number of available labels',15,W,'center')
 text(545,103,'Last four merges',16,W,'center')
 for(let i=0;i<5;i++){let x=397+76*i;rect(x,253-i*27,42,m.max(1,i*27),16-i===t?O:P);text(x+21,273,16-i,14,G,'center');text(x+21,244-i*27,f(h(16-i),4),13,W,'center')}
 stats([['Labels',t],['Cost hidden',f(h(t),5)],['Computed bound',f(.94-h(t),5)],['True price','0.94000']])
}
if(ix===6){
 let a=D.redraw[t],X=x=>86+18*x,Y=y=>89-19*y
 grid([0,-4,-8,-12,-16],Y,86,812,0);xt([0,10,20,30,40],X,'Independent redraw rounds')
 trace(D.redraw,e=>X(e.r),e=>Y(m.log10(e.gap)),T)
 curve(x=>[X(x),Y(m.log10(7.6958725)+x*m.log10(.36))],0,40,O,[4,5],1.7)
 mark(X(t),Y(m.log10(a.gap)))
 text(475,117,'log₁₀ gap',17,T);text(475,146,'Leading term',17,O)
 stats([['Price gap',a.gap.toExponential(3)],['Required readings',t===0?15:t===1?111:120],['Acceptance',f(a.accept)],['Raw leaves','2 ^ '+t]])
}
if(ix===7){
 let e=D.levels[t],X=x=>86+241*x,Y=y=>415-144*y
 rect(X(1),67,241,348,'#483c31');grid([0,.5,1,1.5,2],Y,86,812,1)
 xt([0,.5,1,1.5,2,2.5,3],X,'Third level x')
 curve(x=>[X(x),Y(x*(3-x))],0,3,T);line([86,Y(2)],[809,Y(2)],O,2)
 mark(X(e.x),Y(2+e.margin));text(194,108,'Threshold 2',16,O)
 stats([['Actual diameter',3],['Third level',f(e.x,2)],['Product',f(2+e.margin)],['Strict excess',e.margin>0?'yes':'no']])
}
if(ix===8){
 let X=x=>86+720*x,Y=y=>420-1000*(y-.92),h=x=>.94+1.25*x*(1-x),b=t/100
 grid([.94,1,1.1,1.2,1.25],Y,86,810,2);xt([0,.25,.5,.75,1],X,'Probability of the positive parity')
 curve(x=>[X(x),Y(h(x))],0,1,T);mark(X(b),Y(h(b)))
 text(448,325,'Equal covariance throughout',18,P,'center')
 stats([['Parity bias',f(2*b-1,2)],['Shared triple × 10⁴',f(-1e4*(2*b-1)/(1331*m.sqrt(2)),3)],['Fresh triple',0],['True price',f(h(b),6)]])
}
if(ix===9){
 let a=1/7,b=4/13,A=97/80+.75*m.sqrt(3),B0=2.13+.07*m.sqrt(3),h=(x,k)=>A*5*(1-x*x)/6-(A-B0)/2*(1-(1-k*(1-x)/3)**2),x=a+(b-a)*t/100,X=u=>86+720*(u-a)/(b-a),Y=v=>423-2010*(v-1.74)
 grid([1.75,1.8,1.85,1.9],Y,86,810,2);xt([.15,.18,.21,.24,.27,.3],X,'Frame bias λ')
 for(let k of [3,4]){curve(u=>[X(u),Y(h(u,k))],a,b,k===3?O:T,[],3);dot([X(x),Y(h(x,k))],6,k===3?O:T)}
 text(185,314,'Three oppose',17,O);text(185,341,'Four oppose',17,T)
 stats([['Frame bias',t===0?'1/7 limit':t===100?'4 / 13':f(x)],['Native excess',f(h(x,3),6)],['Best excess',f(h(x,4),6)],['Saved',f(h(x,3)-h(x,4),6)]])
}
if(ix===10){
 let par=u=>{let a=0;while(u){u&=u-1;a++}return a},pair=(a,b)=>r(8).reduce((l,i)=>l^(a>>i&1?par(D.bank[i]&b)%2:0),0),V=D.lifts.map((u,i)=>u[t>>i&1]),Z=new Set(V)
 for(let a of Z)for(let b of Z)if(pair(a,b))Z.add(a^b)
 let h=D.checks.map(x=>par(t&x)%2),g=m.min(...D.good.map(x=>par(x^t)))
 if((Z.size===63)!==!!g||!!g!==h.some(Boolean))throw Error('lift disagreement')
 for(let i of r(16)){
    let x=45+93*(i%4),y=76+87*(i>>2),b=t>>i&1
    rect(x,y,86,79,b?'#9a532c':'#155955')
    text(x+12,y+22,'#'+(i+1),13,W);text(x+72,y+22,D.lifts[i][1-b],14,G,'right')
    text(x+43,y+60,V[i],27,b?O:T,'center','bold')
 }
 text(225,455,'Select a tile to flip its source',16,W,'center')
 text(465,97,'Independent parity checks',17,G)
 for(let j of r(10)){rect(465+j*35,115,30,33,h[j]?'#ae4e52':L);text(480+j*35,138,h[j],16,W,'center')}
 text(465,190,'Reachable charged grades',17,G)
 ;[...Z].forEach((v,i)=>{let x=482+i%9*37,y=220+m.floor(i/9)*33;dot([x,y],11,i>=16?P:t>>i&1?O:T)})
 text(464,457,'Blue = additional grades by hit production',15,P)
 stats([['Price for every lift','47 / 50'],['Closure size',Z.size],['Minimum seeds',Z.size===36?6:7],['Flips to avoid 63',g]])
}
