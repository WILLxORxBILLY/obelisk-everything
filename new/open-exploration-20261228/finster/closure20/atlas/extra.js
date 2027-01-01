// Rounded displays. All rational source data and proofs ship alongside this file.
const block20=(x,y,w,h,c,a=1)=>'<rect x="'+x+'" y="'+y+'" width="'+w+'" height="'+h+'" fill="'+c+'" opacity="'+a+'"/>',
 span20=(n,f)=>Array.from({length:n+1},(_,j)=>f(j)),
 axes20=(X,Y,a,b,x,y)=>dots17(X,Y,a,b,x,y);
function audit20(){
 plate18(119,'Audit','Two repaired endpoint proofs bound the same price',
 'W is the ten-word law. D uses sixteen even signs. P uses projection axes. All three curves are attained. The teal band marks the interval with a global proof for W. Its small extensions are resolved in the next view.',
 ['phase20','Price relative to W',slider17('endpoint20','Multiplier × 1,000',190,125)],
 ['boxes20','Upper comparison • coverage',slider17('cover20','Initial test · full repair',1,1)],
 'Lines show the scaled price L. Outside the certified band these comparisons alone give no global ranking. The two exact model crossings are 7/172 and 1/6. Root counts describe closed spectral boxes and carry no probability weight.');
 wire('endpoint2012 cover2012',()=>{
 let j=k12('endpoint20'),k=j/1000,b=4*k/(1+4*k),X=x=>x18(x/.19),Y=y=>y18((y+.21)/.64);
 let s=block20(X(.125),24,X(.14)-X(.125),250,'#bde7db')+dots17(X,Y,[0,.04,.08,.12,.16,.19],[-.2,0,.2,.4],'κ','L − W');
 for(let [f,c] of [[u=>0,N],[u=>1.25*u-.175,V],[u=>.4-u,A]])s+=graph19(span20(190,i=>[i/1000,f(4*i/(1000+4*i))]),X,Y,j,c);
 for(let x of [7/172,1/6])s+=pt(X(x),Y(0),5,G);
 chart16('phase20',[[N,'W'],[V,'D'],[A,'P'],[G,'Crossings']],s,[['κ',fmt(k,3)],['D − W',fmt(1.25*b-.175,4)],['P − W',fmt(.4-b,4)]]);
 let full=k12('cover20'),a=263462,n=6283;
 s=tx(33,49,'269,745 unordered root pairs',N,'start',18)+block20(33,70,480,39,G)+block20(33+480*a/(a+n),70,480*n/(a+n),39,full?V:A);
 s+=tx(33,156,'Magnified tail   /   last 10,000 pairs by proof stage',N,'start',15);
 s+=block20(33,178,480,45,G)+block20(33+480*(1-n/10000),178,480*n/10000,45,full?V:A);
 s+=tx(117,254,'3,717 initial',G,'middle',15)+tx(362,254,full?'6,283 repaired':'6,283 open',full?V:A,'middle',15);
 chart16('boxes20',[[G,'First replay'],[full?V:A,full?'Supplement':'Unproved']],s,[['Passed',full?'269,745':'263,462'],['Open',full?0:6283],['Floor',full?'2⁻³⁵':'—']]);
 });
}
function extend20(){
 plate18(120,'Directed proof','A new tree at every weak leaf',
 'We raised the exterior floor at 1/8 from 2⁻³⁵ to 2⁻²⁴. The right panel shows the exact gain from adding mass to the distinguished site of any inverse column. It stays strict even if the original self mass vanishes.',
 ['hist20','Dyadic margin counts',slider17('floor20','Original bin exponent',35,28)],
 ['gain20','Additional size charge',slider17('probe20','Added mass in units a/h × 100',200,100)],
 'The lower certified endpoint is 1/8 − 2⁻²⁸. The upper endpoint is 7/50 + 2⁻³⁹. Right • the gain is measured in units a²/h, before multiplying by 200/43. The parabola is a conditional inequality on a putative first defeat.');
 wire('floor2012 probe2012',()=>{
 let X=x=>x18(x/35),Y=y=>y18(y/6.5),j=k12('floor20'),a=data20.hist,s=dots17(X,Y,[0,5,10,15,20,25,30,35],[0,2,4,6],'k at floor 2⁻ᵏ','log₁₀(1 + count)');
 for(let [i,c] of [[1,V],[2,G]])s+=graph19(a.map(v=>[v[0],Math.log10(1+v[i])]),X,Y,j,c);
 chart16('hist20',[[V,'Before'],[G,'After']],s,[['Exponent',j],['Before',a[j][1]],['After',a[j][2]]]);
 X=x=>x18(x/2);Y=y18;j=k12('probe20');let f=x=>2*x-x*x;
 s=dots17(X,Y,[0,.5,1,1.5,2],[0,.25,.5,.75,1],'Mass × h/a','extra charge')+graph19(span20(200,i=>[i/100,f(i/100)]),X,Y,j,G);
 chart16('gain20',[[G,'2x − x²']],s,[['x',fmt(j/100,2)],['Gain',fmt(f(j/100),4)],['Maximum',1]]);
 });
}
function top20(){
 plate18(121,'Finite obstruction','Eight actual pairs break the upper test',
 'The original six positive blocks cannot cover these rows at 1/6. One mixed adjugate and square term repairs the finite system. The two duals below bound the gain needed. Both fail common-population tests.',
 ['cut20','Trace and raw excess',slider17('row20','Pair index minus one',7,7)],
 ['repair20','Two dual contractions',slider17('fix20','Extra coefficient × 1,000',600,481)],
 'At a negative weighted excess no minorant of this class can work. The infimum coefficient on this finite problem lies strictly between 0.4814 and 0.4816. The second number uses an independently checked feasible primal. No global repair is inferred.');
 wire('row2012 fix2012',()=>{
 let a=data20.actual,j=k12('row20'),lo=Math.min(...a.map(v=>v[3]))-.1,hi=Math.max(...a.map(v=>v[3]))+.1,X=x=>x18((x-lo)/(hi-lo)),Y=y=>y18((y+.6)/3);
 let s=dots17(X,Y,span20(4,i=>+(lo+(hi-lo)*i/4).toFixed(2)),[-.5,0,.5,1,1.5,2],'Trace','excess');
 for(let v of a)s+=pt(X(v[3]),Y(v[9]),6,v[9]<0?A:G);
 let v=a[j];s+=tx(X(v[3]),Y(v[9])-12,'#'+(j+1),N,'middle',14);
 chart16('cut20',[[A,'Shortfall'],[G,'Surplus']],s,[['Pair',j+1],['Trace',fmt(v[3],4)],['Excess',fmt(v[9],5)]]);
 j=k12('fix20');X=x=>x18(x/.6);Y=y=>y18((y+.5)/.8);
 let sum=(d,x)=>1e3*d.reduce((q,v)=>q+v[2]*(v[0]===v[1]?1:2)*(v[9]-x*v[11]),0);
 s=dots17(X,Y,[0,.1,.2,.3,.4,.5,.6],[-.4,-.2,0,.2],'Coefficient','gap × 1,000');
 for(let [d,c] of [[a,V],[data20.dual,G]])s+=graph19(span20(600,i=>[i/1000,sum(d,i/1000)]),X,Y,j,c);
 chart16('repair20',[[V,'Initial dual'],[G,'Stronger dual']],s,[['Coefficient',fmt(j/1000,3)],['Initial',fmt(sum(a,j/1000),5)],['Stronger',fmt(sum(data20.dual,j/1000),5)]]);
 });
}
function bottom20(){
 plate18(122,'Lower obstruction','Degree three catches a false population',
 'The seven cuts pass all positive harmonics on the trace sphere. Their first two conditional moments even admit a common sphere model. The sharp cubic lower bound for independent draws detects the incompatibility.',
 ['harm20','Conditional harmonic blocks',slider17('degree20','Harmonic degree',15,3)],
 ['curve20','Sharp third moment',slider17('mean20','Mean cosine × 1,000',1000,570)],
 'The left graph uses a logarithmic scale for the two diagonal entries and the absolute mixed entry. Higher degrees pass by a uniform bound. On the right the type-1 witness falls below its tangent by more than one in unscaled units. The corrected inequality applies to iid draws.');
 wire('degree2012 mean2012',()=>{
 let a=data20.ang,j=k12('degree20'),X=x=>x18(x/15),Y=y=>y18(1+y/5),s=dots17(X,Y,[0,3,6,9,12,15],[-5,-4,-3,-2,-1,0],'Degree','log₁₀ magnitude');
 for(let [i,c] of [[1,G],[2,V],[3,A]])s+=graph19(a.map(v=>[v[0],Math.log10(v[i])/(i===3?2:1)]),X,Y,j,c);
 chart16('harm20',[[G,'00'],[V,'11'],[A,'|01|']],s,[['Degree',j],['11',fmt(a[j][2],5)],['Det.',a[j][4].toExponential(2)]]);
 j=k12('mean20');X=x=>x18(x/.72);Y=y=>y18(y/.45);
 let f=c=>3*c/17+17/14*Math.max(0,c>=.25?(c-3/17)*Math.sqrt(c):(3/4-3/17)*Math.sqrt(c)-.25)**2;
 let m=a[1][2],w=f(m)-1.014149424/(4.65**3);
 X=x=>x18(x);Y=y18;
 s=dots17(X,Y,[0,.25,.5,.75,1],[0,.25,.5,.75,1],'Mean cosine','third moment');
 s+=graph19(span20(1000,i=>[i/1000,f(i/1000)]),X,Y,j,G)+point17(X(m),Y(w),A);
 s+=line(X(m),Y(w),X(m),Y(f(m)),A,2)+tx(X(m)+12,Y(w)+25,'Type 1',A,'start',14);
 s+=block20(75,35,196,126,'#edf4f6')+tx(173,56,'Type 1   /   magnified',N,'middle',14);
 for(let [h,l,n,c] of [[81,'Minimum',f(m),G],[137,'Cut law',w,A]])s+=pt(91,h-4,4,c)+tx(104,h,l,N,'start',13)+tx(258,h,fmt(n,5),c,'end',14);
 s+=line(91,83,91,126,N,1)+tx(104,110,'Gap  '+fmt(f(m)-w,6),N,'start',13);
 chart16('curve20',[[G,'Sharp minimum'],[A,'False law']],s,[['Mean',fmt(j/1000,3)],['Minimum',fmt(f(j/1000),5)],['Raw deficit','> 1.014']]);
 });
}

