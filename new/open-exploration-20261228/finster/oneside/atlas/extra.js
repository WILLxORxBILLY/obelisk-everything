// Rounded drawing coordinates only. All ledgers retain exact rational values.
const plate18=(n,name,title,summary,l,r,info)=>{main.innerHTML=head(n+'   /   '+name,title,summary)+box(board17(...l),board17(...r))+note(info)};
const x18=t=>58+473*t, y18=t=>274-250*t;
const line18=(rows,j,X,Y,c,r)=>series17(rows,v=>X(v[0]),v=>Y(v[j]),c)+point17(X(r[0]),Y(r[j]),c);
function jets18(){
 plate18(107,'One lower polynomial','Six contact types preserve two sharp minima',
 'A single lower comparison is exact at both reference configurations. Its fourth trace term gives positive second variation on the contact edges. Positivity on the unrestricted domain remains open.',
 ['star18','One reference row',slider17('base18','Ten axes · sixteen signs',1,1)],
 ['bend18','Fourth trace correction',slider17('trace18','Scaled trace in hundredths',100,35)],
 'The line segments show incidence in a schematic layout. The right curve shows only the added edge term, rescaled to t(1 − t). The local proof also uses the same-cloud price and the full contact map. The polynomial away from these configurations can give a negative bound.');
 wire('base1812 trace1812',()=>{
 let j=k12('base18'),a=data18.nodes.slice(j*3,3*j+3),n=j?16:10,h=a[1][0],s='',p=range(n).map(i=>[277+176*Math.sin(2*Math.PI*i/n),151-131*Math.cos(2*Math.PI*i/n)]);
 const masks=range(32).filter(x=>x.toString(2).split('1').length%2===1);
 let on=i=>j?masks[i].toString(2).split('1').length===3:i!==5;
 for(let i=1;i<n;i++)s+=line(...p[0],...p[i],on(i)?'#92c6ba':'#c1adce',2,on(i)?'':'4 4');
 p.forEach((q,i)=>s+=pt(...q,i?8:12,i?(on(i)?G:V):N));
 s+=tx(277,319,'Row price   '+fmt(a.reduce((t,r)=>t+r[0]*r[7],0)*(j?12.25:9)/n,4),N);
 chart16('star18',[[N,'Self'],[G,'Edge'],[V,'Other']],s,[['Model',j?'D':'W'],['Edges',h],['Other',n-h-1]]);
 let X=x18,Y=y=>y18(y/.28),r=k12('trace18')/100;
 s=dots17(X,Y,[0,.25,.5,.75,1],[0,.05,.1,.15,.2,.25],'t = 10⁶⁰ T','addition × 10³⁴');
 s+=series17(range(101),v=>X(v/100),v=>Y(v*(100-v)/10000),V)+line(X(r),Y(0),X(r),Y(r*(1-r)),N,1.4)+point17(X(r),Y(r*(1-r)),G);
 chart16('bend18',[[V,'Polynomial'],[G,'Selected']],s,[['t',fmt(r,2)],['Scaled gain',fmt(r*(1-r),4)],['Edge multiplier',a[1][8].toExponential(2)]]);
 });
}
function pay18(){
 plate18(108,'Recovering the independent price','Matched pairs can miss the entire correction',
 'Lower each diagonal of a known optimum by e. The true uniform price stays .94. As e approaches its largest allowed value, the matching avoids every diagonal, while independent sampling still selects identical partners.',
 ['table18','Inverse partner probabilities',slider17('sector18','Ten axes · sixteen signs',1,0)],
 ['money18','Accounting for the false saving',slider17('diag18','Perturbation index minus one',31,31)],
 'This is a test of a defective lower bound on a real population. Each row of the heatmap is a conditional distribution. The centered term converts the matched repair into the independent repair. Neither of these altered price tables is the physical objective.');
 wire('sector1812 diag1812',()=>{
 let j=k12('sector18'),n=j?16:10,d=j?10:8,a=data18.repair.filter(v=>v[0]===n).map(v=>v.slice(1)),r=a[k12('diag18')],q=r[3]/r[1],u=(1-q)/(n-1),s='',w=268/n;
 for(let i=0;i<n;i++)for(let k=0;k<n;k++)s+=rect11(145+k*w,16+i*w,w-1,w-1,i===k?'rgba(130,55,169,'+(.04+q*n*.96)+')':G,2);
 s+=tx(279,317,'One row and column per label',N);
 chart16('table18',[[V,'Same label'],[G,'Other label']],s,[['Labels',n],['Self',fmt(q,4)],['Each other',fmt(u,4)]]);
 let X=x=>x18(x/32),top=d/n**2,Y=y=>y18(y/top);
 s=dots17(X,Y,[0,8,16,24,32],[0,top/4,top/2,3*top/4,top],'Perturbation index','excess restored');
 for(let [k,c] of [[2,N],[3,V],[4,G]])s+=line18(a,k,X,Y,c,r);
 chart16('money18',[[N,'Total'],[V,'Matched'],[G,'Centered']],s,[['e',fmt(r[1],4)],['Matched',fmt(r[3],5)],['Centered',fmt(r[4],5)]]);
 });
}

