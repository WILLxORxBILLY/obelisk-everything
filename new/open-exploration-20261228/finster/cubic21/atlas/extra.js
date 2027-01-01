// Drawing precision. Exact rational data and independent readers accompany each report.
const ring21=(x,y,r,c,w=2)=>path(span20(144,j=>[x+r*Math.cos(j*Math.PI/72),y+r*Math.sin(j*Math.PI/72)]),c,w),
 tick21=[0,.2,.4,.6,.8,1], steel21='#a7b9bd';
function round21(){
 plate18(127,'Shared weights','One sparse law preserves all readings in expectation',
 'The uniform triangle is the sharp three-site example. Each random packet keeps an edge midpoint. Rotate the measurement line to compare all three projected values with their original mean.',
 ['simplex21','Three equally likely deletions',slider17('obs21','Reading angle in degrees',180,34)],
 ['eta21','Sharp variance factor η',slider17('sample21','Extra slots after exact rank',24,9)],
 'Left • the midpoint distribution divides every variance by four. Right • each curve holds N − d fixed at the selected value as the original size n varies. The worst factor is 1 / (N − d + 1). A packet price uses two independent draws within the packet.');
 wire('obs2112 sample2112',()=>{
 let j=k12('obs21'),t=j*Math.PI/180,c=Math.cos(t),b=Math.sin(t),o=[281,182],d=[c,-b],f=h=>[o[0]+d[0]*h,o[1]+d[1]*h],
 a=span20(2,i=>[o[0]+166*Math.sin(i*2*Math.PI/3),o[1]-166*Math.cos(i*2*Math.PI/3)]),m=a.map(p=>[1.5*o[0]-.5*p[0],1.5*o[1]-.5*p[1]]),
 s=path([...a,a[0]],N,2.5)+ring21(...o,83,steel21)+path([f(-128),f(128)],V);
 for(let p of m){
    let h=(p[0]-o[0])*c-(p[1]-o[1])*b;
    s+=path([p,f(h)],A,1.6,'4 3')+pt(...f(h),5,V)+pt(...p,7,G);
 }
 for(let p of a)s+=pt(...p,5,N);
 s+=pt(...o,5,N)+tx(281,321,'Uniform mean at the center',N);
 chart16('simplex21',[[N,'Sites'],[G,'Packets'],[V,'Projections']],s,[['Angle',j+'°'],['Original variance','1/2'],['Packet variance','1/8']]);
 let k=k12('sample21'),X=x=>x18((x-1)/119),Y=y=>y18(y*0.91*(k+1)),h=x=>x/((k+1)*(k+x));
 s=dots17(X,Y,[1,30,60,90,120],[0,.25,.5,.75,1].map(u=>+fmt(u/(k+1),3)),'n − N','η');
 s+=path([[58,Y(1/(k+1))],[531,Y(1/(k+1))]],A,2,'6 4')+graph19(span20(119,i=>[i+1,h(i+1)]),X,Y,29,G);
 chart16('eta21',[[G,'Finite support'],[A,'Diffuse limit']],s,[['N − d',k],['At n − N = 30',fmt(h(30),4)],['Limit','1 / '+(k+1)]]);
 });
}
function split21(){
 plate18(128,'Joint angular tests','A spectral label strengthens the third moment',
 'The mean direction has length s. Record the spectral defect to improve the sphere bound. A separate Gram test rules out every proposed set of 16 distinct sites in the earlier four angular windows.',
 ['bounds21','Gain over the sphere floor',slider17('mean21','Mean length × 200',200,138)],
 ['margin21','All 359 multiplicity patterns',slider17('case21','Selected index',358,0)],
 'Left • the balanced floor is attained through 4/7. A simple mean axis gives the teal continuation. Right • orange and violet show the two ways the Gram test excludes a pattern. The reported pair statistics extend to fifteen slots, yet cannot come from independent sampling.');
 wire('mean2112 case2112',()=>{
 let j=k12('mean21'),a=data21.curve,X=x18,M=Math.max(...a.map(r=>r[3]-r[1])),Y=y=>y18((y+.002)/(M+.004));
 let s=block20(58,24,X(4/7)-58,250,'#e9f3f0')+dots17(X,Y,tick21,[0,.005,.01,.015,.02,.025,.03].filter(x=>x<=M),'s','third moment gain');
 for(let [k,c] of [[3,G],[2,V],[4,A]])s+=graph19(a.map(r=>[r[0],r[k]-r[1]]),X,Y,j,c);
 chart16('bounds21',[[G,'Simple axis'],[V,'Balanced'],[A,'Split 8/465']],s,[['Mean length',fmt(a[j][0],3)],['Sphere',fmt(a[j][1],5)],['Balanced',fmt(a[j][2],5)]]);
 j=k12('case21');a=data21.cut;X=x=>x18(x/16);Y=y=>y18((y+5)/5.1);
 s=dots17(X,Y,[0,4,8,12,16],[-5,-4,-3,-2,-1,0],'Type 1 count','log₁₀ margin');
 for(let z of a)s+=pt(X(z[1]),Y(Math.log10(z[7])),2.7,z[8]?V:A);
 let z=a[j];s+=ring21(X(z[1]),Y(Math.log10(z[7])),7,N);
 chart16('margin21',[[V,'Full rank'],[A,'Negative direction'],[N,'Selection']],s,[['Index',j],['Type 0 blocks',z.slice(2,6).filter(Boolean).join(' · ')||'None'],['Margin',fmt(z[7],7)]]);
 });
}
function rank21(){
 plate18(129,'Global exclusion','Every contender must spread beyond three dimensions',
 'All spectra and orientations enter the proved lower bound. The left panel compares one-shell controls. The deficient angular pair model on the right has nonnegative harmonic averages but survives at most four exchangeable slots.',
 ['rad21','Shell price minus target, divided by a²',slider17('shell21','Inverse radius × 100',100,70)],
 ['harmonic21','The four-slot obstruction',slider17('harm21','Harmonic degree',40,4)],
 'The green curve is a certified reserve for rank at most three. For radial mixtures, every nonpositive law has mean squared distance above 1/110 from every real three-space under the specified weighting. The orange pair costs are diagnostics only.');
 wire('shell2112 harm2112',()=>{
 let j=k12('shell21'),a=data21.shell,X=x18,Y=y=>y18((y+.015)/.34),
 s=dots17(X,Y,tick21,[0,.08,.16,.24,.32],'x = 1 / √a','scaled gap');
 for(let [i,c] of [[3,V],[1,A],[5,G]])s+=graph19(a.map(r=>[r[0],i===5?r[i]:r[i]-r[4]]),X,Y,j,c);
 chart16('rad21',[[G,'Rank 3 floor'],[V,'Eight signed sites'],[A,'Trace test']],s,[['x',fmt(a[j][0],2)],['Trace gap',fmt(a[j][1]-a[j][4],5)],['Reserve',fmt(a[j][5],5)]]);
 j=k12('harm21');a=data21.harm;X=x=>x18(x/40);Y=y=>y18(y/.33);
 s=dots17(X,Y,[0,10,20,30,40],[0,.1,.2,.3],'Degree','harmonic average, clipped at 0.3');
 for(let z of a)s+=line(X(z[0]),Y(0),X(z[0]),Y(Math.min(.3,z[1])),z[0]===j?A:V,4);
 s+=pt(X(j),Y(Math.min(.3,a[j][1])),5,A)+tx(80,39,'1',N);
 chart16('harmonic21',[[V,'Pair prescription'],[A,'Selection']],s,[['Degree',j],['Average',fmt(a[j][1],5)],['False price','6453 / 7000']]);
 });
}
function dual21(){
 plate18(130,'Seven actual pairs','Even a common cubic surrogate can miss the obstruction',
 'The seven cuts match an angular law through degree three. The sharp mixed quartic test separates them at every rank. Independently, a sixteenth angular site first fits at a computable tolerance.',
 ['quartic21','The quartic separator',slider17('dim21','Rank index, zero starts at one',9,5)],
 ['loss21','First singular Gram matrix',slider17('width21','Tolerance in millionths',600,443)],
 'Right • each curve measures the constant-sign rank update for one of three exceptional configurations. The first unit crossing lies strictly between 443.179 and 443.180 millionths. These are sphere constructions. Independent matrix prices require a separate realization.');
 wire('dim2112 width2112',()=>{
 let j=k12('dim21'),a=data21.rank,X=x=>x18((x-1)/9),Y=y=>y18((Math.log10(y)+1.5)/1.22),
 s=dots17(X,Y,[1,2,3,4,5,6,7,8,9,10],[.04,.06,.1,.2,.4],'Rank, 10 includes higher','log scale');
 for(let [i,c] of [[2,G],[3,A]])s+=graph19(a.map(r=>[r[0],r[i]]),X,Y,j,c);
 chart16('quartic21',[[G,'Proved floor'],[A,'Pair reading']],s,[['Rank',j===9?'10+':j+1],['Floor',fmt(a[j][2],6)],['Gap',fmt(a[j][2]-a[j][3],6)]]);
 j=k12('width21');X=x=>x18(x/600);Y=y=>y18(y/1.42);
 let f=(m,x)=>{
    let t=x/1e6,n=16-m.reduce((p,q)=>p+q,0),a=2.52,b=1.5188991,h=-.7416514,y=-.8363451,w=n/(4.65-2.6464915+2.6464915*n+t);
    let z=m.reduce((p,l)=>p+l/(a-b+(b-h)*l+t),0);
    return t*(w+(1-y*w)**2*z/(1+(h-y*y*w)*z));
 };
 s=dots17(X,Y,[0,150,300,450,600],[0,.5,1],'Width × 10⁶','rank update');
 s+=line(58,Y(1),531,Y(1),N,1.6);
 for(let [m,c] of [[[1,1,1,13],V],[[1,1,4],A],[[1,1,10],G]])s+=graph19(span20(600,i=>[i,f(m,i)]),X,Y,j,c);
 chart16('loss21',[[G,'1 · 1 · 10'],[V,'1 · 1 · 1 · 13'],[A,'1 · 1 · 4']],s,[['Width × 10⁶',j],['Leading score',fmt(f([1,1,10],j),6)],['Cap through 443','15']]);
 });
}
function cone21(){
 plate18(131,'All marked changes','The cubic test must hold on an entire ellipsoid',
 'In price coordinates a section of the marked ellipsoid becomes a disk. Maximizing a linear reading jointly with the square root of the saving gives the support point. Its price gain depends on the full pivot block.',
 ['disk21','The joint support point',slider17('mark21','Probe angle in degrees',90,38)],
 ['gain21','Demicube calibration at raised targets',slider17('raise21','Shift index, zero starts at one',15,15)],
 'The marked variation and the remaining saving share one radius. The tail inequality of Report 131 uses the norm of the two coefficients. On the right the top raised price has zero inverse diagonal. These shifted tables test the algebra only.');
 wire('mark2112 raise2112',()=>{
 let j=k12('mark21'),a=j*Math.PI/180,c=Math.cos(a),b=Math.sin(a),X=x=>282+206*x,Y=y=>266-206*y;
 let s=line(X(-1.17),Y(0),X(1.17),Y(0),steel21,1.8)+line(X(0),Y(0),X(0),Y(1.16),steel21,1.8)+path(span20(144,i=>[X(Math.cos(i*Math.PI/144)),Y(Math.sin(i*Math.PI/144))]),G,3);
 s+=path([[X(0),Y(0)],[X(c),Y(b)]],V,3)+path([[X(0),Y(b)],[X(c),Y(b)],[X(c),Y(0)]],A,2,'4 3')+pt(X(c),Y(b),7,V);
 let l=Math.min(.35,.12+Math.min(b,c));
 s+=path([[X(c-l*b),Y(b+l*c)],[X(c+l*b),Y(b-l*c)]],N,2)+tx(282,319,'Horizontal change   /   vertical remaining radius',N);
 chart16('disk21',[[G,'Price ball'],[V,'Support'],[N,'Tangent']],s,[['Angle',j+'°'],['Change',fmt(c,4)],['Remaining',fmt(b,4)]]);
 j=k12('raise21');a=data21.cone.filter(v=>v[0]===j+1);X=x=>x18((x-1)/13);Y=y=>y18(y/8);
 s=dots17(X,Y,[1,3,5,7,9,11,14],[0,2,4,6,8],'Marked sites','gain × 1,000');
 for(let [k,col] of [[5,G],[4,A]])s+=graph19(a.map(r=>[r[1],1000*r[k]]),X,Y,13,col);
 chart16('gain21',[[G,'Full block'],[A,'One site']],s,[['Shift',(j+1)+' / 16'],['Self mass',fmt(a[0][2],5)],['Gain ratio at 14',fmt(a[13][6],3)]]);
 });
}
function stop21(){
 plate18(132,'Finite tests','The old test admits a false saving through level 270',
 'The actual demicube has positive price excess at the altered weights. The old test permits a fictitious negative target. Charging its last row rejects the whole family, even at the first level.',
 ['false21','Old test on the original demicube',slider17('shift21','Power index, zero starts at five',35,13)],
 ['budget21','Principal shapes at equal variance factor',slider17('level21','Reciprocal factor minus two',38,8)],
 'The 26-shape test eliminates the marked variables by a signed fit and preserves the partner readings in expectation. Its 44-shape counterpart keeps them exact per packet. The 41-shape test also addresses equality. These counts do not certify a passing level.');
 wire('shift2112 level2112',()=>{
 let j=k12('shift21'),a=data21.levels,X=x=>x18((x-5)/35),Y=y=>y18((y+12)/305);
 let s=dots17(X,Y,[5,10,15,20,25,30,35,40],[0,90,180,270],'e = 2⁻ᵏ, exponent k','last accepted N');
 s+=path(a.flatMap((r,i)=>i?[[X(r[0]),Y(a[i-1][6])],[X(r[0]),Y(r[6])]]:[[X(5),Y(r[6])]]),A,3);
 s+=line(58,Y(0),531,Y(0),G,2.5)+pt(X(a[j][0]),Y(a[j][6]),6,A)+pt(X(a[j][0]),Y(0),6,G);
 chart16('false21',[[A,'Old test'],[G,'Tilted • none']],s,[['k',a[j][0]],['True excess',a[j][4].toExponential(2)],['Last N',a[j][6]]]);
 j=k12('level21');let n=j+2;X=x=>x18((x-2)/38);Y=y=>y18((y-10)/70);
 s=dots17(X,Y,[2,10,20,30,40],[20,40,60,80],'Reciprocal factor','shape count');
 for(let [k,c] of [[34,V],[31,A],[16,G]])s+=graph19(span20(38,i=>[i+2,i+2+k]),X,Y,j,c);
 chart16('budget21',[[G,'Fitted'],[A,'Long'],[V,'Exact rows']],s,[['Fitted',16+n],['Long',31+n],['Exact rows',34+n]]);
 });
}
function pack21(){
 plate18(134,'Positive stopping rule','Seventeen separated sites force an incompatible pair',
 'The demicube attains the sharp packing count of sixteen. Select a site to see its cosine classes. A hypothetical seventeenth compatible site would require six nearly anticommuting directions and too many independent matrix products.',
 ['rows21','Demicube • five-sign coordinates',slider17('point21','Marked site, indexed from zero',15,4)],
 ['limit21','22 products in 16 complex dimensions',slider17('error21','Anticommutator defect × 10⁶',60,30)],
 'Left • each row is an actual demicube site. Right • the green region gives the proved tolerance. Beyond it the line only shows the rank estimate. The positive test uses 24 priced sites plus two marks, or up to 26 priced sites in small groups. The next view shows why two marks alone can mislead.');
 wire('point2112 error2112',()=>{
 let j=k12('point21'),a=span20(15,i=>{let v=span20(3,k=>1-2*((i>>k)&1));return [...v,v.reduce((p,u)=>p*u,1)]}),s='';
 for(let i=0;i<16;i++){
    let y=20+i*18.4,m=a[i].reduce((p,h,k)=>p+h*a[j][k],0)/5,co=i===j?N:m<0?V:G;
    s+=tx(47,y+4,i,co,'end',13);
    for(let k=0;k<5;k++){
        let x=64+44*k;s+=block20(x,y-8,41,16,a[i][k]>0?N:'#e5ecee')+tx(x+20,y+4,a[i][k]>0?'+':'−',a[i][k]>0?'white':N,'middle',14);
    }
    s+=block20(311,y-8,139,16,co)+tx(381,y+4,m===1?'Self':m<0?'−3 / 5':'1 / 5','white','middle',13);
    if(i===j)s+=pt(470,y,5,A);
 }
 chart16('rows21',[[N,'Self'],[G,'Near'],[V,'Far']],s,[['Index',j],['Cosine 1/5','10'],['Cosine −3/5','5']]);
 j=k12('error21');a=data21.tol;let X=x=>x18(x/60),Y=y=>y18((y-10)/13);
 s=block20(58,24,X(30)-58,250,'#e3f2eb')+dots17(X,Y,[0,10,20,30,40,50,60],[10,13,16,19,22],'Defect × 10⁶','required rank');
 s+=line(58,Y(16),531,Y(16),A,2.7)+graph19(a.map(r=>[r[0],r[4]]),X,Y,j,V);
 chart16('limit21',[[V,'Lower bound'],[A,'Capacity'],[G,'Proved range']],s,[['Defect × 10⁶',j],['Rank floor',fmt(a[j][4],3)],['Excess',fmt(a[j][4]-16,3)]]);
 });
}
function groups21(){
 plate18(133,'Integer cost','How many samples preserve a group’s variation?',
 'Each group keeps its exact mass. To recover the measured variance one must pay for integer counts. Adjacent counts can be mixed while keeping the total fixed. Sixteen equal groups give the sharp control at 26 sites.',
 ['alloc21','Uniform allocation over sixteen groups',slider17('count21','Additional sites beyond 26',70,0)],
 ['rates21','Variation charged to price',slider17('total21','Additional sites beyond 26',70,3)],
 'The measured scatter is the mass-weighted average of within-group Gram variances. The simplex lower example uses independent subspaces in a general inner product space. It proves a cost for this compression method alone. See Report 134 for the replacement of the original sparse test.');
 wire('count2112 total2112',()=>{
 let j=k12('count21'),n=26+j,a=data21.quotas,s='',h=Math.floor(n/16),r=n%16;
 for(let i=0;i<16;i++){
    for(let k=0;k<h+(i<r?1:0);k++)s+=block20(41+i*31,253-38*k,24,33,k<h?G:V);
    s+=tx(53+i*31,308,i+1,N,'middle',12);
 }
 chart16('alloc21',[[G,'Base allocation'],[V,'Round up']],s,[['Total sites',n],['Groups up',r],['Uniform factor',fmt(a[j][3],5)]]);
 j=k12('total21');let X=x=>x18((x-26)/70),Y=y=>y18(y/.15);
 s=dots17(X,Y,[26,36,46,56,66,76,86,96],[0,.05,.1,.15],'Total sites','factor');
 s+=line(58,Y(.1),531,Y(.1),A,1.8);
 for(let [k,c] of [[2,V],[3,G]])s+=graph19(a.map(z=>[z[0],z[k]]),X,Y,j,c);
 chart16('rates21',[[V,'All masses'],[G,'Uniform'],[A,'One tenth']],s,[['Sites',26+j],['All masses',fmt(a[j][2],5)],['Uniform',fmt(a[j][3],5)]]);
 });
}
function rotate21(){
 plate18(135,'Adversarial control','Two exact rows can conceal a positive price',
 'Rotate one site of the demicube and adjust the masses so both marked rows are zero. The two-point test accepts this positive definite table to a high level. Keeping the entire seventeen-point packing would rule out this support.',
 ['cost21','True excess and accepted level',slider17('turn21','Rotation index, n = 100 + 10 × index',149,140)],
 ['edges21','Contacts of the turned site',slider17('site21','Neighbor index, zero starts at one',14,0)],
 'The exact data use rational half-angle parameter 1 / n. The 15 neighbors are grouped by sign pattern. Four formerly zero hinges become positive. The other eleven keep their off-diagonal price. The graph scales the excess by a million.');
 wire('turn2112 site2112',()=>{
 let j=k12('turn21'),r=data21.turn[j],n=r[0],u=k12('site21'),a=data21.turn,X=x=>x18((x-100)/1490),Y=y=>y18(y/125);
 let s=dots17(X,Y,[100,400,700,1000,1300,1590],[0,30,60,90,120],'n','scaled value');
 for(let [k,c,f] of [[5,G,1e6],[7,A,.001]])s+=graph19(a.map(v=>[v[0],f*v[k]]),X,Y,j,c);
 chart16('cost21',[[G,'Excess × 10⁶'],[A,'Last level / 1,000']],s,[['n',n],['Excess × 10⁶',fmt(1e6*r[5],4)],['Last level',r[7]]]);
 let b=2*n/(1+n*n),d=b/n,h=b*(3+b)/10,l=d*(3+d)/10;
 s='';
 for(let k=0;k<15;k++){
    let z=2*Math.PI*k/15-Math.PI/2,x=275+172*Math.cos(z),y=166+134*Math.sin(z),co=k<3?A:k===3?V:steel21;
    s+=line(275,166,x,y,co,k===u?5:2)+pt(x,y,9,co);
    if(k===u)s+=ring21(x,y,14,N);
 }
 s+=pt(275,166,12,G);
 chart16('edges21',[[G,'Turned'],[A,'Three first order'],[V,'One second order'],[steel21,'Fixed']],s,[['Neighbor',u+1],['Gain in K',((u<3?h:u===3?l:0)*40/49).toExponential(2)],['Marked mass',fmt(r[2],7)]]);
 });
}
