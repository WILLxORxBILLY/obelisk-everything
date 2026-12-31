// Calculations for display. Sign, feasibility and rank certificates live beside the atlas.
const tag16=i=>+data16.forms[i][1], bits16=x=>x.toString(2).split('1').length-1,
 ink16=(x,y,t,c=N)=>tx(x,y,t,c,'middle',13), qa16=i=>data16.queries.find(r=>+r[0]===Math.abs(i)),
 chart16=(id,legend,pic,results)=>read12(id,tags12(legend)+svg(331,pic)+stats(results));
function geom16(){
 main.innerHTML=head('98   /   From a reused cubic to a physical price','Two complementary frames give one demicube direction',
 'The 32 calibrated reusable products come in 16 pairs. Fifteen elementary comparisons recover exactly the nonconstant sign characters on their geometric quotient. A declared Clifford encoding turns these into a price.')+
 box(title13('tags16','Sixteen even sign labels',0,label11('site1612','Frame index',31,6)),
 title13('amp16','Imbalance in all fifteen modes',0,label11('mix1612','Added point mass (%)',100,24)))+
 note('The left panel projects the demicube onto a circle. Edges join labels that differ in four signs. At right the law mixes uniform mass with the selected tag. Independent draws have L = .94 + 10⁄16 times the squared mode amplitudes. A reader identifies a frame only under the stated reuse promise.');
 wire('site1612 mix1612',()=>{
 let j=k12('site16'),b=j%16,f=data16.forms[j],a=k12('mix16')/100;
 let pts=range(16).map(i=>[172+139*Math.sin(Math.PI*i/8),163-139*Math.cos(Math.PI*i/8)]),s='';
 for(let focus of [false,true])pts.forEach(([x,y],i)=>pts.slice(0,i).forEach(([x1,y1],h)=>{
 if(((i===b||h===b)===focus)&&bits16(tag16(i)^tag16(h))===4)s+=line(x,y,x1,y1,focus?G:'#d9e3e3',focus?2.2:1)}));
 pts.forEach(([x,y],i)=>{let active=i===b,far=bits16(tag16(i)^tag16(b))===4;s+=pt(x,y,12,active?N:far?G:'#e1eceb')+ink16(x,y+4,i,active||far?'white':N)});
 s+=tx(435,67,'Five signs',N)+tx(435,106,range(5).map(i=>tag16(j)>>i&1?'−':'+').join(' '),G,'middle',23);
 for(let [k,v] of [['Frame',f[0]],['Partner',data16.forms[j^16][0]],['Label',b]].entries())s+=tx(364,163+36*k,v[0],gray,'start')+tx(501,163+36*k,v[1],N,'end');
 chart16('tags16',[[N,'Selected'],[G,'Cosine −3/5'],[gray,'Others 1/5']],s,[['Retained tag','4 bits'],['Full frame','5 bits'],['Law','31 means']]);
 let order=data16.queries.filter(r=>r[4]==='axis').concat(data16.queries.filter(r=>r[4]==='product')),Y=t=>152-117*t;
 s='';for(let t of [-1,-.5,0,.5,1])s+=line(48,Y(t),534,Y(t),'#d9e3e3')+tx(40,Y(t)+4,t,gray,'end',12);
 order.forEach((r,i)=>{let x=61+32*i,t=(r[5][j]==='+'?a:-a),c=i<5?G:V;s+=rect11(x-10,Math.min(152,Y(t)),20,Math.abs(t*117),c,2)+ink16(x,292,i+1)});
 s+=tx(277,318,'Character index    ·    vertical axis expected sign',N);
 chart16('amp16',[[G,'Five single signs'],[V,'Ten products']],s,[['Imbalance v',fmt(15*a*a,4)],['Price L',fmt(.94+9.375*a*a,5)],['Crossing','.94']]);
 });
}
function local16(){
 main.innerHTML=head('98   /   Sharp consistency thresholds','How many local readings force one positive law?',
 'Each column is a possible product. The fifteen displayed sign readings isolate the selected column linearly. A table can fit every fourteen settings on separate populations and still assign a negative mass to that column.')+
 box(title13('rows16','A certificate for one frame weight',0,label11('pick1612','Frame index',31,0)),
 title13('count16','How the shorter panels were excluded',0,'<small>Parity reduction of the ten-term contrast problem</small>'))+
 note('Five plane tests recover the mass of the complement pair. Ten odd tests recover the signed difference. Separate local fits need all fifteen. A single global positive Gram matrix plus local identities on at most four settings gives another exact criterion.');
 wire('pick1612',()=>{
 let j=k12('pick16'),r=data16.forms[j],asks=(r[2]+' '+r[3]).split(' ').map(Number),s=tx(46,20,'Mask',gray,'end',12)+tx(175,20,'First half',N)+tx(419,20,'Complements',N);
 asks.forEach((i,k)=>{
 let y=33+16*k+(k>=5?7:0),q=qa16(i),c=k<5?G:V;
 s+=tx(49,y+11,Math.abs(i),c,'end',11);
 range(32).forEach(h=>{s+=rect11(57+h*15,y,13.8,14,q[5][h]==='+'?c:'#e3eaeb')})});
 s+='<rect x="'+(56+15*j)+'" y="29" width="16" height="254" fill="none" stroke="'+N+'" stroke-width="2.4"/>';
 s+=tx(290,311,'Column '+j+'    ·    frame code '+r[0]+'    ·    tag '+(j%16),N);
 chart16('rows16',[[G,'Plane +'],[V,'Odd +'],[gray,'Negative sign']],s,[['Even need',5],['Odd need',10],['Amplification','15/16']]);
 s='';
 let vals=[[4,900,7,0],[6,42720,85,6],[8,2353870,3687,591]];
 for(let [x,t]of [[54,'Size'],[190,'Subsets'],[327,'Orbits'],[473,'Independent']])s+=tx(x,35,t,N);
 vals.forEach(([n,a,b,c],k)=>{let y=86+78*k;s+=rect11(22,y-25,518,56,k%2?'#e9f3f0':'#f3f6f4',6);
 for(let [x,t]of [[54,n],[190,a],[327,b],[473,c]])s+=tx(x,y+1,t.toLocaleString('en-US'),N,'middle',17);
 for(let [x,t,color]of [[190,a,A],[327,b,V],[473,c,G]])s+=rect11(x-49,y+12,98*Math.log10(t+1)/6.4,6,color,3)});
 s+=tx(280,309,'Bar length uses log₁₀ (1 + count)',N);
 chart16('count16',[[A,'Candidates'],[V,'Symmetry classes'],[G,'To extend']],s,[['Classes','3,779'],['Independent','597'],['Short fits','0']]);
 });
}
function dual16(){
 main.innerHTML=head('97   /   Joint price constraints at κ = 7/172','Ten feasible pairs, one impossible stationary profile',
 'Each pair has actual matrix populations sharing the same spectral probe. The five sectors cannot be assembled at zero excess. Every scalar distance test passes, but a two-dimensional configuration certifies a strict gap.')+
 box(title13('matrix16','Proposed residual prices',0,label11('edge1612','Edge index',9,3)),
 title13('plane16','One planar witness',0,'<small>All ten separation inequalities hold together</small>'))+
 note('The ledger uses dimensionless units. Each local pair is realized on the same ten perturbed word rays, with distinct choices of conditional laws. The planar inequality rules out every stationary positive completion above the given floors. This is a failure of assembly, not a cheaper population.');
 wire('edge1612',()=>{
 let j=k12('edge16'),ed=data16.edges,r=ed[j],s='',H=range(5).map(()=>range(5)),Y=i=>42+50*i;
 ed.forEach(([i,j,a,b,h])=>{H[i-1][i-1]=a;H[j-1][j-1]=b;H[i-1][j-1]=H[j-1][i-1]=h});
 H.forEach((h,i)=>{
 let y=Y(i);s+=ink16(91,y+28,i+1)+ink16(147+67*i,30,i+1);
 h.forEach((z,k)=>{let x=114+67*k,b=Math.min(i,k)+1===r[0]&&Math.max(i,k)+1===r[1];
 s+=rect11(x,y,65,48,b?N:z<0?'#efbdad':z>0?'#a9dcca':'#e4ebeb',4)+tx(x+32.5,y+29,z,b?'white':N,'middle',16)})});
 s+=tx(281,319,'H₀ in ledger units   ·   selected edge '+r[0]+'–'+r[1],N);
 chart16('matrix16',[[G,'Positive'],[red13,'Negative'],[N,'Selected']],s,[['H entry',r[4]],['Floor',-r[5]],['Pair minor',r[2]*r[3]-r[4]**2]]);
 let pts=[[0,0],[0,-1],[-Math.sqrt(3)/2,.5],[Math.sqrt(3)/2,.5],[Math.sqrt(3)/6,1/3]].map(([x,y])=>[282+156*x,192+156*y]);s='';
 ed.forEach(([i,k],a)=>{if(a!==j)s+=line(...pts[i-1],...pts[k-1],'#a9bfbe',1.8)});
 s+=line(...pts[r[0]-1],...pts[r[1]-1],red13,4);
 pts.forEach(([x,y],i)=>s+=pt(x,y,14,G)+tx(x,y+5,i+1,'white'));
 s+=tx(280,317,'Squared distance '+fmt(r[11],4)+'    ·    required ≥ '+fmt(r[9]+r[10],2),N);
 chart16('plane16',[[G,'Sector vector'],[red13,'Selected difference']],s,[['Required','1,105'],['Available','19,765/18'],['Shortfall','125/18']]);
 });
}

