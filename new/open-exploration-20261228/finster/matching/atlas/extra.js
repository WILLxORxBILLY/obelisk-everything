// Curves use the committed rational ledgers, rounded here only for plotting.
const slider17=(id,t,n,i)=>label11(id+'12',t,n,i),
 board17=(id,t,control)=>title13(id,t,0,control),
 pair17=(x,y,r,s,z)=>line(x,y,r,s,z,3),
 dots17=(X,Y,a,b,x,y)=>xy13(X,Y,a,b,x+'   ·   vertical axis '+y),
 point17=(x,y,c)=>pt(x,y,6,c),
 series17=(a,x,y,c)=>path(a.map(v=>[x(v),y(v)]),c,2.7);
function wires17(){
 main.innerHTML=head('101   /   Odd cuts and the price of exact agreement','One compulsory bridge can change the price by 5/8',
 'Every vertex passes all local reuse checks. With fewer than one cycle’s worth of vertices even the joint wire checks can pass. Global agreement forces a single matching and changes the pooled demicube law.')+
 box(board17('cycles17','A unique perfect matching',slider17('length17','Cycle size index',5,2)),
 board17('pay17','Best independent price after repair',slider17('fault17','Mismatch units of 1/40',80,24)))+
 note('The graph shows exact agreement. The curves allow a budget of expected wire mismatches. Equal endpoint probabilities cost more than free ones. The price assumes a fresh draw of the whole selector, a uniform site and one of eight declared alignments. It measures a constrained experiment.');
 wire('length1712 fault1712',()=>{
 let r=[3,5,7,9,15,31][k12('length17')],d=k12('fault17')/40,rows=data17.wires.filter(v=>v[0]===r).sort((a,b)=>a[1]-b[1]),z=rows.find(v=>v[1]===d),s='';
 for(let sign of [-1,1]){
 let pts=range(r).map(i=>[280+sign*(151-101*Math.cos(2*Math.PI*i/r)),157+111*Math.sin(2*Math.PI*i/r)]);
 pts.forEach((p,i)=>s+=line(...p,...pts[(i+1)%r],i%2?G:'#c6d6d5',i%2?5:2));
 pts.forEach(([x,y],i)=>s+=pt(x,y,r>=15?6:11,i?G:N));
 }
 s+=line(230,157,330,157,red13,5)+tx(280,132,'Forced',red13)+tx(280,307,'Odd cut requires bridge probability 1',N);
 chart16('cycles17',[[G,'Matched'],[red13,'Bridge'],[N,'Attachment']],s,[['Cycle size',r],['Local bridge', '1/'+(r+1)],['Exact price','1.565']]);
 let X=x=>58+473*x/2,Y=y=>274-250*(y-.9)/.7;
 s=dots17(X,Y,[0,.5,1,1.5,2],[.94,1.1,1.25,1.4,1.565],'Expected mismatches','price L');
 for(let [j,c] of [[2,V],[3,G]])s+=series17(rows,v=>X(v[1]),v=>Y(v[j]),c)+point17(X(d),Y(z[j]),c);
 chart16('pay17',[[V,'Equal marginals'],[G,'Free marginals']],s,[['Budget',fmt(d,3)],['Equal',fmt(z[2],5)],['Free',fmt(z[3],5)]]);
 });
}
function readings17(){
 main.innerHTML=head('102   /   Thirty actual matrix probes','Removing any one reference can hide a price difference',
 'For each omission two admissible trace-four matrices have identical responses to all other references. The signs of their linear readings explain the ambiguity. Each reference price uses the square of that reading.')+
 box(board17('rows17','Two shapes, twenty-nine ties',slider17('omit17','Omitted index minus one',29,14)),
 board17('gap17','Price difference at the omitted setting','<small>Thirty exact rational counterexamples</small>'))+
 note('All thirty simultaneous prices identify a trace-four shape. The gap is often below 10⁻¹³⁰ for this particular construction. It requires exact observations and the same retained shape throughout the test. Minimality is under deletion from this menu.');
 wire('omit1712',()=>{
 let a=data17.readings,j=k12('omit17'),r=a[j],s='';
 range(30).forEach(i=>{let x=37+(i%6)*82,y=24+58*Math.floor(i/6),c=i===j?red13:i+1>=r[1]&&i+1<=r[2]?V:G;
 s+=rect11(x,y,76,50,c,4)+tx(x+38,y+31,i+1,'white','middle',17)});
 s+=tx(280,327,'Reference index in the exact polynomial chart',N);
 chart16('rows17',[[V,'Opposite readings'],[G,'Equal readings'],[red13,'Price differs']],s,[['Omit',j+1],['Ties',29],['Other prices','Identical']]);
 let X=i=>58+473*(i-1)/29,Y=y=>274-(y+134)*25;
 s=dots17(X,Y,[1,5,10,15,20,25,30],[-134,-132,-130,-128,-126,-124],'Omitted index','floor of log₁₀ absolute gap');
 a.forEach((v,i)=>{let c=j===i?red13:G;s+=line(X(i+1),274,X(i+1),Y(v[4]),c,2)+pt(X(i+1),Y(v[4]),i===j?7:4,c)});
 chart16('gap17',[[G,'Exact exponent'],[red13,'Selected']],s,[['Gap exponent',r[4]],['Offset exponent',r[3]],['Rank',4]]);
 });
}
function inverse17(){
 main.innerHTML=head('103   /   Inverse coupling at the first strict defeat','A common perfect matching would amplify the excess',
 'Any inclusion-minimal cheaper support would carry a matching whose dependent pair price has n times the negative excess of independent sampling. The matched pairs are an auxiliary test. The original price still uses independent draws.')+
 box(board17('cut17','Why odd cuts matter','<small>Six vertices with prescribed edge probabilities</small>'),
 board17('harm17','Three bounds on the saving',slider17('size17','Size index',30,10)))+
 note('Two triangles of half-edges violate the odd cut even though all degrees are one. The graph below them is a legal perfect matching. The right panel uses abstract paired Gram matrices that saturate the reciprocal bound. The two tightest curves nearly coincide. Their ratio is shown below. No physical saving has been found.');
 wire('size1712',()=>{
 let s='',j=k12('size17'),r=data17.inv[j];
 for(let ok of [0,1]){
 let y=81+153*ok,p=[[176,y],[271,y-47],[271,y+47],[354,y-47],[354,y+47],[449,y]],c=ok?G:red13;
 s+=tx(16,y+5,ok?'One matching':'No matching',c,'start',14)+line(313,y-67,313,y+67,N,1.3,'4 3');
 for(let [a,b]of(ok?[[0,5],[1,2],[3,4]]:[[0,1],[0,2],[1,2],[3,4],[3,5],[4,5]]))s+=pair17(...p[a],...p[b],c);
 p.forEach(([x,t])=>s+=pt(x,t,8,c));s+=tx(510,y+5,ok?'1':'0',c)
 }
 s+=tx(277,319,'Crossing weight shown at right',N);
 chart16('cut17',[[red13,'Fails'],[G,'Passes'],[N,'Odd cut']],s,[['Degree',1],['Required','≥ 1'],['Failed cut',0]]);
 let X=x=>58+473*(x-4)/60,Y=y=>274-250*y/8;
 s=dots17(X,Y,[4,16,32,48,64],[8,6,4,2,0],'Support size n','−log₁₀ saving');
 for(let [i,c]of [[2,A],[4,V],[3,G]])s+=series17(data17.inv,v=>X(v[0]),v=>Y(-Math.log10(v[i])),c)+point17(X(r[0]),Y(-Math.log10(r[i])),c);
 chart16('harm17',[[A,'Diagonal'],[V,'Matching'],[G,'Reciprocal']],s,[['Size',r[0]],['Tight bound',r[3].toExponential(2)],['Match / tight',fmt(r[4]/r[3],5)]]);
 });
}

