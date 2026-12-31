// Rounded values for display. Certificates remain in the co-located reports.
function joint14(){
 main.innerHTML=head('82    /    All radii · 9,357 certified leaves','An unfavorable angle needs the right sign bias',
 'Two independent draws give a cosine m. Condition on the radii, |m| and wedge length. Only the shaded red or amber regions can incur an angular loss. Every balanced law staying in green reaches at least .94.')+
 box(title13('joint14','Where a loss can survive',0,label11('abs1412','|m| × 100',100,72)+label11('q1412','Positive (%)',100,95)),
 title13('heat14','How large the residual loss gets',0,label11('mark1412','Inverse radius² × 100',100,16)))+
 note('Left · Exact sufficient region. Boundaries at .20, .60, .90 and 1 use the one-sided tests. Right · Sampled negative part of B at equal radii and zero wedge, before sign averaging. A red point is a proof deficit, never evidence of a cheaper population.');
 wire('abs1412 q1412 mark1412',()=>{
 let a=k12('abs14'),q=k12('q14'),i=k12('mark14'),X=x=>58+473*x,Y=x=>274-250*x,side=(a>20&&a<90&&q>62.5)?1:(a>60&&a<100&&q<37.5)?-1:0;
 let s=rect11(58,24,473,250,'#c0e5d8')+rect11(X(.2),24,473*.7,250*.375,'#edb7a5')+rect11(X(.6),Y(.375),473*.4,250*.375,'#f8d692');
 s+=xy13(X,Y,[0,.2,.4,.6,.9,1],[0,.375,.625,1],'Absolute cosine     ·     vertical axis is sign probability');
 s+=tx(286,65,'Positive gap',N)+tx(460,241,'Negative gap',N)+tx(236,154,'No angular debit',N);
 s+=line(X(a/100),24,X(a/100),274,N,1)+line(58,Y(q/100),531,Y(q/100),N,1)+pt(X(a/100),Y(q/100),8,'white')+pt(X(a/100),Y(q/100),5,N);
 const up=(side>0?.075:side<0?.05:0)*Math.max(0,(4*Math.abs(q/50-1)-1)/3);
 read12('joint14',tags12([[G,'Covered'],[red13,'m > 0'],[A,'m < 0']])+svg(331,s)+stats([['Sign bias',fmt(q/50-1,2)],['Possible gap',side>0?'Positive':side<0?'Negative':'None'],['Debit cap',fmt(up,5)]]));
 let v=data14.heat[i],X2=m=>X((m+1)/2);
 s=rect11(58,24,473,250,'#edf2f0')+xy13(X2,Y,[-1,-.6,0,.2,.9,1],[0,.25,.5,.75,1],'Signed cosine     ·     vertical axis is inverse radius²');
 data14.heat.forEach((r,j)=>r.forEach((b,h)=>{if(b<0)s+='<rect x="'+(X(h/200)-1.2)+'" y="'+(Y(j/100)-1.25)+'" width="2.5" height="2.6" fill="'+(h<100?'#bd6b04':red13)+'" opacity="'+(.2+.8*Math.sqrt(-b/.075))+'"/>'}));
 for(let m of [-a,a])s+=line(X2(m/100),24,X2(m/100),274,N,1);
 s+=line(58,Y(i/100),531,Y(i/100),N,1.4);
 for(let m of [-a,a])s+=pt(X2(m/100),Y(i/100),6,N)+pt(X2(m/100),Y(i/100),3,'white');
 read12('heat14',tags12([[gray,'Zero loss'],[A,'Negative gap'],[red13,'Positive gap']])+svg(331,s)+stats([['s = t',fmt(i/100,2)],['Loss at −|m|',fmt(-v[100-a],5)],['Loss at +|m|',fmt(-v[100+a],5)]]));
 });
}
function debt14(){
 main.innerHTML=head('86   /   An actual independent population','Linear losses in the proof, quadratic growth in price',
 'Sixteen even sign vectors split into two layers. The same deformation activates both angular gaps. Every continuous positive kernel below the price on the original sectors must lose at least .00957 u to first order.')+
 box(title13('geom14','The two layers of D',0,label11('root1412','Root vertex',15,9)),title13('slope14','Credits and losses divided by u',0,label11('step1412','Halvings from .01',50,3)))+
 note('Left · A schematic projection. Color shows within-layer losses and the active cross-layer hinge. Line counts are exact. Right · Directed intervals for the kernel of 82, rounded for display. The exact limit of (L − .94) / u² on this path is 2059/640. The path does not beat D.');
 wire('root1412 step1412',()=>{
 let j=k12('step14'),o=k12('root14'),D=data14.path,r=D[j],u=1/r[0],codes=range(32).filter(t=>t.toString(2).split('1').length%2==1),h=i=>i<8?1:-1;
 let point=i=>[151+(i>=8?258:0)+101*Math.cos((i%8)*Math.PI/4),154+101*Math.sin((i%8)*Math.PI/4)],s='';
 for(let i of range(16))if(i!=o){
 let dif=(codes[i]^codes[o]).toString(2).split('1').length-1;
 let c=h(i)!=h(o)?(dif==2?B:'#cddadf'):(h(i)>0&&dif==4?A:h(i)<0&&dif==2?red13:'#cddadf');
 s+=line(...point(o),...point(i),c,c=='#cddadf'?1:2.6)}
 for(let i of range(16)){let [x,y]=point(i);s+=pt(x,y,14,i==o?N:h(i)>0?G:V)+tx(x,y+4,i,'white','middle',12)}
 for(let i of [0,8])s+=tx(point(i)[0]-101,20,(i?'−':'＋')+'   layer     ·     s = .4 '+(i?'−':'+')+' u/2',N);
 s+=tx(280,303,'One root    ·    7 same layer    ·    8 opposite layer',N);
 read12('geom14',tags12([[A,'−.6 − 2u'],[red13,'.2 + u'],[B,'Cross hinge']])+svg(331,s)+stats([['u',u.toExponential(2)],['Layer mass',fmt(.5+h(o)*23*u/20,6)],['L − .94',(r[1]*u*u).toExponential(4)]]));
 let X=t=>58+473*Math.log2(1+t)/Math.log2(51),Y=x=>274-250*x/.024;
 s=xy13(X,Y,[0,1,3,7,15,31,50],[0,.008,.016,.024],'Halvings     ·     logarithmic spacing in 1 + step');
 for(let [f,c] of [[r=>r[5],G],[r=>r[3]+r[4],red13],[r=>r[3],A],[r=>r[4],V]]){
 s+=path(D.map((z,i)=>[X(i),Y(f(z))]),c,2.6)+pt(X(j),Y(f(r)),5,c)}
 s+=line(X(j),24,X(j),274,N,1);
 read12('slope14',tags12([[G,'Credit'],[red13,'Total loss'],[A,'Negative'],[V,'Positive']])+svg(331,s)+stats([['Loss / u',fmt(r[3]+r[4],7)],['Credit / u',fmt(r[5],7)],['Gap / u²',fmt(r[1],7)]]));
 });
}
function split14(){
 main.innerHTML=head('85   /   A sharp spectral price coefficient','How much splitting a cheaper law would need',
 'Hold the determinant root g fixed. Mix a balanced mark 1 with a split mark x. The spectral bound alone forbids any saving in green. Each white interval still needs an actual orientation law and a price test.')+
 box(title13('floor14','Single-mark lower bounds',0,pick12('sel14',['g = ½','g = .7','g = .9','g = 1'],1)),
 title13('marks14','Necessary fraction at the split mark',0,label11('ratio1412','Ratio x × 100',100,50)))+
 note('Rational enclosures at 101 marks for each determinant root. The ratio is the square root of the small to large opposite-product ratio. Zero is a limit for positive g. The exact two-mark weighting fails for some triples. These bounds drop other nonnegative remainders.');
 wire('sel1412 ratio1412',()=>{
 let n=k12('sel14'),i=k12('ratio14'),D=data14.spectral.slice(101*n,101*n+101),r=D[i],X=x=>58+473*x,Y=y=>274-250*(y-.72)/.4,J=p=>274-250*p;
 let s=xy13(X,Y,[0,.25,.5,.75,1],[.72,.8,.94,1,1.12],'Split mark x    ·    normalized floor on price');
 s+=line(58,Y(.94),531,Y(.94),N,1.7)+line(X(i/100),24,X(i/100),274,gray);
 for(let [j,c]of [[2,A],[3,V],[4,G]])s+=path(D.map(a=>[X(a[0]),Y(a[j])]),c,2.5)+pt(X(r[0]),Y(r[j]),4,c);
 read12('floor14',tags12([[A,'Constant'],[V,'Two features'],[G,'Exact weight']])+svg(331,s)+stats([['Constant',fmt(r[2],5)],['Two features',fmt(r[3],5)],['Single mark',fmt(r[4],5)]]));
 s=xy13(X,J,[0,.25,.5,.75,1],[0,.25,.5,.75,1],'Split mark x    ·    vertical axis is split mass p');
 for(let a of D){let y=J(Math.min(a[6],1));s+=rect11(X(a[0])-2.3,y,4.75,274-y,'#9edac3')+pt(X(a[0]),y,1.8,G)}
 s+=line(X(r[0]),24,X(r[0]),274,N,1.5)+pt(X(r[0]),J(Math.min(r[6],1)),6,N);
 read12('marks14',tags12([[G,'Saving excluded'],[gray,'Above curve unresolved']])+svg(331,s)+stats([['Root g',r[1]],['Mark x',r[0]],['Must exceed',r[6]>1?'Excluded':fmt(r[6],7)]]));
 });
}
function obs14(){
 main.innerHTML=head('84   /   PairFold and authenticated labels','Seeing an optimum can take less than pricing every law',
 'In the 168-row Beal preparation with fresh fair signs, the static order certifies a star from its initial full profile. Its exact price requires nine ticks in the worst case. The same order needs thirteen for arbitrary random weights.')+
 box(title13('stencil14','Mixed price differences',0,pick12('order14',['Best general order','Static star order'],1)+label11('tick1412','Tick',13,9)),title13('star14','A five-edge preparation',0,label11('row1412','Component',167,1)))+
 note('The heatmap gives the general price test. The five-edge promise permits a different decoder. Its static score is zero at the six stars and at least two elsewhere. The eleven-control experiment has a different menu, with no direct edge-label readout.');
 wire('order1412 tick1412 row1412',()=>{
 let i=k12('order14'),t=k12('tick14'),r=data14.stars[k12('row14')],s='',count=0;
 let D=data14.band.filter(r=>r[0]==(i?'zero':'ten'));
 for(let [,a,b,j,v] of D){
 if(+v!=0&&+j>t)count++;
 for(let [x,y]of (+a==+b?[[a,b]]:[[a,b],[b,a]]))s+=rect11(124+22*x,19+19*y,21,18,+v==0?'#edf0ec':+j>t?red13:+v>0?G:V)}
 for(let j of [0,3,6,9,13])s+=tx(134+22*j,306,j)+tx(108,33+19*j,j);
 s+=tx(275,330,'Cut indices    ·    zero entries in pale gray',N);
 read12('stencil14',tags12([[G,'Positive'],[V,'Negative'],[red13,'Beyond tick']])+svg(346,s)+stats([['General depth',i?13:10],['Unseen terms',count],['General price',count?'Unresolved':'Determined']]));
 const edges=r[1].split(' '),p=i=>[280+153*Math.sin(i*Math.PI/3),165-128*Math.cos(i*Math.PI/3)];
 s='';
 for(let x of range(6))for(let y of range(x))s+=line(...p(x),...p(y),'#d7dfe2',1.4);
 for(let [x,y]of edges)s+=line(...p(x),...p(y),G,4);
 for(let j of range(6)){let [x,y]=p(j);s+=pt(x,y,17,N)+tx(x,y+5,j,'white','middle',15)}
 s+=tx(280,338,edges.join('     ·     '),N);
 read12('star14',tags12([[G,'Occupied edge'],[gray,'Available edge']])+svg(346,s)+stats([['Static score',r[3]],['Comparison',fmt(.8-r[2]/25,2)],['Price L',fmt(.94+4.72*r[2]/25,4)]]));
 });
}
function budget14(){
 main.innerHTML=head('83   /   Adaptive joint extensions','A uniform error budget for arbitrary spectra',
 'The compact minimum is approached at order n⁻⁴¹⁄³⁵. Isolating repeated-root cells improves the exponent over n⁻⁷⁄⁶. The crossover is extremely late with these constants. No finite-depth zero test follows.')+
 box(title13('rate14','Relative error at the same support size',0,label11('index1412','Ledger row',19,16)),
 title13('alloc14','Where the support budget goes',0,'<span>All counts and errors below use base-ten logarithms.</span>'))+
 note('The left axis is log₁₀(previous error / new error). A positive value favors the new guarantee. The right side shows log₁₀ counts, before unused capacity. A point bounds the approximation error only. It does not certify the sign of the global minimum.');
 wire('index1412',()=>{
 let i=k12('index14'),D=data14.budget,r=D[i],X=x=>58+473*x/3500,Y=y=>274-250*(y+16)/24;
 let s=xy13(X,Y,[0,700,1400,2100,2800,3500],[-16,-12,-8,-4,0,4,8],'log₁₀ n    ·    log₁₀ improvement above zero');
 s+=line(58,Y(0),531,Y(0),N,2)+path(D.map(a=>[X(a[1]),Y(a[6]-a[5])]),gray,1.2);
 for(let a of D)s+=pt(X(a[1]),Y(a[6]-a[5]),a==r?7:4,a[6]>a[5]?G:A);
 read12('rate14',tags12([[A,'Previous tighter'],[G,'Adaptive tighter']])+svg(331,s)+stats([['log n',fmt(r[1],1)],['log error',fmt(r[5],1)],['log saving scale',fmt(r[7],1)]]));
 s='';
 ['Total support','Regular','Multiple','Isolated'].forEach((v,j)=>{let w=340*r[j+1]/r[1],y=46+j*65;s+=tx(28,y-7,v,N,'start',15)+rect11(28,y,340,20,L)+rect11(28,y,w,20,[N,B,V,G][j])+tx(400,y+15,fmt(r[j+1],2),N,'start',16)});
 s+=tx(280,317,'Allocation sizes    ·    log₁₀ counts',N);
 read12('alloc14',tags12([[B,'Regular'],[V,'Multiple'],[G,'Isolated']])+svg(331,s)+stats([['log h',fmt(r[0],2)],['Old log error',fmt(r[6],1)],['Gain in digits',fmt(r[6]-r[5],2)]]));
 });
}