function turn18(){
 plate18(109,'Common rotation and replacement','The best separate columns can lose the price',
 'Rotate one coordinate pair of the demicube while keeping the ten signed axes fixed. Independently minimizing each column gives a spurious negative residual. One simultaneous choice preserves both uniform sectors.',
 ['grid18','Joint lift on ten by sixteen',slider17('rot18','Half-angle index out of 40',40,13)],
 ['loss18','Loss at the uniform demicube','<small>Exact samples at 41 rational rotations</small>'],
 'The lift has zero row and column sums. The proof covers two disjoint rotations at arbitrary angles and gives a sharp norm limit of 5.84, below the available √80. The heatmap shows one rotation. The false saving is a failure of the separate lower estimate.');
 wire('rot1812',()=>{
 let a=data18.turn,r=a[k12('rot18')],s='',c=r[1],b=r[2],u=r[3],mask=range(32).filter(x=>x.toString(2).split('1').length%2===1),sum=Array(10).fill(0);
 mask.forEach((m,j)=>{
 let w=range(5).map(i=>(m>>i)&1?-1:1),z=[c*w[0]-b*w[1],b*w[0]+c*w[1],...w.slice(2)];
 let col=0;
 for(let i=0;i<10;i++){
 let k=i%5,x=57+29.5*j,y=27+26*i,t=(i<5?1:-1)*z[k],v=t>0?.73+(k<2?(Math.abs(t)<1?-2:2)*u:0):-.73;
 col+=v;sum[i]+=v;
 let f=v>.731?N:v>0?G:v<-.729?V:'#c4a8d4';
 s+=rect11(x,y,27,24,f,2);
 if(!i)s+=tx(x+13,20,m,N,'middle',11);
 if(!j)s+=tx(x-7,y+17,(i<5?'+':'−')+(i%5+1),N,'end',13);
 }
 if(Math.abs(col)>1e-8)throw Error('column');
 });
 if(sum.some(x=>Math.abs(x)>1e-8))throw Error('row');
 s+=tx(283,317,'Signed axes × even sign masks',N);
 chart16('grid18',[[V,'Negative'],[G,'Positive'],[N,'Increased']],s,[['Degrees',fmt(180*Math.atan2(b,c)/Math.PI,2)],['Transfer u',fmt(u,4)],['Norm',fmt(Math.sqrt(r[4]),4)]]);
 let X=x=>x18(x/40),Y=y=>y18(y/.07);
 s=dots17(X,Y,[0,10,20,30,40],[0,.02,.04,.06],'Half-angle index','false saving');
 for(let v of a)s+=line(X(v[0]),Y(0),X(v[0]),Y(v[5]),'#c7aada',2)+pt(X(v[0]),Y(v[5]),3,V);
 s+=line(X(0),Y(0),X(40),Y(0),G,2)+point17(X(r[0]),Y(r[5]),N);
 chart16('loss18',[[V,'Separate'],[G,'Joint']],s,[['Index',r[0]],['False saving',fmt(r[5],6)],['Actual excess',0]]);
 });
}
function move18(){
 plate18(110,'Exchange at a determinant maximum','Changing one site tests all its matching partners',
 'At a determinant-selected first defeat every site minimizes its partner-weighted price. A ratio above one rejects that list as an extremum. The two expanded controls fail despite passing the inverse test.',
 ['partner18','Squared partner ratio',slider17('menu18','W · D · expanded · singular face',3,2)],
 ['det18','Determinant ratio',slider17('step18','Contraction in thousandths',12,9)],
 'All four controls deliberately raise the target above .94. W and D use .95. The expanded menus use squared radius 100/49. The fourth has a singular proper block. These examples separate the tests, with no claimed saving at the actual crossing.');
 wire('menu1812 step1812',()=>{
 let j=k12('menu18'),step=k12('step18'),menus=['W','D','Expanded','Face'],cl=[G,N,V,A];
 for(let k of [4,5]){
 let X=x=>x18(x/12),Y=y=>y18(k===4?(y-.91)/.15:(y-.54)/.61),s=dots17(X,Y,[0,3,6,9,12],k===4?[.92,.96,1,1.04]:[.6,.8,1,1.1],'Inward step × 1000',k===4?'ratio squared':'determinant ratio');
 s+=line(X(0),Y(1),X(12),Y(1),red13,1.6,'4 3');
 let t=data18.motion[j*13+step];
 for(let m of [0,1,2,3,j]){
 let rows=data18.motion.slice(m*13,m*13+13);
 s+=path(rows.map((v,i)=>[X(i),Y(v[k])]),cl[m],j===m?3.2:1.3);
 }
 s+=point17(X(step),Y(t[k]),cl[j]);
 chart16(k===4?'partner18':'det18',menus.map((x,i)=>[cl[i],x]),s,k===4?[['Menu',menus[j]],['Target',fmt(t[1],5)],['Ratio²',fmt(t[k],5)]]:[['Step',fmt(t[2],3)],['Ratio',fmt(t[k],5)],['Above one',t[k]>1?'Yes':'No']]);
 }
 });
}

