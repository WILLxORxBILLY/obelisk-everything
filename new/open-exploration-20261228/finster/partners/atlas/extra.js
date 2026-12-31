// Figures use rounded coordinates. The source ledgers are rational.
const graph19=(v,X,Y,n,c)=>series17(v,u=>X(u[0]),u=>Y(u[1]),c)+point17(X(v[n][0]),Y(v[n][1]),c);
function pivot19(){
 plate18(113,'A stopping test','The sixteenth pivot vanishes at both models',
 'Gram elimination measures how much each site adds outside the span already tested. A surviving large counterexample needs a strictly positive sixteenth pivot. Its permitted error shrinks with that pivot.',
 ['gram19','Successive squared lengths',slider17('pick19','Pivot index minus one',15,9)],
 ['order19','Allowed error ÷ squared pivot',slider17('size19','Priced sites above 16',64,9)],
 'Left • exact uniform model tables in compact units. Right • proved allowances for the actual kernel. The sharper bound uses the deletion proof in Report 117. Sixteen additional marks are permitted. No level has been proved to pass globally.');
 wire('pick1912 size1912',()=>{
 let X=x=>x18((x-1)/15),Y=y18,j=k12('pick19'),s=dots17(X,Y,[1,4,7,10,13,16],[0,.2,.4,.6,.8,1],'Pivot','squared length');
 for(let [n,c] of [[10,V],[16,G]]){
 let a=data19.piv.filter(v=>v[0]===n);
 s+=series17(a,v=>X(v[1]),v=>Y(v[2]),c)+a.map(v=>pt(X(v[1]),Y(v[2]),3.5,c)).join('');
 if(j<n)s+=point17(X(j+1),Y(a[j][2]),c);
 }
 chart16('gram19',[[V,'W · 10'],[G,'D · 16']],s,[['Pivot',j+1],['W',j<10?fmt(data19.piv[j][2],4):'—'],['D',fmt(data19.piv[10+j][2],4)]]);
 X=x=>x18((x-16)/64);j=k12('size19');
 s=dots17(X,Y,[16,32,48,64,80],[0,.2,.4,.6,.8,1],'Priced sites','relative error');
 for(let [f,c] of [[v=>v[1],V],[v=>1/(v[0]-15),G]])s+=graph19(data19.cost.slice(0,65).map(v=>[v[0],f(v)]),X,Y,j,c);
 chart16('order19',[[V,'Initial rounding'],[G,'Sharp abstract bound']],s,[['Priced',16+j],['With marks',32+j],['Sharp',fmt(1/(1+j),4)]]);
 });
}
function budget19(){
 plate18(114,'Removing one partner','Each omitted partner consumes part of one budget',
 'A conditional inverse column must meet all deletion tests together. Its vector sum lies inside a disk with radius W. These exact demicube controls use a deliberately raised threshold.',
 ['disk19','Resultant in units of W',slider17('tail19','Eliminated sites',13,6)],
 ['slack19','Unused squared budget',slider17('shift19','Threshold increment index minus one',15,10)],
 'The horizontal component is ((t−1)x−b)/W and the vertical component is t√(xb)/W. The disk is a necessary constraint. At the final shift each individual deletion and the sum are tight. The original target is 0.94. None of these controls defeats it.');
 wire('tail1912 shift1912',()=>{
 let m=k12('tail19'),j=k12('shift19'),a=data19.cavity.filter(v=>v[1]===m),v=a[j],z=r=>[274+129*((r[2]-1)*r[5]-r[6])/r[7],161-129*r[2]*Math.sqrt(r[5]*r[6])/r[7]];
 let s='<circle cx="274" cy="161" r="129" fill="#e8f4f0" stroke="#50958b" stroke-width="2"/>'+line(124,161,424,161,'#b5cace',1)+line(274,14,274,304,'#b5cace',1);
 s+=a.map(r=>pt(...z(r),4,V)).join('')+line(274,161,...z(v),N,2)+point17(...z(v),G)+tx(274,320,'Normalized budget  ·  radius 1',N);
 chart16('disk19',[[V,'16 shifts'],[G,'Selected']],s,[['Tail t',v[2]],['Self mass b',fmt(v[6],4)],['x',fmt(v[5],5)]]);
 let X=x=>x18((x-1)/15),Y=y18;
 s=dots17(X,Y,[1,4,7,10,13,16],[0,.25,.5,.75,1],'Shift × 384','slack');
 for(let i=0;i<14;i++)s+=series17(data19.cavity.filter(r=>r[1]===i),r=>X(r[0]),r=>Y(r[8]),'#e2dfe8');
 s+=graph19(a.map(r=>[r[0],r[8]]),X,Y,j,G);
 chart16('slack19',[[G,'Selected panel'],['#bab3c9','Other panels']],s,[['Target',fmt(v[3],5)],['W',fmt(v[7],4)],['Slack',fmt(v[8],5)]]);
 });
}
function swap19(){
 plate18(115,'Exchange and signatures','A signed negative direction can fail the weight test',
 'The exact signature test below moves one of the ten axes. Positive score admits a cheaper independent law at the selected target. The synthetic triangles show why signed directions alone can mislead.',
 ['shifts19','One moving W site',slider17('price19','Target index · starts at 0.93',3,1)],
 ['tri19','Same determinant, different signs',slider17('delta19','0.60 or 0.55 edge magnitude',1,0)],
 'Left • w = (1 + 0.8r²)/(1 + r²). Curves plot the rescaled Schur score f(r) on a partial interval. The signature calculation covers the full deformation. Right • blue edges are negative and orange edges positive. Flipping one vertex preserves the determinant but removes all negative nonnegative-weight trials.');
 wire('price1912 delta1912',()=>{
 let k=k12('price19'),a=data19.exchange,X=x=>x18(x/.35),Y=y=>y18((y+4)/8),s=dots17(X,Y,[0,.07,.14,.21,.28,.35],[-4,-2,0,2,4],'Parameter r','score f');
 s+=line(X(0),Y(0),X(.35),Y(0),N,1.3,'4 4');
 const val=(r,x)=>r.slice(1,6).reduceRight((t,v)=>t*x*x+v,0);
 for(let c of [0,1,2,3].filter(c=>c!==k).concat(k))s+=series17(range(71),i=>X(i/200),i=>Y(val(a[c],i/200)),c===k?G:'#bbb6cd')+pt(X(0),Y(a[c][1]),4,c===k?G:V);
 chart16('shifts19',[[G,'Selected'],[V,'Other thresholds']],s,[['Target',fmt(a[k][0],2)],['Signature sum',a[k][6]+a[k][7]],['Strict defeat',a[k][8]?'Yes':'No']]);
 let w=k12('delta19')?.55:.60;s='';
 for(let i of [0,1]){
 let x=145+268*i,p=[[x,44],[x-94,201],[x+94,201]];
 for(let k=0;k<3;k++)s+=line(...p[k],...p[(k+1)%3],i&&k!==1?A:'#4177ae',4);
 p.forEach(z=>s+=pt(...z,11,N));s+=tx(x,247,i?'One sign reversed':'All three negative',N)+tx(x,279,i?'No iid win':'Uniform iid win',i?V:G);
 }
 chart16('tri19',[['#4177ae','Negative'],[A,'Positive']],s,[['Magnitude',w],['−det',fmt((2*w-1)*(1+w)**2,5)],['Left uniform',fmt((1-2*w)/3,5)]]);
 });
}
function cost19(){
 plate18(116,'Exterior cube','Unequal reciprocal spectra have a measurable price',
 'The third coefficient of the actual product polynomial gives a signed mismatch B. Its absolute value forces payment above the determinant floor. Two families of physical pairs pin the two constants separately.',
 ['margin19','Sharpness at positive determinant',slider17('split19','Example index · closer to the floor',7,3)],
 ['mesh19','Exact coefficient certificates',slider17('region19','Chart index',3,1)],
 'Left • divide by g√F to compare the observed ratio 2 with 2 + 125F/(24√6g). The singular control X = diag(4,4,−4,0) instead saturates the second constant. Right • diagram of the four nonnegative charts for x and y. In each chart two independent readers check all 343 coefficient positions.');
 wire('split1912 region1912',()=>{
 let a=data19.physical.slice(0,8),j=k12('split19'),X=x=>x18(x/7),Y=y=>y18((y-1.94)/.38);
 let s=dots17(X,Y,[0,1,2,3,4,5,6,7],[2,2.1,2.2,2.3],'Example','normalized mismatch');
 for(let [f,c] of [[r=>Math.abs(r[2])/r[1]/Math.sqrt(r[3]),V],[r=>2+125*r[3]/(24*Math.sqrt(6)*r[1]),G]])s+=graph19(a.map((v,i)=>[i,f(v)]),X,Y,j,c);
 chart16('margin19',[[G,'Upper bound'],[V,'Actual pair']],s,[['Example',j],['g',fmt(a[j][1],4)],['F',fmt(a[j][3],6)]]);
 X=x=>x18(x/4);Y=y=>y18(y/6);let k=k12('region19'),p=[184,187,83,83];
 let polys=[[[0,0],[4,0],[4,.5],[0,.5]],[[0,.5],[4,.5],[4,2],[0,2]],[[0,2],[4,6],[0,6]],[[0,2],[4,2],[4,6]]];
 s=polys.map((vs,i)=>'<polygon points="'+vs.map(([x,y])=>[X(x),Y(y)].join(',')).join(' ')+'" fill="'+(k===i?'#a0d8c8':'#e4e3ee')+'" stroke="white" stroke-width="2"/>').join('');
 s+=dots17(X,Y,[0,1,2,3,4],[0,1,2,3,4,5,6],'Slack x','slack y');
 [[2,.25],[2,1.25],[1,4.4],[3,3.2]].forEach(([x,y],i)=>s+=tx(X(x),Y(y)+5,'Chart '+i,N,'middle',14));
 chart16('mesh19',[[G,'Selected chart'],[V,'Other charts']],s,[['Positive',p[k]],['Zero',343-p[k]],['Negative',0]]);
 });
}
function compress19(){
 plate18(117,'One signed plane','A smaller tail for arbitrary splitting',
 'Holding symmetric-square coordinates fixed allows free motion in the spectral magnitudes inside the estimate. Only one rank-two sign plane pays for the angular mesh, improving the error exponent to 5/4.',
 ['ratio19','Remainder per squared distance',slider17('eff19','Example index',6,2)],
 ['count19','Sufficient priced population',slider17('tol19','Tolerance index',11,4)],
 'Left • actual pairs approach 5.44, the sharp upper coefficient. The second family is a separate split control. Right • logarithmic coordinates compare sufficient bounds for compact savings with a marked row. The envelope takes the smaller. These are search sizes, never estimated optimizer sizes.');
 wire('eff1912 tol1912',()=>{
 let j=k12('eff19'),X=x=>x18(x/6),Y=y=>y18((y+.5)/6.5),a=data19.controls,s=dots17(X,Y,[0,1,2,3,4,5,6],[0,1,2,3,4,5,6],'Example','ratio');
 s+=line(X(0),Y(5.44),X(6),Y(5.44),N,1.4,'4 4');
 for(let i=0;i<2;i++)s+=graph19(a.slice(7*i,7*i+7).map((r,t)=>[t,r[6]]),X,Y,j,i?V:G);
 chart16('ratio19',[[G,'Sharp family'],[V,'Split control']],s,[['h',a[j][2]],['Ratio',fmt(a[j][6],5)],['Limit',5.44]]);
 j=k12('tol19');a=data19.saving;X=x=>x18(x/60);Y=y=>y18(y/62);
 s=dots17(X,Y,[0,10,20,30,40,50,60],[0,10,20,30,40,50,60],'−log₁₀ saving','log₁₀ count');
 for(let i=1;i<3;i++)s+=graph19(a.map(r=>[-Math.log10(r[0]),Math.log10(r[i])]),X,Y,j,i===1?V:G);
 chart16('count19',[[V,'Initial marked test'],[G,'New rate']],s,[['Saving',a[j][0].toExponential(0)],['Smaller',a[j][3].toExponential(2)],['Report',a[j][1]<a[j][2]?94:117]]);
 });
}
function tag19(){
 plate18(118,'One active name','The smallest worst cell has the largest conditional price',
 'All 96 linear releases keep the four-slide sign fair and recover the six taps with the private tag. A shared release changes the price. The fresh experiment always draws two phases independently.',
 ['planes19','Public masks and conditional price',slider17('record19','Plane index by worst cell size',95,4)],
 ['bits19','Actual tag distribution · 512 phases',slider17('sign19','Parity mask minus one',14,8)],
 'Each circle on the left groups eight or more recovering planes. The private tag is mapped explicitly to the demicube. Mask 9 on that tag gives the four-slide sign. Its exact balance leaves other comparisons free to change. The two panels use a supplied geometric valuation of the tap record.');
 wire('record1912 sign1912',()=>{
 let a=data19.masks.slice().sort((x,y)=>x[4]-y[4]),j=k12('record19'),v=a[j],X=x=>x18((x-124)/90),Y=y=>y18((y-.92)/.34);
 let s=dots17(X,Y,[130,150,170,190,210],[.95,1,1.1,1.2,1.25],'Worst cell size','price L');
 s+=line(X(124),Y(v[5]),X(214),Y(v[5]),V,2,'6 4');
 for(let w of [...new Set(a.map(r=>r[4]))]){
 let rows=a.filter(t=>t[4]===w);
 s+=pt(X(w),Y(rows[0][6]),Math.sqrt(rows.length)*1.55,w===v[4]?G:'#acbed2');
 }
 s+=point17(X(v[4]),Y(v[6]),G)+tx(X(172),Y(v[5])-10,'Fresh  '+fmt(v[5],5),V);
 chart16('planes19',[[G,'Selected'],[V,'Fresh iid']],s,[['Masks',v[0]+' , '+v[1]],['Largest cell',v[4]],['Shared',fmt(v[6],6)]]);
 let m=k12('sign19')+1,counts=[28,36,33,31,35,29,32,32,36,28,31,33,29,35,32,32],plus=0;
 X=x=>x18((x+.5)/16);Y=y=>y18(y/40);s=dots17(X,Y,[0,3,6,9,12,15],[0,10,20,30,40],'Private tag','count');
 counts.forEach((u,i)=>{let on=(i&m).toString(2).split('1').length%2===1;if(on)plus+=u;
 s+='<rect x="'+(X(i)-10)+'" y="'+Y(u)+'" width="20" height="'+(Y(0)-Y(u))+'" fill="'+(on?G:V)+'"/>'+tx(X(i),Y(u)-7,u,N,'middle',13)});
 chart16('bits19',[[G,'Positive'],[V,'Negative']],s,[['Mask',m],['Positive',plus],['Signed sum',2*plus-512]]);
 });
}