function labels20(){
 plate18(123,'Native controls','Four fixed tags leave eight bits unresolved',
 'All pairs of rank-six and rank-eight cross matrices occur for the same ordered tags 1, 8, 2, 4. Color records the number of compatible profile tuples. The timeline uses earliest available starts from the declared origin.',
 ['matrix20','Cross matrices at both ranks',slider17('mask20','16 × rank-six mask + rank-eight mask',255,213)],
 ['access20','Distinct joint answers available',slider17('time20','Start horizon',859,511)],
 'All 256 answers use attained windows, with both internal hits at both ranks. These are profile possibilities. A resident bank has its own census. Even a complete displayed answer supplies no source receipt and forces no act.');
 wire('mask2012 time2012',()=>{
 let a=data20.m,j=k12('mask20'),r=a[j],s='',peak=Math.max(...a.map(v=>v[2]));
 for(let v of a){
 let x=134+17*v[1],y=19+17*v[0];
 s+=block20(x,y,16,16,v===r?A:G,v===r?1:.12+.88*Math.sqrt(v[2]/peak));
 if(v===r)s+=pt(x+8,y+8,3,N);
 }
 for(let i of [0,4,8,12,15])s+=tx(142+17*i,309,''+i,N,'middle',13)+tx(119,32+17*i,''+i,N,'end',13);
 s+=tx(270,13,'Rank eight',N,'middle',12)+tx(72,151,'Rank six',N,'middle',14);
 chart16('matrix20',[[G,'Multiplicity'],[A,'Selected pair']],s,[['Masks',r[0]+' / '+r[1]],['Tuples',r[2]],['Last start',r[7]]]);
 let X=x=>x18(x/859),Y=y=>y18(y/256);j=k12('time20');
 s=dots17(X,Y,[0,200,400,600,859],[0,64,128,192,256],'Last allowed start','answers');
 let stats=[];
 for(let [i,c] of [[3,V],[7,G]]){
 let b=a.map(v=>v[i]).sort((x,y)=>x-y),t=b.filter(v=>v<=j).length;stats.push(t);
 s+=series17([[0,0],...b.flatMap((v,k)=>[[v,k],[v,k+1]])],v=>X(v[0]),v=>Y(v[1]),c)+point17(X(j),Y(t),c);
 }
 chart16('access20',[[V,'Spacing 1'],[G,'Spacing 11']],s,[['Horizon',j],['Any overlap',stats[0]],['Disjoint',stats[1]]]);
 });
}
function chart20(){
 plate18(124,'Parent sums','Silence has a measurable cost on a faithful chart',
 'Select any four-bit cross mask. Internal pairs always hit. Six mixed masks require a larger faithful representation. Only the all-hit chart gives a central minus on reversing the two products.',
 ['edges20','Signed contact chart',slider17('hits20','Cross mask',15,3)],
 ['menu20','Five-axis menu minima',slider17('coef20','β × 1,000',499,140)],
 'The two-sum price L₂ uses independent draws at β = 7/50. The right plot optimizes over signs, weights and radii after adjoining the unique fifth axis. Both valuations are supplied. They do not manufacture the fifth profile or implement a sign reader.');
 wire('hits2012 coef2012',()=>{
 let j=k12('hits20'),v=data20.h[j],s='',m=[[120,62],[120,236],[410,62],[410,236]];
 for(let [i,k] of [[0,1],[2,3]])s+=line(...m[i],...m[k],V,4);
 for(let i=0;i<4;i++){let yes=(j>>i)&1;s+=line(...m[i>>1],...m[2+(i&1)],yes?G:'#cdd5db',yes?5:2)}
 for(let i=0;i<4;i++){let [x,y]=m[i];s+=pt(x,y,19,N)+tx(x,y+6,'pqrs'[i],'#ffffff','middle',18)}
 s+=tx(268,294,j===0?'Order sign   +1':j===15?'Order sign   −1':'No scalar order sign',N,'middle',17);
 chart16('edges20',[[V,'Parents'],[G,'Hit'],['#cdd5db','Silent']],s,[['Hits',v[1]],['Faithful dim.',v[4]],['L₂',v[4]===4?fmt(v[8]+Math.sqrt(v[7]),4):'Unavailable']]);
 let X=x=>x18(2*x),Y=y=>y18((y-.8)/.57),k=k12('coef20');
 s=dots17(X,Y,[0,.1,.2,.3,.4,.5],[.8,.94,1.1,1.2,1.33],'β','minimum L');
 let f=(n,b)=>Math.min(1+1/n,4/n+b);
 for(let [n,c] of [[3,V],[4,A],[5,G]])s+=graph19(span20(499,i=>[i/1000,f(n,i/1000)]),X,Y,k,c);
 chart16('menu20',[[V,'3 axes'],[A,'4 axes'],[G,'5 axes']],s,[['β',fmt(k/1000,3)],['Clique',v[6]>0?v[6]:'—'],['Selected L',v[6]>0?fmt(f(v[6],k/1000),4):'—']]);
 });
}
function selected20(){
 plate18(125,'Selected square','Two equal prices require different access',
 'The ten productive profiles are edges among five vertices. The five missing profiles are spokes from the center. At fixed word radius, W equality needs one fifth or all of the mass on those missing profiles.',
 ['net20','An attaining population',slider17('frac20','Complement mass × 200',200,40)],
 ['front20','Two exact conditional frontiers',''],
 'Spoke width and edge width show iid probability on unsigned axes. Each sign has half that mass. Teal optimizes all weights at word radius. Violet fixes uniform weights within each class and optimizes all radii. Neither contract is an occurrence law.');
 wire('frac2012',()=>{
 let t=k12('frac20')/200,a=data20.front,j=a.findIndex(v=>Math.abs(v[0]-t)<1e-9),r=a[j],m=[[268,158],...span20(4,i=>[268+125*Math.sin(i*2*Math.PI/5),158-125*Math.cos(i*2*Math.PI/5)])],s='';
 for(let i=0;i<6;i++)for(let k=i+1;k<6;k++){
 let w=i===0?r[k===1?6:k===2?7:8]:i===1?r[k===2?4:5]:0;
 s+=line(...m[i],...m[k],w>0?(i===0?V:G):'#d8e0e1',w>0?1+29*w:1.3);
 }
 for(let i=0;i<6;i++){let [x,y]=m[i];s+=pt(x,y,18,N)+tx(x,y+5,['0','36','67','96','99','100'][i],'#ffffff','middle',14)}
 chart16('net20',[[V,'Missing H'],[G,'Closure S']],s,[['Mass H',fmt(t,3)],['Main edge',fmt(r[4],4)],['Main spoke',fmt(r[6],4)]]);
 let X=x18,Y=y=>y18((y-.9)/1.31);
 s=dots17(X,Y,[0,.2,.4,.6,.8,1],[.94,1.2,1.5,1.8,2.1],'Mass in H','minimum L');
 s+=line(X(0),Y(.94),X(1),Y(.94),N,1.5);
 for(let [i,c] of [[1,G],[2,V]])s+=graph19(a.map(v=>[v[0],v[i]]),X,Y,j,c);
 chart16('front20',[[G,'Fixed radius'],[V,'Uniform classes']],s,[['W',.94],['Fixed radius',fmt(r[1],4)],['Uniform',fmt(r[2],4)]]);
 });
}