function pivot16(){
 main.innerHTML=head('99   /   Mixed supports and exact probe rows','How one more independent row changes the test',
 'Move the demicube just beyond its common radius. At each chosen atom the weighted excess row vanishes. Fourteen such rows can leave room for false savings. With fifteen distinct pivots one residual direction remains.')+
 box(title13('piv16','Remaining squared mean length H²',0,label11('marks1612','Marks minus 1',14,13)),
 title13('err16','A universal one-probe error budget',0,label11('budget1612','log₂ N minus 4',12,6)))+
 note('Left · η = 10⁻⁵¹⁴. At fifteen marks both the excess and H² are tiny and strictly positive. Their ratio is exactly one. Right · N counts priced points, including self pairs. The bounds preserve the marked row. The sign of the unrestricted minimum remains open.');
 wire('marks1612 budget1612',()=>{
 let i=k12('marks16'),j=k12('budget16'),a=data16.barrier,r=a[i],X=x=>58+(x-1)*473/14,Y=x=>274-x*250/.7;
 let s=xy13(X,Y,[1,3,5,7,9,11,13,15],[0,.2,.4,.6],'Distinct probes    ·    vertical axis H² on this support');
 s+=path(a.slice(0,14).map((v,h)=>[X(h+1),Y(+v[3])]),V,2.6);
 a.forEach((v,h)=>{s+=pt(X(h+1),Y(+v[3]),i===h?7:4,i===h?N:h===14?red13:V)});
 s+=line(528,255,484,197,red13,1.4)+tx(485,181,'E / H² = 1',red13,'end')+tx(482,201,'Final direction',N,'end');
 chart16('piv16',[[V,'First fourteen'],[red13,'Last pivot'],[N,'Chosen']],s,[['Remaining',r[1]],['E / η','≈ .67'],['E / H²',i===14?'1':Number(r[4]).toPrecision(4)+' × η']]);
 let data=data16.bounds.filter(v=>v[1]===3),q=data[j];X=x=>58+x*473/12;Y=x=>274-250*(x+4.5)/4.5;
 s=xy13(X,Y,[0,2,4,6,8,10,12],[-4,-3,-2,-1,0],'log₂ N minus 4    ·    vertical axis log₁₀ of bound');
 for(let [c,h] of [[A,5],[G,4]]){
 let pts=data.map((v,k)=>[X(k),Y(Math.log10(v[h]))]);s+=path(pts,c,2.6)+pt(...pts[j],5,c)}
 chart16('err16',[[G,'Constrained rounding'],[A,'Two-point packets']],s,[['Points',q[0]],['New',q[4].toPrecision(4)],['Previous',q[5].toPrecision(4)]]);
 });
}
function lift16(){
 main.innerHTML=head('96   /   A price isometry and an impossible split','Preserving the price can require negative mass',
 'A rank-six reflection preserves total mass and every signed pairing in the W and D price tables. The uniform law is unchanged. Its proposed elementary pieces each contain two negative entries, making every such split impossible.')+
 box(title13('q16','Singleton pieces of the uniform law',0,label11('column1612','Column minus 1',5,1)),
 title13('lift16','How much positivity can survive?',0,label11('house1612','Reflection index',50,6)))+
 note('Each column at left is a proposed output with mass 1/6. On the right a family of parity-compatible rational reflections covers a growing centered fraction of the simplex as the denominator increases. Exact positivity on every split still forces the ordinary coordinate product.');
 wire('house1612 column1612',()=>{
 let j=k12('column16'),i=k12('house16'),s='',S=[1,1,1,-1,-1,-1];
 range(6).forEach(k=>{
 s+=ink16(131,57+k*43,k+1)+ink16(171+k*46,22,k+1);
 range(6).forEach(h=>{let x=149+46*h,y=31+43*k,v=3*Number(h===k)-S[k]*S[h];
 s+=rect11(x,y,44,41,v<0?'#efb2a5':v===2?'#73c1ac':'#d6ece3',3)+ink16(x+22,y+25,v)})});
 s+='<rect x="'+(147+46*j)+'" y="29" width="48" height="260" fill="none" stroke="'+N+'" stroke-width="2"/>'+tx(280,316,'Proposed masses in units of 1/18',N);
 chart16('q16',[[G,'Positive'],[red13,'Negative'],[N,'Selected column']],s,[['Sum','1/6'],['Negative part','1/9'],['Feasible','No']]);
 let X=t=>58+473*t/4.1,Y=t=>274-250*t,D=data16.exposure,q=D[i];
 s=xy13(X,Y,[0,1,2,3,4],[0,.25,.5,.75,1],'log₁₀ denominator    ·    vertical axis centered fraction');
 let pts=D.map(q=>[X(Math.log10(q[1])),Y(q[3])]);s+=path(pts,G,2.6)+pt(...pts[i],6,N)+tx(288,207,'Every finite denominator leaves a gap',gray);
 chart16('lift16',[[G,'Achieved centered fraction'],[N,'Selected map']],s,[['m',q[0]],['Denominator',q[1]],['Fraction',fmt(q[3],4)]]);
 });
}
function law16(){
 main.innerHTML=head('95   /   Six products at rank five','Every pair of means can pass while three fail',
 'Each elementary event in this experiment names two of six possible products. Its proposed mean is their total weight. A negative weight can be hidden from all two-event tests. A three-event triangle exposes it.')+
 box(title13('law16','The fifteen two-label events',0,label11('loss1612','Negative weight (%)',25,20)),
 title13('repair16','Least change needed for a probability',0,'<small>Maximum error over the fifteen event means</small>'))+
 note('The red vertex has signed mass −α. All others carry (1+α)/5. Moving it to zero and sharing the correction equally among its five neighbors restores positivity with sharp error 4α/5. The six-W encoding of the corrected law costs 87/50.');
 wire('loss1612',()=>{
 let a=k12('loss16')/100,p=(1+a)/5,pts=range(6).map(i=>[240+147*Math.sin(Math.PI*i/3),162-132*Math.cos(Math.PI*i/3)]),s='';
 pts.forEach(([x,y],i)=>pts.slice(0,i).forEach(([u,v],j)=>s+=line(x,y,u,v,j?G:red13,j?1.8:2.8)));
 pts.forEach(([x,y],i)=>s+=pt(x,y,22,i?G:red13)+tx(x,y+4,fmt(i?p:-a,2),'white','middle',13));
 s+=tx(432,122,'Triangle',N)+tx(432,147,'q₀₁ + q₀₂ − q₁₂',N)+tx(432,177,fmt(-2*a,3),a>0?red13:G,'middle',21);
 chart16('law16',[[G,'Ordinary pair'],[red13,'Touches first label']],s,[['Smaller mean',fmt(p-a,3)],['Larger mean',fmt(2*p,3)],['Global law',a?'No':'Yes']]);
 let X=x=>58+473*x/.25,Y=y=>274-250*y/.26;
 s=xy13(X,Y,[0,.05,.1,.15,.2,.25],[0,.05,.1,.15,.2,.25],'Negative weight α    ·    vertical axis worst event error')+line(X(0),Y(0),X(.25),Y(.2),G,3)+pt(X(a),Y(.8*a),6,N);
 s+=tx(317,92,'Exact distance = 4α / 5',G);
 chart16('repair16',[[G,'Achievable minimum'],[N,'Chosen signed law']],s,[['Input α',fmt(a,2)],['Correction',fmt(.8*a,3)],['Legal price','1.74']]);
 });
}