function cap18(){
 plate18(111,'A two-sided obstruction near the demicube','The symmetrized cap has a negative second variation',
 'Three weighted angular tests approach the demicube from both sides in radius. Their joint sign weights cancel selected moments of the proposed bound. The tests need not be independently realizable.',
 ['weights18','Joint signs by contact type',slider17('eps18','Radius mark offset in thousandths',30,18)],
 ['slack18','Optimized limiting slack',slider17('harm18','Seventh coefficient in thousandths',150,57)],
 'At left each row is one probability law for the two signs. At right the upper bound remains strictly negative even after optimizing the free changes in the cap. This rejects the proposed pointwise proof for continuous weights. The plotted sign law is a test of the inequality only.');
 wire('eps1812 harm1812',()=>{
 let e=k12('eps18')/1000,h=k12('harm18')/1000,s='',cl=[N,G,'#85bbb6',V];
 data18.caps.forEach(([m,r,u],j)=>{
 let x=112,y=39+j*92;
 s+=tx(18,y+30,['Self','Hinge','Far'][j],N,'start',15);
 for(let i=0;i<4;i++){
 let a=i<2?-1:1,b=i%2?1:-1,p=(1+r*a*b+u*e*(a+b))/4;
 if(p>0)s+=rect11(x,y,417*p-1,47,cl[i],3)+tx(x+208.5*p,y+29,fmt(p,3),i===2?N:'white','middle',13);
 x+=417*p;
 }
 s+=tx(320,y+68,'Pair weight  '+m+' / 16',N,'middle',13);
 });
 chart16('weights18',cl.map((c,i)=>[c,['− −','− +','+ −','+ +'][i]]),s,[['Offset',fmt(e,3)],['Low mark',fmt(.2-e,3)],['High mark',fmt(.2+e,3)]]);
 let X=x=>x18(x/.15),Y=y=>y18((y+2.5)/2.6),q=t=>-64390169139383/55094490000000-109130408545301/14622906250000*t;
 s=dots17(X,Y,[0,.05,.1,.15],[0,-.5,-1,-1.5,-2,-2.5],'Seventh coefficient h','scaled slack');
 s+=line(X(0),Y(0),X(.15),Y(0),N,1.8)+line(X(0),Y(q(0)),X(.15),Y(q(.15)),red13,3)+line(X(h),Y(q(h)),X(h),Y(0),V,1.5,'4 3')+point17(X(h),Y(q(h)),red13);
 chart16('slack18',[[N,'Required'],[red13,'Best upper bound']],s,[['h',fmt(h,3)],['Upper',fmt(q(h),5)],['Sign','Negative']]);
 });
}
function rank18(){
 plate18(112,'The cost of a unitary-invariant proof','At least 735 negative directions are necessary',
 'Compare one fictitious pair law with a weighted average of three genuine independent experiments. Their harmonic moments agree through degree four and again at six. The first gap forces high angular frequencies.',
 ['spec18','Harmonic moments',slider17('mode18','Degree minus one',47,4)],
 ['orbit18','The 80-point control',slider17('angle18','Projection angle in degrees',90,28)],
 'The control consists of signed permutations of (3,1,0,0,0)/√10. It enters the real experiment alongside signed axes and the uniform sphere at squared radius 40/17. The dimension bound uses the full unitary orbit. It applies to invariant lower kernels and leaves list-specific tests available.');
 wire('mode1812 angle1812',()=>{
 let rows=data18.ang.slice(1),t=rows[k12('mode18')],X=x=>x18((x-1)/47),Y=y=>y18(y/.18);
 let s=dots17(X,Y,[1,8,16,24,32,40,48],[0,.04,.08,.12,.16],'Degree','normalized moment');
 for(let v of rows){
 let x=X(v[0]);s+=line(x,Y(v[4]),x,Y(v[1]),'#b5a6bb',2.3)+pt(x,Y(v[1]),3.6,V)+pt(x,Y(v[4]),2.6,G);
 }
 s+=point17(X(t[0]),Y(t[1]),V)+point17(X(t[0]),Y(t[4]),G);
 chart16('spec18',[[V,'Fictitious'],[G,'Real mixture']],s,[['Degree',t[0]],['Real',fmt(t[4],5)],['Difference',fmt(t[5],5)]]);
 let z=k12('angle18')*Math.PI/180,proj=(i,j)=>[2*Math.PI*i/5+z,4*Math.PI*i/5-z].map(a=>Math[j?'sin':'cos'](a)).reduce((p,q)=>p+q)/Math.sqrt(5);
 s=range(5).map(i=>line(277-138*proj(i,0),154-138*proj(i,1),277+138*proj(i,0),154+138*proj(i,1),'#ccd9d9',1.5)).join('');
 for(let i=0;i<5;i++)for(let j=0;j<5;j++)if(i!==j)for(let u of [-1,1])for(let v of [-1,1]){
 let x=d=>138*(3*u*proj(i,d)+v*proj(j,d))/Math.sqrt(10);
 s+=pt(277+x(0),154+x(1),4.8,[N,V,G,A,'#4281ae'][i]);
 }
 s+=tx(277,317,'Color indicates the coordinate of magnitude 3/√10',N,'middle',14);
 chart16('orbit18',[[N,'2D projection'],[G,'Actual matrices']],s,[['Points',80],['Actual price',fmt(18183/14450,5)],['Fictitious',fmt(.94-252/41905,5)]]);
 });
}
