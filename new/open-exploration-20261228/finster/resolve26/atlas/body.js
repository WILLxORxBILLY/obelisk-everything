const grid=(ys,Y,a=86,b=812,n=3)=>ys.forEach(y=>{line([a,Y(y)],[b,Y(y)],L);text(a-13,Y(y)+5,f(y,n),14,G,'right')})
const xt=(xs,X,lab='')=>{xs.forEach(x=>text(X(x),452,String(x),14,G,'center'));text(439,480,lab,15,W,'center')}
const trace=(rows,X,Y,col,wd=3)=>{for(let j=1;j<rows.length;j++)line([X(rows[j-1]),Y(rows[j-1])],[X(rows[j]),Y(rows[j])],col,wd)}
const mark=(x,y,col=W)=>{line([x,65],[x,428],col,1,[4,5]);dot([x,y],6,col)}
if(ix===0||ix===2){
 let a=D.path[t],b=ix===2,s=r(5).map(i=>t>>i&1?-1:1),V=[]
 function put(z,h,w,col,k=0){
   let v=z.slice();if(b){let l=z[0]+z[1]+z[2];for(let i=0;i<3;i++)v[i]+=(4*a.t*a.t*l-2*a.t*h)/(1-6*a.t*a.t)}
   let u=[0,1,2].map((j)=>v[j]+.54*v[3]*[.9,-.8,.2][j]+.57*v[4]*[-.4,-.3,1][j])
   V.push({p:tr(u,b?79:110,425,246),w,col,k})
 }
 for(let i=0;i<5;i++)for(let j of [1,-1]){
    let q=b?a[i<3?j>0?'a+':'a-':'a0']:1
    put(r(5).map(k=>i===k?j:0),1,b?3+31*m.sqrt(q):10,b?T:O,j===s[i]?1:0)
 }
 r(32).forEach(i=>{
   let z=r(5).map(j=>i>>j&1?-1:1),l=z[0]+z[1]+z[2]
   if(!b)put(z.map(k=>k*.5),0,i===t?13:6,z.reduce((x,y)=>x*y)>0?T:P,i===t?2:0)
   else if(l>0)put(z,3,2+68*m.sqrt(a[l===3?'a3':'a1']),l===3?O:P)
 })
 let zoom=m.min(b?1.12:1.45,181/m.max(...V.map(a=>m.abs(a.p[1]-246))))
 for(let a of V){a.p[0]=425+zoom*(a.p[0]-425);a.p[1]=246+zoom*(a.p[1]-246)}
 if(!b){
   let p=V.find(v=>v.k===2).p
   V.filter(v=>v.k===1).forEach(v=>line(p,v.p,W,2,[4,3]))
   for(let i=0;i<10;i+=2)line(V[i].p,V[i+1].p,'#a5754d',1)
 }else{
   for(let i=0;i<10;i++){
      let k=10
      for(let j=0;j<32;j++)if(r(3).filter(n=>j>>n&1).length<2){if((j>>(i>>1)&1)===(i&1))line(V[i].p,V[k].p,'#254857',.8);k++}
   }
   for(let i=0;i<10;i++)for(let j=i+1;j<10;j++)if((i>>1)!==(j>>1))line(V[i].p,V[j].p,'#23626a')
 }
 V.sort((a,b)=>a.p[2]-b.p[2]).forEach(p=>dot(p.p,p.w,p.col))
 if(!b){
    let z=D.reader.filter(y=>y.sensitive&&y.signBits===t)
    stats([['Signs',s.map(x=>x<0?'−':'+').join(' ')],['Reader masks',z.map(x=>x.mask).join(' · ')],['Parity',z[0].parity?'odd':'even'],['Uniform D price','47/50']])
    text(28,463,'10 axes',17,O);text(806,463,'16 + 16 signs',17,T,'right')
 }else{
    stats([['t',f(a.t,5)],['New mass',f(a.p,6)],['S',f(a.S,7)],['T',f(a.B,7)]])
    text(33,461,'t = '+f(a.t,5),16,T);text(819,461,'Formula only',16,O,'right')
 }
}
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
 r(11).forEach(i=>{let y=74+34*i;text(494,y,lab[i],15,i===t?W:G);rect(625,y-11,125*D.cells[i].length/562,11,i===t?O:L);text(803,y,String(D.cells[i].length),15,i===t?O:G,'right')})
 stats([['Selected',lab[t]],['Rectangles',M.length],['Depth',m.max(...M.map(p=>p[0].length))],['Missing area','0']])
}
if(ix===4){
 let X=x=>90+(x-.1125)*11800,Y=y=>427-(y-.0112)*267000,a=D.path[t]
 grid([.01125,.0115,.01175,.012,.01225,.0125],Y,86,812,5);xt([.1125,.125,.14,.15,.16,.17],X,'Budget T')
 trace(D.path,x=>X(x.B),x=>Y(x.S),T,4);mark(X(a.B),Y(a.S))
 let z=D.path[90];dot([X(z.B),Y(z.S)],8,O);
 line([X(.16411425765),72],[X(.16411425765),411],P,1,[4,3])
 text(666,102,'42-site test',17,P,'right');text(670,321,'Earlier rival',17,O,'right');line([676,325],[X(z.B)-8,Y(z.S)-8],O)
 stats([['t',f(a.t,5)],['S',f(a.S,8)],['T',f(a.B,8)],['Local −dS/dT',f(a.kappa,7)]])
}
if(ix===5){
 let X=x=>88+x*3600,Y=y=>427-710*y,a=D.count[t]
 grid([0,.1,.2,.3,.4,.5],Y,86,812,1);xt([0,.025,.05,.075,.1,.125,.15,.175,.2],X,'False-branch parameter ℓ')
 for(let [j,col] of [['Dn',P],['Dk',T],['required',W]])trace(D.count,x=>X(x.l),x=>Y(x[j]),col,2)
 trace(D.count,x=>X(x.l),x=>Y(3.243931*x.l*(.2-x.l)),S,3)
 curve(l=>[X(l),Y(2.7*1.2*(1-2*l)*l*(.2-l)/(1-l)**2/(1+3*l))],0,.2,O,[5,5],2)
 mark(X(a.l),Y(a.required),W);text(107,61,'Whole support',15,P);text(277,61,'Cut',15,T);text(370,61,'Sum',15,W);text(511,61,'Sharp quadratic bound',15,S)
 stats([['ℓ',f(a.l,5)],['n  ·  k',f(a.n,3)+' · '+f(a.k,3)],['Joint penalty',f(a.required,6)],['Formal saving',f(a.shortfall,7)]])
}