function graph17(){
 main.innerHTML=head('104   /   A sharp no-go for separate edge payments','A common conflict graph still loses part of the price',
 'The contact table contains ten signed axes and sixteen demicube directions. Toggle between graphs at the sharp certificate ceiling and the desired threshold. The required number of edges jumps beyond the available budget.')+
 box(board17('edges17','Which contacts must be paid?',slider17('test17','Ceiling 0 or target 1',1,1)),
 board17('rate17','How much incidence is needed?','<small>W–D cross price equals .21 plus the charge on agreement</small>'))+
 note('The full price is known on this 26-point set. Reducing it to a random collection of separately paid conflicts loses exactly 829/30350 at the actual charge. The charge can be varied in the test. Only 2.5 is asserted to be the physical value.');
 wire('test1712',()=>{
 let j=k12('test17'),a=j?data17.inc:data17.wood,n=j?25:22,s='',price=j?.94:554/607,cap=200/(price-.21+Math.sqrt((8.14-price)*(10.315-price)));
 a.forEach(([i,k,m,h,on])=>{let x=59+29*k,y=26+26*i;
 s+=rect11(x,y,26,23,on?G:h?'#aed9d2':'#e8eeee',2);
 if(!i)s+=tx(x+13,20,m,N,'middle',11);
 if(!k)s+=tx(x-7,y+17,(i<5?'+':'−')+(i%5+1),N,'end',13)});
 s+=tx(279,315,'Rows are axes    ·    columns are D masks',N);
 chart16('edges17',[[G,'Used'],['#88b9ae','Available'],['#d3dfde','No edge']],s,[['Price test',fmt(price,5)],['Required',n],['Budget',fmt(cap,3)]]);
 let X=x=>58+473*x/3;
 s=xy13(X,y=>y,[0,.5,1,1.5,2,2.5,3],[],'Agreement charge τ for the target price .94');
 let list=[[1.46,'Exact joint threshold',G],[2.5,'Physical value',N],[25/80*(.73+1.5*Math.sqrt(30)),'Graph threshold',red13]];
 list.forEach(([v,t,c],k)=>{let y=51+83*k;s+=tx(66,y,t,c,'start',15)+rect11(58,y+12,X(v)-58,14,c,3)+tx(X(v),y,fmt(v,4),c,'end',15)});
 chart16('rate17',[[G,'Sufficient jointly'],[N,'Actual'],[red13,'Too high']],s,[['Edges',80],['Joint price','.94'],['Graph ceiling','554/607']]);
 });
}
function dual17(){
 main.innerHTML=head('105   /   One negative direction on the W and D table','One sector mass recovers the whole contact price',
 'Hold the conditional weights uniform to attain the minimum at each sector mass. The remaining centered quadratic is strictly positive. Only the mass division between the two configurations has negative curvature.')+
 box(board17('mass17','Occupation and price',slider17('mix17','Mass step out of 128',128,38)),
 board17('dualball17','The three-vertex lower certificate',slider17('outer17','Outer step out of 128',128,46)))+
 note('Left · Redrawing a sector and keeping it fixed for both slots give different experiments. Right · The lower envelope of the two quadratic costs equals the corrected interpolation through three vertices. Both endpoints attain .94. Imbalances inside the sixteen complementary frame pairs are invisible in this price.');
 wire('mix1712 outer1712',()=>{
 let a=data17.power,r=a[k12('mix17')],b=a[k12('outer17')],s='',X=x=>58+473*x,Y=y=>274-250*(y-.9)/.35;
 s=dots17(X,Y,[0,.25,.5,.75,1],[.94,1,1.1,1.2],'Mass on W','price L');
 s+=series17(a,v=>X(v[1]),v=>Y(.94+v[7]),G)+line(X(0),Y(.94),X(1),Y(.94),V,2.6,'6 4')+line(X(r[1]),Y(.94+r[7]),X(r[1]),Y(.94),N,1.6)+point17(X(r[1]),Y(.94+r[7]),G)+point17(X(r[1]),Y(.94),V);
 chart16('mass17',[[G,'Fresh sector'],[V,'Shared sector']],s,[['W mass',fmt(r[1],4)],['Fresh',fmt(.94+r[7],5)],['Shared','.94']]);
 Y=y=>274-250*y/1.1;
 s=dots17(X,Y,[0,.25,.5,.75,1],[0,.26,.52,.78,1.04],'Outer coordinate t','excess');
 for(let [k,c] of [[2,'#93aaa9'],[3,'#93aaa9'],[5,A],[4,G]])s+=series17(a,v=>X(v[1]),v=>Y(v[k]),c);
 s+=line(X(b[1]),Y(b[4]),X(b[1]),Y(b[5]),N,2)+point17(X(b[1]),Y(b[4]),N);
 for(let i of [0,64,128])s+=pt(X(a[i][1]),Y(a[i][4]),4.8,G);
 chart16('dualball17',[['#93aaa9','Branches'],[A,'Chord'],[G,'Exact envelope']],s,[['Chord',fmt(b[5],5)],['Loss',fmt(b[6],5)],['Lower',fmt(b[4],5)]]);
 });
}
function modes17(){
 main.innerHTML=head('106   /   Indefinite curvature on the four-sphere','Why no bounded correction works on all rotations',
 'A kink in the actual price creates negative spherical harmonics of arbitrarily high degree. The required squared radius grows like the inverse square root of the allowed error, even if the feature space can grow.')+
 box(board17('kink17','One spectrum, every cosine',slider17('window17','Zoom power',7,2)),
 board17('neg17','Negative coefficient mass',slider17('deg17','Degree minus four',252,76)))+
 note('The left plot rescales the excess over the constant .14 by the angular window h. Its symmetric second difference is linear to first order. Every bounded correction would force order h³ᐟ². The right panel sums the negative coefficient magnitudes from degree four, using exact rational data.');
 wire('window1712 deg1712',()=>{
 let h=2**(-k12('window17')),X=x=>58+473*(x+1)/2,Y=y=>274-250*y/(4.4*(1+h)),s='';
 s=dots17(X,Y,[-1,-.5,0,.5,1],[0,1,2,3,4],'Cosine divided by h','(C − .14) / h');
 s+=path(range(101).map(j=>{let x=j/50-1;return[X(x),Y(4*Math.max(0,x+h*x*x))]}),G,3);
 s+=line(X(-1),Y(0),X(1),Y(4*(1+h)),V,1.7,'5 4')+line(X(0),Y(0),X(0),Y(2*(1+h)),red13,2.5)+point17(X(0),Y(2*(1+h)),red13);
 chart16('kink17',[[G,'Physical price'],[V,'Chord'],[red13,'Midpoint gap']],s,[['Window h',fmt(h,5)],['Scaled gap',fmt(2*(1+h),4)],['Raw gap',fmt(2*h*(1+h),5)]]);
 let u=data17.circle,r=u[k12('deg17')],top=Math.ceil(u[u.length-1][4]);
 X=x=>58+473*(x-4)/252;Y=y=>274-250*y/top;
 s=dots17(X,Y,[4,64,128,192,256],[0,top/4,top/2,3*top/4,top],'Harmonic degree','total negative mass');
 s+=series17(u,v=>X(v[0]),v=>Y(v[4]),V)+point17(X(r[0]),Y(r[4]),G);
 chart16('neg17',[[V,'Cumulative mass'],[G,'Selected']],s,[['Degree',r[0]],['Mass',fmt(r[4],4)],['Negative rank', r[5].toLocaleString('en-US')]]);
 });
}