function rows14(){
 main.innerHTML=head('87   /   Conditional second moments','A cheaper support must put mass outside these two groups',
 'A is close to an isotropic Clifford second moment, with split ratio at least 15/16. B has ratio at least 4/5 and determinant root at most g. The interaction floor holds at every orientation. Both groups are sampled independently.')+
 box(title13('inter14','Price floors against B',0,label11('cap1412','Cap g × 200',100,100)),title13('rest14','Required mass outside A and B',0,label11('share1412','A in the union (%)',99,50)))+
 note('Left · Three second moments of A, with operator error ≤ .01, and the B self price. Right · For reduced strict witnesses containing B, the mean price on B must be below .94. The shaded strip fails this test. The interior below the line is unresolved.');
 wire('cap1412 share1412',()=>{
 let D=data14.cuts,i=k12('cap14'),p=k12('share14')/100,r=D[i],X=g=>58+946*g,Y=y=>274-250*(y-.9)/.5;
 let s=xy13(X,Y,[0,.1,.2,.3,.4,.5],[.94,1.05,1.2,1.35],'Upper bound on the determinant root in B');
 s+=line(58,Y(.94),531,Y(.94),N,1.6)+line(X(r[0]),24,X(r[0]),274,gray);
 for(let [n,c]of [[1,G],[2,V],[3,B],[4,A]])s+=path(D.map(u=>[X(u[0]),Y(u[n])]),c,2.4)+pt(X(r[0]),Y(r[n]),5,c);
 let m=Math.min(r[1],r[3]),w=1-.94/(p*m+(1-p)*r[4]);
 read12('inter14',tags12([[G,'a = 2'],[V,'2.25'],[B,'2.5'],[A,'Within B']])+svg(331,s)+stats([['Cap g',r[0]],['Cross floor',fmt(m,6)],['Within B',fmt(r[4],6)]]));
 let point=(x,y)=>[74+x*412+y*206,267-237*y],triangle=(a,b,c,color)=>'<polygon points="'+[a,b,c].map(x=>x.join(',')).join(' ')+'" fill="'+color+'"/>';
 let o=point(0,0),a=point(1,0),b=point(0,1),l=point(0,.94/r[4]),h=point(.94/m,0),root=point(p,1-p),t=point((1-w)*p,(1-w)*(1-p));
 s=triangle(o,a,b,'#f6d5c8')+triangle(o,h,l,'white')+path([o,a,b,o],N,1.5)+line(...l,...h,red13,3)+line(...o,...root,B,2)+pt(...t,6,N);
 s+=tx(280,18,'B',N)+tx(485,293,'A',N)+tx(74,293,'Rest',N)+tx(280,321,'Mass simplex    ·    p + q + t = 1',N);
 read12('rest14',tags12([[red13,'Excluded at q > 0'],[B,'Fixed A to B ratio']])+svg(331,s)+stats([['A at boundary',fmt((1-w)*p,5)],['B at boundary',fmt((1-w)*(1-p),5)],['Rest must exceed',fmt(w,6)]]));
 });
}

