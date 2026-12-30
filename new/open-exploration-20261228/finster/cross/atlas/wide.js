// Exact signs are read from the ledgers. All graphs of continuous prices are illustrative.
function mixSlice8(x,y) {
 const i=x+.2,j=y+.2,t=Math.sqrt((1-i)/2),s=Math.sqrt((1-j)/2),q=Math.sqrt((1+i)*(1+j))/2,l=q-t*s,b=q+t*s,
 R=.2*(1-4*x)*(1-4*y),k=25/9,z=2.28,
 f=(a,b,c,e,g,h)=>a+b*(x+y)+c*(x*x+y*y)+x*y*(e+g*(x+y)+h*x*y),
 C=f(1187/1050,.32-16*z/175-71/60,.32,1.341,-10.66,331),
 H=f(317/144,.4-3*z/5-77/72,-1.64,8.872,38.44,197),
 Z=f(281/144,z,-.41,-20.118,-32.36,499),
 c=k*(.1-.23*(x+y)+.2*x*y)+.01*(x*x+y*y),
 a=t*(5/3+1.3*x),v=s*(5/3+1.3*y),
 cap=(u,t,j,m)=>Math.max(0,Math.max(0,u*t-m)**2/(1+u*u)-(1+j)/2);
 function gap(m) {
  const h=R*Math.sqrt(cap(a,s,j,m)*cap(v,t,i,m));
  const f=c+C*m+H*(m*m-.2)+Z*(m*m*m-3*m/7);
  return (k*(m+b)-R)*Math.max(0,m-l)-f+h;
 }
 const best=[l,1,...qTicks(-.82,-.49,220)].map(m=>[m,gap(m)]).sort((u,v)=>u[1]-v[1])[0];
 return {gap,l,best};
}
function qWide8(){
 main.innerHTML=head('47   /   A COMMON LAW ON BOTH SIDES','What makes a mixed law expensive?',
 'A third independent draw bounds the cost of filling a negative cap. After averaging, one radius-weighted cubic moment remains. Select two marks to see where the scalar comparison comes closest to equality.')+
 box('<h2>Two radii, one support</h2><div class=row><label>Point A '+input('w8x',28,5)+'</label><label>Point B '+input('w8y',28,19)+'</label></div><div id=w8map></div><div id=w8p></div>',
 '<h2>Angular slack on the selected pair</h2><div class=row><label>View '+select('w8view',['All cosines','Near −3/5','At the hinge'])+'</label><button id=w8d>Set D × D</button></div><div id=w8slack></div><div id=w8s></div>')+
 note('Certified on 2.41290 ≤ a ≤ 2.59305 with the full exact endpoints in Report 47. For balanced spectra a cheaper law here requires B₃ > V / 1,300. With splitting, the lower bound loses 70,664 times the mean squared maximum split. The cyan cells show the scale of the sampled slack. The proof covers the full box.')+
 '<details><summary>Browse all 118 exact Bernstein arrays</summary>'+table(['Test','Slot','Degrees','Count','Min ≥ ×10⁻¹²'],cross8.bounds.map(r=>[r.test,r.angular_index,r.nx+' × '+r.ny,r.count,r.floor_min_times_1e12]))+'</details>';
 const shift=i=>.002*(i-14),sz=i=>2/(.8-shift(i)),col=n=>'rgb('+[217-199*n,240-122*n,234-125*n].map(Math.round).join(',')+')',v=9.6;
 let grid='';
 for(let j=0;j<29;j++)for(let i=0;i<29;i++){
  const h=mixSlice8(shift(i),shift(j)).best[1];
  grid+=oRect(75+v*i,16+(28-j)*v,v+.05,v+.05,col(Math.max(0,h/.0002)**.38>1?1:Math.max(0,h/.0002)**.38),fmt(sz(i),4)+' / '+fmt(sz(j),4)+'   '+h.toExponential(2),'class="qSw" data-g8="'+(j*29+i)+'"');
 }
 grid+=line(75,16+14.5*v,353,16+14.5*v,'#fff',1.4,'4 3')+line(75+14.5*v,16,75+14.5*v,295,'#fff',1.4,'4 3');
 [0,7,14,21,28].forEach(i=>grid+=tx(75+(i+.5)*v,316,fmt(sz(i),3))+tx(66,21+(28.5-i)*v,fmt(sz(i),3),gray,'end'));
 grid+=tx(214,340,'Squared radius A',N)+tx(391,29,'B ↑',N,'start')+tx(389,81,'SAMPLED',B,'start',12)+tx(389,99,'minimum slack',N,'start');
 for(let j=0;j<5;j++)grid+=oRect(390,116+j*23,22,17,col((j*.25)**.38),'')+tx(424,129+j*23,['0','0.00005','0.00010','0.00015','≥ 0.00020'][j],gray,'start');
 grid+=tx(389,265,'Dashed lines',gray,'start')+tx(389,284,'mark a = 5/2',gray,'start');
 function draw(){
  const i=+el('w8x').value,j=+el('w8y').value,s=mixSlice8(shift(i),shift(j)),mode=+el('w8view').value;
  el('w8map').innerHTML=svg(352,grid+pt(75+14.5*v,16+14.5*v,5,N,'D')+pt(75+(i+.5)*v,16+(28.5-j)*v,7,A,'selected'));
  qPick('g8',a=>{el('w8x').value=a%29;el('w8y').value=Math.floor(a/29);draw()});
  const [a,b]=[[-1,1],[-.7,-.5],[s.l-.03,s.l+.03]][mode],U=t=>59+476*(t-a)/(b-a),Y=h=>280-44*Math.log10(1+Math.max(0,h)*1e6);
  let p='';
  for(let h of [0,.00001,.0001,.001,.01,.1,1])p+=line(59,Y(h),535,Y(h))+tx(52,Y(h)+4,h===0?'0':h===1?'1':'1e'+Math.round(Math.log10(h)),gray,'end',12);
  for(let t of qTicks(a,b,4)) p+=tx(U(t),303,fmt(t,2));
  const ticks=qTicks(a,b,1000).concat([s.l,-.6,s.best[0]].filter(t=>a<=t&&t<=b)).sort((a,b)=>a-b);
  p+=path(ticks.map(t=>[U(t),Y(s.gap(t))]),B,2.4);
  for(let t of [-.6,s.l,1])if(t>=a&&t<=b)p+=line(U(t),32,U(t),280,gray,1,'3 4')+pt(U(t),Y(s.gap(t)),5,G,fmt(s.gap(t),8))+tx(U(t),22,t==1?'Self':t<0?'Cap':'Hinge',N);
  if(a<=s.best[0]&&s.best[0]<=b)p+=pt(U(s.best[0]),Y(s.best[1]),6,A,'Sampled minimum');
  el('w8slack').innerHTML=svg(352,p+tx(282,337,'Cosine m   /   zero wedge   /   logarithmic scale',N));
  el('w8p').innerHTML=stats([['A',fmt(sz(i),6)],['B',fmt(sz(j),6)],['Hinge',fmt(s.l,5)]]);
  el('w8s').innerHTML=stats([['Sampled minimum',Math.max(0,s.best[1]).toExponential(3)],['Exact signs','49,606'],['Open cells','0']]);
 }
 el('w8d').onclick=()=>{el('w8x').value=el('w8y').value=14;draw()};
 wire('w8x w8y w8view',draw)
}

