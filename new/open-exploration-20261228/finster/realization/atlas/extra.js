// The plots read rounded ledgers. Equality and signs use the proofs.
const row13=s=>'<div class=row>'+s+'</div>', title13=(k,t,u,r)=>'<h2>'+t+'</h2>'+row13(r)+slot12(k),
 xy13=(X,Y,xs,ys,lab)=>xs.map(a=>line(X(a),24,X(a),274,'#e2e9e8')+tx(X(a),295,a)).join('')+ys.map(a=>line(58,Y(a),531,Y(a),'#d8e3e4')+tx(48,Y(a)+5,a,gray,'end',13)).join('')+tx(295,322,lab,N),
 note13=(s)=>note(s,true), red13='#bb4537';
function bias13(){
 main.innerHTML=head('81   /   Sharp bound under conditional sign control','All angles and radii, with up to three-to-one sign odds',
 'Fix a radius and an unoriented plane. If each sign has at least 25% probability, independent draws cost at least .94. Only W attains it. The proof uses a weaker joint requirement on the signed cosine.')+
 box(title13('weights13','How two orientations combine',0,label11('first1312','First + (%)',100,75)+label11('second1312','Second + (%)',100,30)),
 title13('cube13','Inside the exact certificate',0,pick12('side13',['Bias −¼ · 379 leaves','Bias +¼ · 880 leaves'],1)+label11('slice1312','Second inverse radius',100,71)))+
 note('The right panel slices the full proof cube. Each rectangle is an accepted leaf. Color identifies the two hinge branches used in its proof. The unrestricted crossing remains open for more polarized laws and general spectral splitting.');
 wire('first1312 second1312 side1312 slice1312',()=>{
 let p=k12('first13')/100,q=k12('second13')/100,z=(2*p-1)*(2*q-1),s='',a=p*310,b=q*218;
 for(let [x,y,w,h,f,l] of [[0,0,a,b,G,'++'],[a,0,310-a,b,V,'−+'],[0,b,a,218-b,V,'+−'],[a,b,310-a,218-b,G,'−−']]){
 s+=rect11(62+x,42+y,w,h,f);if(w>38&&h>40)s+=tx(62+x+w/2,47+y+h/2,l,'white','middle',17);
 }
 s+=line(62+a,42,62+a,260,'white',2)+line(62,42+b,372,42+b,'white',2)+tx(214,27,'First draw   ·   '+Math.round(100*p)+'% positive',N)+tx(214,285,'Second draw   ·   '+Math.round(100*q)+'% positive',N);
 s+=rect11(439,42,34,218,L)+rect11(439,151-109/4,34,109/2,G)+line(432,151-z*109,480,151-z*109,N,4)+tx(456,27,'Bias',N)+tx(494,48,'+1')+tx(491,156,'0')+tx(494,264,'−1');
 read12('weights13',tags12([[G,'Same sign'],[V,'Opposite signs']])+svg(299,s)+stats([['Equal signs',fmt((1+z)/2,3)],['Product bias',fmt(z,3)],['Local test',Math.abs(z)<.2500000001?'Pass':'Outside']]));
 let j=k12('side13'),slice=k12('slice13')/100,count=0;
 s='';
 for(let [root,k,addr,loc] of data13.cells){
 if(j!=root)continue;
 let u=[0,0,0],w=[1,1,1];
 for(let bit of addr){let sizes=[2*w[0],2*w[1],w[2]],l=sizes.indexOf(Math.max(...sizes));w[l]/=2;u[l]+=(+bit)*w[l]}
 if(slice<u[1]||(slice>=u[1]+w[1]&&u[1]+w[1]<1))continue;
 count++;
 s+='<rect x="'+(65+441*u[0])+'" y="'+(16+218*(1-u[2]-w[2]))+'" width="'+441*w[0]+'" height="'+218*w[2]+'" fill="'+(loc?A:k?V:G)+'" stroke="white" stroke-width=".65"><title>Dyadic address '+addr+'</title></rect>';
 }
 for(let t of [0,.25,.5,.75,1])s+=tx(65+441*t,255,t)+tx(56,21+218*(1-t),t,gray,'end');
 s+=tx(284,284,'First inverse radius   ×   absolute cosine',N);
 read12('cube13',tags12([[G,'Branches 0–1'],[V,'Branches 1–2'],[A,'Local curvature']])+svg(299,s)+stats([['Slice y',fmt(slice,2)],['Leaves shown',count],['Full proof','1,259']]));
 });
}
function gaps13(){
 main.innerHTML=head('79   /   Balanced spectra with arbitrary sign bias','Where a correlated radius can still matter',
 'A separate proof permits every orientation bias and arbitrary wedges on the green sectors. It certifies all pairs of radii there. The map shows the scalar comparison at equal radii and zero wedge.')+
 box(title13('heat13','Cosine × inverse squared radius',0,label11('inv1312','Radius row',20,8)),
 title13('row13','A section through the hinge',0,label11('angle1312','Cosine column',200,27)))+
 note13('A negative cell defeats this pointwise comparison only. A positive sample outside the certified sectors proves no neighborhood. W and D are the only equality populations under the sector hypothesis.');
 wire('inv1312 angle1312',()=>{
 let a=k12('inv13'),j=k12('angle13'),h=data13.cost,X=m=>60+(m+1)*235,U=i=>X((i-100)/100),Y=i=>253-i*11,s='';
 h.forEach((v,k)=>{let i=Math.floor(k/201),l=k%201; s+='<rect x="'+(U(l)-1.2)+'" y="'+(Y(i)-5.5)+'" width="2.55" height="11.25" fill="'+(v>=0?B:red13)+'" opacity="'+(.11+.89*Math.min(1,Math.sqrt(Math.abs(v)/(v<0?.018:.21))))+'"/>'});
 for(let i of [0,5,10,15,20])s+=tx(50,Y(i)+5,i/20,N,'end');
 for(let m of [-1,-.6,0,.2,.9])s+=tx(X(m),280,m);
 for(let [l,r] of [[-1,-1],[-.6,.2],[.9,1]])s+=line(X(l)-1,12,X(r)+1,12,G,7)+pt(X(-1),12,4,G);
 s+=line(60,Y(a),530,Y(a),N,1.8)+pt(U(j),Y(a),6,N)+tx(300,312,'Cosine    ·    s = 0 denotes a radial limit',N);
 read12('heat13',tags12([[G,'Certified sectors'],[B,'Positive sample'],[red13,'Negative sample']])+svg(331,s)+stats([['Row s',fmt(a/20,2)],['Cosine',fmt((j-100)/100,2)],['Exact cells','12,302']]));
 let r=h.slice(201*a,201*(a+1)),Y2=v=>270-v*1050;
 s=xy13(X,Y2,[-1,-.6,0,.2,.9],[-.02,0,.05,.1,.15,.2],'Cosine    ·    scaled slack, clipped above 0.22');
 s+=line(60,270,530,270,N,1.6);
 for(let i=0;i<200;i++)s+=line(U(i),Y2(Math.min(.22,r[i])),U(i+1),Y2(Math.min(.22,r[i+1])),r[i]<0?red13:B,2.8);
 let m=r.indexOf(Math.min(...r));s+=pt(U(j),Y2(Math.min(r[j],.22)),6,N)+pt(U(m),Y2(r[m]),5,A);
 read12('row13',tags12([[N,'Selected sample'],[A,'Lowest row sample']])+svg(331,s)+stats([['Slack',fmt(r[j],5)],['Lowest',fmt(r[m],5)],['At cosine',fmt((m-100)/100,2)]]));
 });
}
function split13(){
 main.innerHTML=head('78   /   Actual mixed populations','Eleven independent directions of positive cost',
 'Split one W atom into two equal masses. Reverse the order of its positive eigenvalues between them. The pure action matrix now has eleven positive eigenvalues. The proof groups both new atoms on their shared sign plane.')+
 box(title13('eig13','The two replacement spectra',0,label11('pair1312','Splitting p',39,24)),
 '<h2>Price of the realized law</h2>'+tags12([[B,'Directed enclosures'],[G,'W and D target']])+slot12('law13'))+
 note('The packet theorem permits infinitely many shapes in up to ten groups, with arbitrary splitting at fixed radius and fixed positive plane within each group. It also permits limited radial variance. The price curve is a specific eleven-atom example.');
 wire('pair1312',()=>{
 let k=k12('pair13'),[p,a,b,l]=data13.exact[k],s='',X=u=>158+116*u;
 for(let i of range(2)){
 let d=i?-p:p,y=i*143+21;
 s+=tx(8,y+15,i?'Atom B':'Atom A',N,'start');
 [1+Math.SQRT2+d,1+Math.SQRT2-d,1-Math.SQRT2,1-Math.SQRT2].forEach((v,j)=>{let u=y+j*25;
 s+=rect11(X(Math.min(0,v)),u,116*Math.abs(v),18,j<2?(j?G:B):V,3)+tx(X(Math.max(0,v))+9,u+14,fmt(v,3),N,'start')});
 }
 s+=line(X(0),10,X(0),274,N)+tx(282,306,'Eigenvalues at trace four   ·   each new mass is 1/20',N);
 read12('eig13',svg(326,s)+stats([['Splitting',fmt(p,2)],['Planes',10],['Positive index',11]]));
 let F=x=>60+1170*x,Y=t=>273-(t-.94)*7050;
 s=xy13(F,Y,[0,.1,.2,.3,.4],[.94,.95,.96,.97],'Positive splitting p    ·    normalized action L')+line(60,273,528,273,G,3)+path([[F(0),273],...data13.exact.map(r=>[F(r[0]),Y(r[3])])],B,2)+data13.exact.map(r=>pt(F(r[0]),Y(r[3]),3,B)).join('')+pt(F(p),Y(l),6,N);
 read12('law13',svg(326,s)+stats([['64 S',fmt(a,5)],['16 T',fmt(b,5)],['L',fmt(l,6)]]));
 });
}
function order13(){
 main.innerHTML=head('75   /   What finite disjoint tests miss','There is a false saving at every finite depth',
 'Draw independent axis labels and exchangeable fair signs. Two slots can be negatively correlated while all disjoint invariant readings factor. The two sharp upper limits below apply to this sign family.')+
 box(title13('order13','Apparent saving on distinct slots',0,label11('n1312','Depth',60,8)),
 '<h2>Probabilities at the stronger limit</h2>'+tags12([[V,'Exchangeable sign law'],[gray,'Independent signs']])+slot12('masses13'))+
 note13('Every positive saving here violates the pair PSD test. This explains a limitation of disjoint tests alone. The seventh-slot obstruction in Report 68 uses a different false law that passes pair PSD.');
 wire('n1312',()=>{
 let [n,l,u,r,hi,t]=data13.sign[k12('n13')],X=v=>60+(v-4)*7.8,Y=v=>20-79*(Math.log10(v)+.8);
 let s=xy13(X,Y,[4,16,32,48,64],[.1,.01,.001],'Number of slots   ·   log scale on the vertical axis');
 for(let [i,c]of [[3,B],[5,V]])s+=path(data13.sign.map(d=>[X(d[0]),Y(.8*d[i])]),c,2.7)+pt(X(n),Y(.8*(i==3?r:t)),6,c);
 read12('order13',tags12([[B,'Two pairs only'],[V,'All disjoint groups']])+svg(332,s)+stats([['Depth',n],['Two pairs',fmt(.8*r,6)],['All groups',fmt(.8*t,6)]]));
 let m=2**(-n),v=range(n+1).map(i=>{let w=m;m*=((n-i)/(i+1));return [w,w*Math.pow(1+t,n/2)*Math.max(0,Math.cos((2*i-n)*Math.PI/(2*n)))]});
 let width=462/(n+1),h=235/Math.max(...v.map(d=>d[1]));s=line(52,270,522,270,N);
 v.forEach(([a,b],i)=>{let x=56+width*i;
 s+=rect11(x,270-h*b,.86*width,b*h,V,2)+line(x,270-h*a,x+width*.86,270-h*a,gray,3);
 if(i==0||i==n||i==Math.floor(n/2))s+=tx(x+.43*width,296,i)});
 read12('masses13',svg(332,s+tx(280,322,'Number of positive signs',N))+stats([['Mean sign product',fmt(-t,6)],['Cosine mean',fmt(-t/5,6)],['PSD test','Fails']]));
 });
}
function probes13(){
 main.innerHTML=head('77   /   Authenticated count experiments','Eleven paired controls identify a retained star',
 'One-actor counts restrict a hidden law to 168 rows. With the full target means, eleven extra disjoint settings force a retained star. Ten fixed settings in this dictionary cannot. Explore the possible component rows below.')+
 box(title13('mask13','High-response controls',0,label11('g1312','Row',167,8)),'<h2>Actual five-axis support</h2>'+tags12([[G,'Unsigned axis'],[gray,'Other edge']])+slot12('edges13'))+
 note('A row may pass the eleven exclusions by itself. The integer inequality also needs the target means averaged over rows. Component prices use two independent draws within the same context, with fair signs. They are not single-actor measurements.');
 wire('g1312',()=>{
 let i=k12('g13'),[type,h,b,d,k,dual]=data13.graphs[i],p=ring12(6,280,151,124);
 function draw(t,col){
 let s='',u=t.split(' ');
 for(let l=0;l<2;l++)for(let a=0;a<6;a++)for(let b=a+1;b<6;b++)if(+u.includes(''+a+b)==l)s+=edge12(p,a,b,l?col:'#dde4e5',l?5:1.5);
 return svg(305,s+dots12(p))}
 let hit=data13.panel.filter(([a,b])=>h.includes(a)&&h.includes(b)).map(v=>v.join('·'));
 read12('mask13',tags12([[V,'Response 4/5'],[gray,'Response 2/5']])+draw(h,V)+stats([['Row',i+1],['Paired hits',k],['Dual value',dual]])+note(hit.length?'Hit settings  '+hit.join('   /   '):'No individual exclusion on this row.'));
 read12('edges13',draw(b,G)+stats([['Type',type],['Disjoint mass',d],['IID price',fmt(.94+4.72*num(d),4)]])+table(['Class','Rows','Price'],[['Star',6,'.94'],['Two centers',90,'2.4504'],['Pentagon',72,'2.828']]));
 });
}
function ref13(){
 main.innerHTML=head('80   /   Reference experiment','One fresh anchor reveals a retained sign',
 'A single circle harmonic leaves the one-slot marginal unchanged after averaging signs. Retaining that sign changes the action even though readings invariant under a common unitary cannot distinguish the two components.')+
 box(title13('wave13','Angular density profiles',0,pick12('waveCase13',['Mode 5','Mode 9','Mode 13','Mode 17'])+label11('percent1312','Circle %',90,70)),
 '<h2>Which slots share context?</h2>'+slot12('sample13'))+
 note('Each iid option contains W, a circle of mass p and a split atom of mass p/10. Plotted radius equals 46 plus 44 times the density. All cost at least .94. The displayed drop is exact before rounding for a single cosine at squared radius two. A different null combination can defeat any finite list of fixed means.');
 wire('waveCase1312 percent1312',()=>{
 let k=5+4*k12('waveCase13'),p=k12('percent13')/100,s='',f=sign=>range(721).map(i=>{let t=Math.PI*i/360,r=90+44*sign*Math.cos(k*t);return [280+r*Math.cos(t),152-r*Math.sin(t)]});
 for(let [v,c] of [[0,gray],[1,B],[-1,V]])s+=path(f(v),c,v?2.4:1.5);
 read12('wave13',tags12([[B,'Sign +'],[V,'Sign −'],[gray,'Marginal']])+svg(306,s)+stats([['Mode',k],['Mass p',fmt(p,2)],['Price drop',(4*p*p/(Math.PI*k*(k*k-4))).toExponential(2)]]));
 s='';
 for(let i=0;i<2;i++){let x=145+270*i;
 s+=tx(x,28,i?'Fresh marginal':'Shared pair context',N)+line(x,77,x-64,192,gray,2)+line(x,77,x+64,192,gray,2);
 if(!i)s+=rect11(x-105,157,210,78,'#e7dfef',15);
 for(let [l,a,b] of [['X',x,77],['Y',x-64,192],['Z',x+64,192]])s+=pt(a,b,22,l=='X'||i?G:V)+tx(a,b+5,l,'white');
 s+=tx(x,258,i?'Three independent draws':'X independent of (Y, Z)',N);
 }
 read12('sample13',tags12([[G,'Fresh draw'],[V,'Same sign, distinct slots']])+svg(286,s)+note('Average K(X,Y) K(X,Z) on the left and subtract the right. For a PSD pair law, zero difference guarantees the iid marginal price. This test requires a fresh reference.'));
 });
}
function budget13(){
 main.innerHTML=head('76   /   Full compact problem','A uniform error bound from twelve coordinates',
 'Each selected budget controls the difference between the unrestricted minimum and the finite weighted minimum. The new exponent improves asymptotically. The constants are large, and a finite zero still allows a smaller undetected value.')+
 box(title13('gap13','Extra decimal places over 1/n',0,label11('budget1312','Budget index',17,15)),
 '<h2>Why a rotation can be ignored</h2>'+row13(label11('rot1312','Rotation',180,39))+slot12('block13'))+
 note('These are upper bounds on the approximation error, not computed minima. The old and new partitions have 15 and 12 covering coordinates respectively. The extra two powers come from the quadratic loss within a cell.');
 wire('budget1312 rot1312',()=>{
 let k=k12('budget13'),r=data13.budgets[k],X=x=>60+.475*x,Y=y=>253-1.4*y,s=xy13(X,Y,[0,250,500,750,1000],[0,40,80,120,160],'log₁₀ of the finite support budget');
 for(let [i,c] of [[2,gray],[3,B],[4,G]]){
 let v=a=>-a[1]-a[i];s+=path(data13.budgets.map(a=>[X(a[1]),Y(v(a))]),c,2.5)+pt(X(r[1]),Y(v(r)),6,c);
 }
 read12('gap13',tags12([[gray,'One cell'],[B,'Earlier bound'],[G,'New bound']])+svg(332,s)+stats([['log₁₀ n',fmt(r[1],2)],['log₁₀ old',fmt(r[3],2)],['log₁₀ new',fmt(r[4],2)]]));
 s='';
 for(let i of [0,1]){let x=145+269*i,t=i?k12('rot13')*Math.PI/180:0;
 s+=tx(x,28,i?'Rotated block':'Reference block',N);
 for(let j=0;j<2;j++){let c=j?V:B,w=t+j*Math.PI/2,u=89*Math.cos(w),v=89*Math.sin(w);
 s+=line(x-u,154-v,x+u,154+v,c,4)+pt(x+u,154+v,7,c)+tx(x+1.24*u,159+1.24*v,j?'−a':'+a',c)}
 }
 read12('block13',svg(282,s)+stats([['Angle',k12('rot13')+'°'],['Both squares','a² I'],['Departure','0']])+note('A pair of opposite eigenvalues can rotate freely inside this block. With the two other lines fixed the squares agree, so the reference product is normal.'));
 });
}
function hidden13(){
 main.innerHTML=head('77B   /   Exact radial moment twins','Even the correct axes can hide a different price',
 'Draw one signed W axis and an independent radial mark. Separate the even and odd indices of a binomial law. The two populations agree on every angular reading and all mark moments through order 2ℓ − 1.')+
 box(title13('hist13','Two actual radius distributions',0,label11('ell1312','Order index',24,2)),
 '<h2>Signed price differences</h2>'+tags12([[B,'Even law higher'],[V,'Odd law higher']])+slot12('flip13'))+
 note('The hinge [1 − uv]₊ compares two marks u and v. Its expectation is sensitive to the full distribution. All price differences come from exact rationals. The connecting lines on the right are guides to the eye.');
 wire('ell1312',()=>{
 let [l,d,a,b,g]=data13.marks[k12('ell13')],n=2*l,v=2**(1-n),p=range(n+1).map(i=>{let q=v;v*=(n-i)/(i+1);return q}),h=212/Math.max(...p),s=line(55,256,516,256,N);
 p.forEach((r,i)=>{let x=60+450*i/n,c=i%2?V:B;
 s+=line(x,256,x,256-h*r,c,4)+pt(x,256-h*r,5,c);
 if(!i||i==n||i==l)s+=tx(x,282,fmt(1+d*(i-l),4))});
 read12('hist13',tags12([[B,'Even indices'],[V,'Odd indices']])+svg(330,s+tx(288,315,'Mark u = R² − 1',N))+stats([['Order ℓ',l],['Matching through',n-1],['Step d',fmt(d,5)]]));
 let X=i=>54+19*i,Y=g=>32-12*Math.log10(Math.abs(g)),rows=data13.marks;
 s=xy13(X,x=>32-12*x,[1,5,10,15,20,25],[0,-4,-8,-12,-16],'Order ℓ    ·    log₁₀ of absolute price difference')+path(rows.map(r=>[X(r[0]),Y(r[4])]),L,1.5);
 for(let [i,,,,q] of rows)s+=pt(X(i),Y(q),l==i?8:4.5,q>0?B:V);
 read12('flip13',svg(330,s)+stats([['Even L',fmt(a,6)],['Odd L',fmt(b,6)],['Gap',g.toExponential(2)]]));
 });
}