function modes14(){
 main.innerHTML=head('88   /   The sixteen demicube directions','Where the second-moment test misses a real payment',
 'Both blocks split by t on each direction, with arbitrary eigenbases. The price rises for all 0 < t ≤ 1/64. Even the limiting hinge test without the extra spectral term gives a false saving. Keeping self prices and adjacent hinges together resolves it.')+
 box(title13('modes14','The exact split quadratic form',0,pick12('kind14',['Within-label variation','Constant means','One-coordinate means','Two-coordinate means'],3)),
 title13('miss14','Three bounds on the same population',0,label11('size1412','Split in units of 1/6400',100,64)))+
 note('Left · Every mode has six real split coordinates. Labels on the horizontal axis give eigenvalues of the lower form. Right · Divide the gap from .94 by t². The vertical scale expands near zero. Red gives an upper bound on the moment floor, clipped below −100. A low floor cannot establish a saving.');
 wire('kind1412 size1412',()=>{
 const k=k12('kind14'),u=k12('size14')/6400;
 let [b,c]=[[40900,658884],[51900,1064484],[50100,886068],[0,0]][k],d=Math.sqrt(b*b-2500*c);
 let values=k==3?[6.24,34.32,34.32,47.28,47.28,66.72]:range(6).map(j=>(b+(j<3?-d:d))/1250),s='',X=v=>66+441*v/75;
 for(let a of [0,15,30,45,60,75])s+=line(X(a),17,X(a),283,L,1.5)+tx(X(a),303,a);
 for(let j of range(6)){
 let y=42+43*j,v=values[j];
 s+=tx(37,y+4,j+1,N)+line(X(0),y,X(v),y,j==0?G:B,5)+pt(X(v),y,6,j==0?G:B)+tx(X(v)+10,y+4,fmt(v,2),N,'start',13)}
 s+=tx(280,329,'Coefficient relative to squared split norm',N);
 read12('modes14',tags12([[G,'Smallest'],[B,'Other eigenvalues']])+svg(340,s)+stats([['Blocks',[1,1,5,10][k]],['Minimum',fmt(values[0],4)],['Global minimum','6.24']]));
 let Y=v=>24+250*(Math.asinh(5)-Math.asinh(20*v))/(Math.asinh(5)+Math.asinh(2000)),X2=t=>58+473*t;
 let F=t=>t? (25-.45/t)/(1+.72*t):-100;
 s=xy13(X2,Y,[0,.25,.5,.75,1],[-100,-10,-1,-.1,0,.1],'Relative split 64t     ·     vertical axis is gap / t²');
 for(let [f,h]of [[t=>.125,G],[t=>-.105+.14*t*t,A],[F,red13]]){
 s+=path(range(101).map(j=>[X2(j/100),Y(Math.max(-100,f(j/6400)))]),h,2.3)+pt(X2(64*u),Y(Math.max(-100,f(u))),4,h)}
 s+=line(X2(64*u),24,X2(64*u),274,N,1);
 read12('miss14',tags12([[G,'Joint bound'],[A,'Self only'],[red13,'Hinge test ceiling']])+svg(340,s)+stats([['t',fmt(u,6)],['Proved gap ≥',(u*u/8).toExponential(3)],['Hinge test gap ≤',u?(u*u*F(u)).toExponential(3):'0']]));
 });
}