function qModes8(){
 const U=cross8.modes.signs;
 main.innerHTML=head('47   /   NATIVE SIGN ROWS','The cubic test can miss an expensive law','Keep the sixteen directions equally likely under radius weighting. Give the higher radius to one sign class, or to the product of two signs. Each direction can also receive both radii.')+
 box('<h2>Which directions share a radius?</h2><div class=row>'+select('m8mode',['One sign','Product of two signs'])+'<label>Rotate '+input('m8rot',180,0)+'</label></div><div id=m8geo></div>',
 '<h2>Actual price versus the proved lower bound</h2><div class=row><label>Correlation '+input('m8corr',100,100)+'</label><label>Amplitude '+input('m8amp',25,22)+'</label></div><div id=m8plot></div>')+
 note('At full correlation both sign modes fail the cubic test, yet the price rises. With no correlation the moment vanishes. The exact eigenvalues come from the .obl comparison rows after the specified Clifford sign encoding. The curves use the actual paired products on that star.');
 function draw(){
 const mode=+el('m8mode').value,rot=+el('m8rot').value*Math.PI/180,rho=+el('m8corr').value/100,t=+el('m8amp').value/1000,eig=mode?6/125:16/875,
 sig=U.map(u=>u[0]*(mode?u[1]:1)),xy=U.map(u=>[0,1].map(j=>[142,145][j]+40*sum(u.map((x,i)=>x*Math.cos(1.256*i+rot*(i-2)*.39+j*Math.PI/2)))));
 const sc=Math.max(1,...xy.flatMap(([x,y])=>[Math.abs(x-142)/121,Math.abs(y-145)/122]));xy.forEach(t=>{t[0]=142+(t[0]-142)/sc;t[1]=145+(t[1]-145)/sc});
 const counts={};let p='',cir='';
 U.forEach((u,i)=>{
  const [x,y]=xy[i],c=sig[i]>0?A:B;
  U.forEach((v,j)=>{
    const m=sum(u.map((z,k)=>z*v[k]));
    if(j<i&&m==-3)p+=line(x,y,...xy[j],L,1.4);
    p+=oRect(300+15*i,32+15*j,14.6,14.6,m==5?N:m==1?'#e5eeef':G,'Cosine '+m+'/5');
    for(let a of [-1,1])for(let b of [-1,1]){
      const k=[m,a,b];counts[k]=(counts[k]||0)+(1+a*rho*sig[i])*(1+b*rho*sig[j])/1024;
    }
  });
  cir+=pt(x,y,8,c,'Row '+i+' / sign '+sig[i])+oRect(300+15*i,21,14.6,7,c,'Sign class');
 });
 function energy(t){
  let f=0;
  for(let [key,w] of Object.entries(counts)){
    const [m,a,b]=key.split(',').map(Number),i=.2+a*t,j=.2+b*t,q=Math.sqrt((1+i)*(1+j))/2,h=Math.sqrt((1-i)*(1-j))/2;
    f+=w*Math.max(0,(h+m/5)**2-q*q)
  }
  return [.315+6.25*f,.94+2.25*t*t*(.02-26*eig*rho*rho)]
 }
 const actual=energy(t);
 el('m8geo').innerHTML=svg(337,p+cir+tx(142,297,'Hamming-four neighbors',N)+tx(420,297,'Gram matrix',N)+tx(131,324,'Lower mark class',B)+tx(420,324,'Higher mark class',A))+
 stats([['Low a',fmt(2/(.8+t),5)],['High a',fmt(2/(.8-t),5)],['Cubic eigenvalue',mode?'6/125':'16/875']]);
 const values=qTicks(0,.025,75).map(energy),M=Math.max(.944,...values.map(x=>x[0])),x=t=>65+465*t/.025,y=h=>277-231*(h-.938)/(M-.938);
 let z='';
 for(let j of qTicks(.938,M,4))z+=line(65,y(j),530,y(j))+tx(56,y(j)+4,fmt(j,4),gray,'end',12);
 for(let v of qTicks(0,.025,5))z+=tx(x(v),300,fmt(v,3));
 z+=line(65,y(.94),530,y(.94),N,1.3,'4 4')+line(x(t),46,x(t),277,L);
 [B,A].forEach((c,j)=>z+=path(values.map((a,h)=>[x(.025*h/75),y(a[j])]),c,2.6,j?'6 3':'')+pt(x(t),y(actual[j]),6,c,fmt(actual[j],9)));
 z+=tx(130,24,'Actual price L',B)+tx(295,24,'Cubic bound',A)+tx(461,24,'Target 0.94',N)+tx(295,325,'Mark amplitude ρ',N);
 el('m8plot').innerHTML=svg(337,z)+stats([['Price',fmt(actual[0],7)],['Bound',fmt(actual[1],7)],['Correlation',fmt(rho,2)]]);
 }
 wire('m8mode m8rot m8corr m8amp',draw)
}
function qAll8(){
 main.innerHTML=head('46   /   ALL RADII','A finite test for an unbounded range','The angle coordinate puts even arbitrarily large radii into twelve intervals. Each pair of intervals has an exact certificate. The angular conditions still matter.')+
 box('<h2>Signed harmonics and split tests</h2>'+select('h8type',['Harmonics 1, 3 and 5','Split rank under reversal'])+'<div id=h8grid></div>',
 '<h2>What each result rules out</h2>'+table(['Assumption','Exclusion'],[['All balanced, 53 cancellations','L ≥ 0.94 + A² Eν i² / 125'],['Arbitrary splitting','Effective rank ≤ 9/4'],['Reversal with split weighting','Effective rank ≤ 31/10']])+
 '<p>Each square at left indexes two intervals of the angle coordinate. Select a square to inspect its proof count. Darker color indicates more subdivisions.</p><div id=h8info></div><p>Effective rank is the squared trace divided by the trace of the square of the weighted second moment. The reversal bound uses its own weights from Report 46.</p>')+
 note('Report 48 also proves that some uniform neighborhood of either solved interval tolerates arbitrary spectral outliers. Its width is unknown. No numerical region is colored on that basis.',true);
 let sel=77;
 function draw(){
  const mode=+el('h8type').value,b=cross8.blocks[mode],mx=Math.max(...b.map(v=>v[0]));let p='';
  b.forEach((r,i)=>{
   const u=98+26*(i%12),v=10+26*(11-Math.floor(i/12)),q=r[0]/mx;
   p+=oRect(u,v,25,25,'rgb('+[205-183*q,234-110*q,230-110*q].map(Math.round)+')','Cells '+r[0],'class="qSw" data-h8="'+i+'"')+tx(u+12.5,v+17,r[0],q>.64?'white':N,'middle',12);
   if(i==sel)p+=oRect(u-1,v-1,27,27,'none','','stroke="'+A+'" stroke-width="3" pointer-events="none"')
  });
  for(let i=0;i<12;i++)p+=tx(110.5+i*26,341,i-6)+tx(84,312-i*26,i-6);
  el('h8grid').innerHTML=svg(378,p+tx(253,369,'Angle interval   /   step 0.07',N));
  el('h8info').innerHTML=stats([['Pair',[sel%12-6,Math.floor(sel/12)-6].join(' , ')],['Cells',b[sel][0]],['Unproved','0']])+table(['Whole proof','Count'],[['Unordered rectangles',78],['Closed cells',mode?281:948],['Control',mode?'31/10 rank':'1,006,200 signs']]);
  qPick('h8',i=>{sel=i;draw()})
 }
 wire('h8type',draw)
}