function cover16(){
 main.innerHTML=head('100   /   One shared panel for the entire support','What can a finite set of probe rows determine?',
 'Maximizing a Gram determinant gives one set of probes that controls all supported pairs. The left example tests the sharp factor for general positive Gram matrices. The right plot uses the full Finster support estimates.')+
 box(title13('sharp16','An omitted row in eight dimensions',0,label11('rank1612','Leading rank minus 1',6,3)),
 title13('protect16','Uniform error on a minimizing support',0,label11('scale1612','log₂ h minus 4',60,12)))+
 note('Left · A Walsh projection with leading eigenvalue 16. Any seven probes leave the same squared residual. Right · Axis values are logarithms of exact rational bounds from Report 100. The very large support budget includes priced atoms only. Additional probes number about one quarter as many. These bounds do not certify the sign of the minimum.');
 wire('rank1612 scale1612',()=>{
 let r=k12('rank16')+1,j=k12('scale16'),s='',a=data16.rates;
 for(let i=0;i<8;i++)for(let k=0;k<8;k++){
  let g=range(r).reduce((b,t)=>b+((bits16(t&(i^k))%2)?-15:15),i===k?8:0);
  let x=98+45*k,y=14+34*i,c=i===7||k===7?N:g>0?'#a9dcca':g<0?'#efbdad':'#e4ebeb';
  s+=rect11(x,y,43,32,c,3)+tx(x+21.5,y+22,g,c===N?'white':N,'middle',14);
 }
 s+=tx(278,317,'8 × Gram entries    ·    last row omitted',N);
 chart16('sharp16',[[G,'Positive'],[red13,'Negative'],[N,'Omitted']],s,[['Rank r',r],['Residual',fmt(8/(8-r+r/16),4)],['Upper limit',fmt(8/(8-r),4)]]);
 let X=x=>58+473*(x-4)/60,Y=y=>23-246*y/1700;
 s=xy13(X,Y,[4,16,28,40,52,64],[-1600,-1200,-800,-400,0],'log₂ h    ·    vertical axis log₁₀ of error bound');
 s+=line(X(j+4),23,X(j+4),269,'#aec3c2',1.25);
 for(let [c,u] of [[G,1],[V,2],[A,3]])s+=path(a.map((v,h)=>[X(h+4),Y(v[u])]),c,2.5)+pt(X(j+4),Y(a[j][u]),6,c);
 chart16('protect16',[[G,'Every pair'],[V,'Every row'],[A,'Excess']],s,[['log₁₀ N',fmt(a[j][0],2)],['log₁₀ row',fmt(a[j][2],2)],['log₁₀ excess',fmt(a[j][3],2)]]);
 });
}