if(ix===6){
 let d=[[15,89,120],[16,91,120],[7,99,120]]
 for(let i=0;i<3;i++){
    let x=52+i*267
    if(i===t)rect(x-21,65,245,374,L)
    text(x+103,98,['Now','One round','Two rounds'][i],21,W,'center')
    for(let j=0;j<3;j++){
       let a=d[j][i],h=a*2;rect(x+70*j,404-h,56,h,[T,P,O][j])
       text(x+70*j+28,392-h,a,18,W,'center')
    }
 }
 text(92,473,'D tie',16,T);text(338,473,'D improvement',16,P);text(674,473,'Slope',16,O)
 stats([['Horizon',t],['Tie',d[0][t]],['Improvement',d[1][t]],['Slope',d[2][t]]])
}
if(ix===7){
 let X=x=>88+720*m.log(x*80)/m.log(80),Y=y=>428-28*y,a=t/10000,b=.053506002492505,d=68/135
 rect(X(1/80),57,X(b)-88,372,'#104941');rect(X(d),57,808-X(d),372,'#4e392a')
 grid([0,3,6,9,12],Y,86,812,0);xt([.0125,.025,.05,.1,.2,.5,1],X,'Probability that two fresh frame choices coincide')
 line([88,Y(134/15)],[808,Y(134/15)],W,2,[5,5])
 for(let i of D.entropy){let x=i.c_lower,y=i.D_lower
    if(x>=.012499&&x<=1)dot([X(x),Y(y)],2.2,({opposite:O,maximum:T})[i.family]||P)
 }
 curve(x=>[X(x),Y(11.38729680878-45.8633304888*x)],1/80,.248,P,[5,5],1.7)
 curve(x=>[X(x),Y(18*(1-x))],.325,1,O,[5,5],1.7)
 text(158,253,'Rise',21,T);text(444,253,'Either',21,W);text(733,253,'Fall',21,O)
 mark(X(a),Y(134/15))
 stats([['Collision',f(a,4)],['H₂ in bits',f(-m.log2(a),4)],['Independent',a<b?'rise':a>d?'fall':'either'],['Shared slope','−1/40']])
}
if(ix===8){
 let X=x=>85+2.06*x,Y=y=>420-54000*(y+.00195),q=x=>3*(21/2-134/15-3*(x/(57+x))**2)/1072
 grid([-.001,0,.001,.002,.003,.004],Y,86,812,3);xt([0,50,100,150,200,250,300,350],X,'Extra occurrences at a single silent grade')
 line([86,Y(0)],[810,Y(0)],W,1,[3,4]);line([86,Y(q(0))],[810,Y(q(0))],P,3);curve(x=>[X(x),Y(q(x))],0,350,T,[],4)
 text(782,112,'104  ·  parity',16,P,'right');text(508,316,'1  ·  first sign',16,T);mark(X(t),Y(q(t)))
 stats([['Extra count',t],['Bias on axis 1',f(-t/(57+t),6)],['Slope · 1',f(q(t),7)],['Slope · 104',f(q(0),7)]])
}
if(ix===9){
 let a=D.period[t-15],Y=y=>207-1.47*y
 grid([-150,-100,-50,0,50],Y,86,812,0);line([85,207],[812,207],W)
 for(let k=0;k<4;k++){
    let x=127+k*177,v=D.period.find(i=>i.h%4===k)
    if(t%4===k)rect(x-21,65,155,362,'#b1d6df17')
    for(let [j,z] of [[0,v.D-v.W],[1,v.Dtrace-v.Wtrace]]){
       let y=Y(z);rect(x+j*60,m.min(207,y),48,m.abs(y-207),j?P:T)
       text(x+j*60+24,y+(z<0?20:-9),f(z,1),14,j?P:T,'center')
    }
    text(x+55,451,'h ≡ '+k,17,t%4===k?W:G,'center')
 }
 text(110,86,'Fixed trace',17,T);text(283,86,'Mean trace',17,P);text(800,86,'W wins above zero',16,G,'right')
 stats([['Depth',t],['Fixed gap',f(a.D-a.W,4)],['Mean gap ≈',f(a.Dtrace-a.Wtrace,4)],['Expected requests',f(240*t/91,2)]])
}
if(ix===10){
 let X=x=>88+711*x,Y=y=>427-323*y,E=t/100
 function pay(x,j){
   let l=1-x,s=m.sqrt(3*l),a=m.max(x*x/(4*(3-2*x)**2),(1-s)/(1+s))
   let w=1-2*a/((1+a)*(1+m.min(1,l/x)))
   return j===0?m.max(0,l-1.2*E):l-.86*m.min(2*l/3,E*(j===1?1:w))
 }
 grid([0,.2,.4,.6,.8,1],Y,88,799,1);xt([0,.2,.4,.6,.8,1],X,'D  /  h²')
 let cols=[S,P,T]
 for(let j=0;j<3;j++)curve(x=>[X(x),Y(pay(x,j))],0,1,cols[j],j===1?[6,4]:[],3)
 line([X(.92),110],[X(.92),427],G,1,[4,4])
 for(let j of [2,1,0])dot([X(.92),Y(pay(.92,j))],4,cols[j])
 for(let j=0;j<3;j++)text(110+j*218,77,['171  ·  previous','173  ·  sharp cap','173  ·  log chord'][j],17,cols[j])
 rect(468,109,316,173,'#14394a')
 text(484,131,'Contact detail   ·   0.88 ≤ D / h² ≤ 1',15,W)
 for(let j=0;j<3;j++)curve(x=>[489+2300*(x-.88),267-pay(x,j)*1000],.88,1,cols[j],j===1?[5,3]:[],2)
 line([489,267],[765,267],G);line([581,145],[581,267],G,1,[3,4])
 for(let j of [2,1,0])dot([581,267-pay(.92,j)*1000],3,cols[j])
 stats([['E / h²',f(E,2)],['Previous',f(pay(.92,0),5)],['Sharp cap',f(pay(.92,1),5)],['Log chord',f(pay(.92,2),5)]])
}
if(ix===11){
 let X=x=>88+x*705,Y=y=>427-485*(y-.32),row=D.pencil[t]
 grid([.4,.5,.6,.7,.8,.9,1],Y,88,793,1);xt([0,.2,.4,.6,.8,1],X,'Relative cap    E / L')
 line([X(0),Y(1)],[X(2/3),Y(32/75)],T,4)
 line([X(2/3),Y(32/75)],[X(1),Y(32/75)],T,4)
 line([X(2/3),101],[X(2/3),427],G,1,[4,4])
 for(let a of D.pencil.filter((x,i)=>i%4===0))dot([X(a.cap),Y(a.payment)],3,O)
 text(138,80,'C / L',17,W);text(605,334,'32 / 75',19,T)
 text(787,121,'z = 1 suffices',16,W,'right')
 mark(X(row.cap),Y(row.payment))
 stats([['z',f(row.ratio,2)],['Relative cap',f(row.cap,6)],['C / L',f(row.payment,6)],['Actual C',f(row.true,4)]])
}