function qIso8(){
 main.innerHTML=head('48   /   STABILITY AND THE BUDGET','Moving probability has a fourth-power cost','Transfer mass t between nearest neighbors in the same reference law. The squared transport distance to the fixed reference grows in proportion to t. The excess price grows in proportion to t². This family proves the exponent is sharp.')+
 box('<h2>One mass transfer</h2><div class=row>'+select('i8base',['W · ten words','D · demicube'])+'<label>Amount '+input('i8mass',60,42)+'</label></div><div id=i8a></div>',
 '<h2>The same transfer in action and size</h2><p class=key8>Solid segments show attainable laws. The dashed line is the candidate support at κ = 7/172.</p><div id=i8b></div>')+
 note('Report 48 proves a uniform fourth-power lower bound near either solved spectral range or the fourteen nearly full caps under approximate stationarity. The constants are existential. Away from those regions the dashed supporting line has yet to be proved. The original budget result at T = 9/80 remains unconditional.',true)
 function draw(){
  const h=+el('i8base').value,t=+el('i8mass').value/1000,a=h?2.5:2,n=h?16:10,c=h?B:G,xx=u=>57+474*u/.06,yy=v=>286-108*v;
  let p='';
  for(let i=0;i<n;i++){
    const v=1/n+(i==0?t:i==1?-t:0),w=480/n;p+=oRect(50+w*i,88-v*455,w-5,v*455,i==0?A:i==1?B:'#a9bdc5',fmt(v,6))
  }
  p+=line(44,88-455/n,536,88-455/n,N,1,'3 4')+tx(292,111,'Atom masses   /   dashed line at uniform weight',N);
  const y=v=>yy(v/.072);
  for(let v of [0,.036,.072])p+=line(57,y(v),531,y(v))+tx(50,y(v)+4,fmt(v,3),gray,'end',12);
  const price=u=>8*a*u*u;
  for(let u of qTicks(0,.06,3))p+=tx(xx(u),308,fmt(u,2));
  p+=path(qTicks(0,.06,100).map(u=>[xx(u),y(price(u))]),c,3)+pt(xx(t),y(price(t)),7,A)+tx(292,149,'Excess L = '+(8*a)+' t²',c)+tx(292,333,'Mass moved',N);
  el('i8a').innerHTML=svg(350,p)+stats([['Transfer t',fmt(t,3)],['L',fmt(.94+price(t),6)],['Fixed-base W₂²',fmt(4*t,4)]]);
  const X=v=>70+455*(v-.10)/.09,Y=v=>282-240*(v-.009)/.005;
  let z='';
  for(let u of [.11,.13,.15,.17,.19])z+=line(X(u),42,X(u),282)+tx(X(u),304,fmt(u,2));
  for(let v of [.009,.010,.011,.012,.013,.014])z+=line(70,Y(v),525,Y(v))+tx(62,Y(v)+4,fmt(v,3),gray,'end',12);
  z+=tx(72,24,'Action S',N,'start')+tx(290,332,'Size T',N);
  z+=line(X(.1125),Y(.009),X(.1125),Y(.014),G,1.6,'3 4')+line(X(.10),Y(47/2752-.10*7/172),X(.19),Y(47/2752-.19*7/172),A,2,'7 4');
  const loc=(j,u)=>[X((j?23/128:.1125)+(j?1.25:1)*u*u),Y((j?5/512:.0125)+(j?.3125:.25)*u*u)];
  for(let j of [0,1]){
    let [x,y]=loc(j,0);
    z+=path(qTicks(0,.06,50).map(v=>loc(j,v)),j?B:G,3)+pt(x,y,6,j?B:G)+tx(x+(j?-17:16),y+(j?17:14),j?'D':'W',N)
  }
  z+=pt(...loc(h,t),7,A)+tx(279,70,'Green line   /   budget 9/80',G)+tx(292,238,'Candidate slope −7/172',A);
  el('i8b').innerHTML=svg(350,z)+stats([['Action S',fmt((h?5/512:.0125)+a*t*t/8,7)],['Size T',fmt((h?23/128:.1125)+a*t*t/2,7)]])
 }
 wire('i8mass i8base',draw)
}