function frame20(){
 plate18(126,'Matched records','Conditioning moves the two prices in opposite directions',
 'Two five-axis frames share just one axis. Each attains W. Sampling a fresh frame twice exposes a cross price. The same effect on fifteen tag characters exactly balances the demicube cost of retaining a record.',
 ['fresh20','Retain or resample a frame',slider17('mix20','Probability of the second frame × 100',100,50)],
 ['balance20','Recovering public records',slider17('plane20','Mask-plane index minus one',95,7)],
 'Every point on the right uses the same 512 phases and one of the 96 recovering public planes. The four-slide sign stays fair throughout. The change in D plus 75/(4g) times the mean frame price change is zero, with g = 1016/625.');
 wire('mix2012 plane2012',()=>{
 let j=k12('mix20'),X=x18,Y=y=>y18((y-.9)/.9),g=1016/625,s=dots17(X,Y,[0,.25,.5,.75,1],[.94,1.2,1.5,1.75],'Frame mass','L');
 let b=span20(100,i=>[i/100,.94+2*g*i*(100-i)/10000]);
 s+=graph19(b,X,Y,j,G)+graph19([[0,.94],[j/100,.94],[1,.94]],X,Y,1,V);
 chart16('fresh20',[[G,'Resample'],[V,'Retain']],s,[['Mass',fmt(j/100,2)],['Resample',fmt(b[j][1],4)],['Retain',.94]]);
 let a=data20.prices.filter(v=>v[2]===16);j=k12('plane20');let r=a[j];
 X=x=>x18((x-1)/.24);Y=y=>y18((y-1.726)/.024);
 s=dots17(X,Y,[1,1.06,1.12,1.18,1.24],[1.73,1.735,1.74,1.745,1.75],'D','mean frame price');
 let pts=a.map(v=>[v[4],v[6]]).sort((p,q)=>p[0]-q[0]);
 s+=series17(pts,v=>X(v[0]),v=>Y(v[1]),N)+pts.map(v=>pt(X(v[0]),Y(v[1]),4.5,G)).join('')+point17(X(r[4]),Y(r[6]),A);
 chart16('balance20',[[G,'Eight price levels'],[A,'Selected plane']],s,[['Masks',r[0]+' / '+r[1]],['D',fmt(r[4],5)],['Mean',fmt(r[6],5)]]);
 });
}