function qSelect8(){
 main.innerHTML=head('49   /   THE BEAL SELECTOR','One mark distinguishes three ways to reuse a history','The same one-point law gives different two-point measurements. The first protocol uses independent draws. The other two average over a retained context, either the count or the whole history.')+
 box('<h2>One alternating four-cycle</h2><div class=row><label>Mark amplitude '+input('e8amp',25,20)+'</label><span id=e8show></span></div><div id=e8rows></div>',
 '<h2>Sharp ranges of B₃ / V</h2><p class=key8>Filled circles include the endpoint. Hollow circles mark a limit. Green shading is the sufficient region.</p><div id=e8plot></div>')+
 note('Only the independent protocol falls below the cubic threshold. Every conditional law here actually costs more than 0.94, including those outside the sufficient region. The radius marking is a mathematical test added to the F18 histories. It supplies no execution rule.',true);
 const markers=cross8.modes.signs.map(u=>(u[0]-u[2])*(u[1]-u[3])/4),r=cross8.selector.map(x=>num(x.value)),X=u=>32+492*Math.log(u/.0004)/Math.log(.05/.0004);
 let p=oRect(32,20,X(r[1])-32,260,'#e0f1ed','Sufficient region')+line(X(r[1]),18,X(r[1]),282,G,1.5,'4 4')+tx(X(r[1]),13,'1/1300',G);
 for(let u of [.0005,.001,.002,.005,.01,.02,.04])p+=line(X(u),282,X(u),290)+tx(X(u),306,String(u),gray,'middle',12);
 for(let [i,a,b,c,t] of [[0,0,0,G,'Independent counts and actors'],[1,2,3,B,'Shared count'],[2,4,5,V,'Retained history']]){
  const y=77+85*i;
  p+=tx(143,y-20,t,N,'start',15)+line(32,y,524,y,L)+line(X(r[a]),y,X(r[b]),y,c,5);
  for(let j of new Set([a,b]))p+=pt(X(r[j]),y,6,c,cross8.selector[j].value)+(cross8.selector[j].endpoint=='open'?pt(X(r[j]),y,3,'white'):'');
 }
 el('e8plot').innerHTML=svg(316,p)+table(['Protocol','Exact ratio'],[['Independent','27/49000'],['Count','[364617/200704000, 99/28000)'],['History','(242/6125, 36/875]']]);
 function draw(){
  let q='',t=+el('e8amp').value/1000;
  el('e8show').innerText=fmt(t,3);
  const pts=range(6).map(i=>i==0?[134,149]:[134+98*Math.sin((i-1)*1.257),149-98*Math.cos((i-1)*1.257)]);
  for(let i=0;i<6;i++)for(let j=0;j<i;j++)q+=line(...pts[i],...pts[j]);
  for(let [i,j,c] of [[1,2,B],[2,3,A],[3,4,B],[4,1,A]])q+=line(...pts[i],...pts[j],c,4);
  pts.forEach(([x,y],i)=>q+=pt(x,y,13,N)+tx(x,y+4,i,'white'));
  q+=tx(132,282,'Alternating character signs',N)+tx(403,23,'Five signs  /  radius mark',N);
  cross8.modes.signs.forEach((u,i)=>{
   u.forEach((z,j)=>q+=oRect(330+17*j,35+15*i,15,13,z<0?N:'#ccdce2',String(z)));
   q+=oRect(427,35+15*i,28,13,markers[i]>0?B:markers[i]<0?A:'#e3e9e9','h = '+markers[i])+tx(467,46+15*i,fmt(2/(.8-t*markers[i]),4),gray,'start',12);
  });
  el('e8rows').innerHTML=svg(319,q+tx(417,302,'Untransported rows   /   squared radius a',gray))+
  stats([['Variance V',fmt(t*t/4,7)],['All three prices ≥',fmt(Math.floor((.94+6.25*(3*t/64-t*t/16))*1e7)/1e7,7)]])+'<p class=key8>Marks take the values −ρ, 0 and +ρ relative to 1/5. The ratio at zero amplitude is displayed by continuity.</p>';
 }
 wire('e8amp',draw)
}
