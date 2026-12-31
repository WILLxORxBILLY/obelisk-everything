// The labels are exact results. Browser interpolation is for reading only.
const k12=x=>+el(x+'12').value, curve12=(X,Y,a,b,f,color,style='')=>path(range(201).map(i=>{let x=a+(b-a)*i/200;return [X(x),Y(f(x))]}),color,2.8,style),
ring12=(n,x,y,r)=>range(n).map(i=>[x+r*Math.sin(2*Math.PI*i/n),y-r*Math.cos(2*Math.PI*i/n)]),
edge12=(pts,a,b,c,w=2)=>line(...pts[a],...pts[b],c,w),
dots12=(pts,c=N)=>pts.map(([x,y],i)=>pt(x,y,14,c)+tx(x,y+5,i,'white')).join(''),
tags12=(a)=>'<div class="key8">'+a.map(([c,s])=>long11('● '+s,c)).join('　')+'</div>',
pick12=(i,a,j=0)=>'<select aria-label="Choose a case" id="'+i+'12">'+a.map((s,k)=>'<option value="'+k+'" '+(k==j?'selected':'')+'>'+s+'</option>').join('')+'</select>',
read12=(id,v)=>el(id+'12').innerHTML=v,
slot12=id=>'<div id="'+id+'12"></div>',
band12=(y,v,w,c,t)=>rect11(194,y,302,23,'#eff3f2',4)+rect11(194,y,302*v/w,23,c,4)+tx(178,y+17,t,N,'end',15)+tx(551,y+17,fmt(v,3),c,'end',14);
function depth12(){
 const u=(Math.sqrt(445)-20)/45,v=(Math.sqrt(13)-2)/9,ph=data12.phase;
 main.innerHTML=head('68   /   Finite extensions','Six draws can hide an impossible law',
 'At the false price minimum, every pair in a shuffled six-tuple can have the prescribed angles. A seventh slot forces too many repeated directions. Six isolated algebraic angles change the maximum order.')+
 box('<h2>Maximum exchangeable order</h2><div class=row>'+pick12('depth',['False minimum','Split witness',...ph.map((t,i)=>'Root '+(i+1)+' · '+fmt(t[0],8))])+slot12('dl')+'</div>'+slot12('steps'),
 '<h2>Contact graph on distinct directions</h2>'+tags12([[V,'Negative cosine'],[gray,'Small positive cosine']])+slot12('graph'))+
 note('The graph attains the independent minimum on the allowed contact set, with equal masses. The cheaper pair law fixes different masses. The two endpoints ℓ = 0 and 1/5 extend indefinitely after a shared random rotation.');
 wire('depth12',()=>{
 let j=k12('depth'),[l,n,e]=j<2?[j?1/9:(7-2*Math.sqrt(5))/29,6,'01 23']:ph[j-2],m=j<2?5:6,
 X=t=>55+2360*t,Y=y=>255-54*(y-5),s='';
 for(let i=5;i<=8;i++)s+=line(55,Y(i),527,Y(i))+tx(39,Y(i)+5,i);
 for(let i=0;i<=4;i++)s+=tx(X(i/20),289,fmt(i/20,2));
 for(let [a,b,k] of [[0,u,7],[u,v,6],[v,.2,5]])s+=line(X(a),Y(k),X(b),Y(k),G,4)+(b<.2?pt(X(b),Y(k),4,G):'');
 for(let [x,y] of ph)s+=line(X(x),Y(6),X(x),Y(y),V,1.4,'3 3')+pt(X(x),Y(y),5,V);
 s+=line(X(l),39,X(l),274,A,1.8,'3 4')+pt(X(l),Y(n),7,A)+tx(282,321,'Contact cosine  ℓ')+tx(50,29,'Generic intervals',G,'start',15)+tx(525,29,'Isolated extensions',V,'end',15);
 read12('dl','ℓ = '+fmt(l,7));
 let p=(1-5*l*l)/(10*(1-l)*(1+3*l)),pair=Q11(l);
 read12('steps',svg(330,s)+stats([['Last possible',n],['First impossible',n+1],['Pair price',fmt(pair,6)]]));
 let pts=ring12(m,155,158,119);s='';
 for(let i=0;i<m;i++)for(let k=i+1;k<m;k++){let bad=e.includes(''+i+k);s+=edge12(pts,i,k,bad?V:L,bad?4:1.6)}
 s+=dots12(pts);
 for(let i=0;i<m;i++)for(let k=0;k<m;k++){
 let x=Math.min(i,k),y=Math.max(i,k);
 s+=rect11(343+i*31,158-15.5*m+31*k,29,29,x==y?N:e.includes(''+x+y)?V:'#d2e2e5',3)}
 s+=tx(155,315,'One feasible graph')+tx(343+15.5*m,315,'Gram signs');
 read12('graph',svg(330,s)+stats([['Pair collision',fmt(p,5)],['IID minimum', '1/'+m],['IID price',fmt(.14*((1+l)/(1-l))**2+8/(m*(1-l)),6)]]));
 });
}
function reuse12(){
 main.innerHTML=head('67   /   Two laws with identical triples','The fourth draw detects a varying price',
 'On one signed axis, choose a bias once, then draw signs independently given that bias. In blue the magnitude is fixed. In violet it fluctuates. Every labelled triple has the same probability in both experiments.')+
 box('<h2>Probability of each sign sequence</h2><div class=row>'+pick12('slots',['One draw','Two draws','Three draws','Four draws'],3)+tags12([[B,'Fixed magnitude'],[V,'Variable magnitude']])+'</div>'+slot12('bars'),
 '<h2>Shared bias and two disjoint collisions</h2>'+slot12('four'))+
 note('Fourth order is necessary to detect this conditional variation. It does not replace the test of extendibility to every order. The two examples each admit the same mean collision rate under a single population.');
 wire('slots12',()=>{
 let n=k12('slots')+1,m=2**n,s='',tv=0;
 for(let i=0;i<m;i++){
 let word=i.toString(2).padStart(n,'0'),k=word.split('1').length-1,a=(4**k+4**(n-k))/(2*5**n),b=.64/m+((!k||k==n)?.18:0),x=43+(i+.5)*492/m,h=1250/Math.max(1,5-n);
 tv+=Math.abs(a-b)/2;
 for(let [y,c,j] of [[a,B,-1],[b,V,1]])s+=rect11(x+j*92/m-75/m,301-h*y,150/m,h*y,c,1);
 s+='<text transform="translate('+(x+4)+',312)rotate(90)" font-size="13" fill="'+gray+'">'+word.replaceAll('1','+').replaceAll('0','−')+'</text>'}
 s+=line(41,301,540,301)+tx(36,302,'0',gray,'end')+tx(36,56,fmt(250/(1250/Math.max(1,5-n)),1),gray,'end')+line(41,51,540,51,L,1,'3 3');
 read12('bars',svg(366,s)+stats([['Slots',n],['Sequences',m],['Total variation',fmt(tv,5)]]));
 let t='';
 for(let [a,xc,c] of [[[[-.6,.5],[.6,.5]],139,B],[[[-1,.18],[0,.64],[1,.18]],422,V]]){
 t+=line(xc-107,167,xc+107,167)+tx(xc,32,'Bias distribution',c);
 for(let [x,y] of a)t+=line(xc+96*x,167,xc+96*x,167-y*153,c,3)+pt(xc+96*x,167-y*153,7,c)+tx(xc+96*x,192,x,c)+tx(xc+96*x,151-y*153,fmt(y,2),c)}
 read12('four',svg(208,t)+table(['Observable','Fixed','Variable'],[['Collision','17/25','17/25'],['Mean price','5.58','5.58'],['Two collisions','289/625','325/625'],['Covariance','0','36/625']],3)+note('Compare slots 1–2 and 3–4. Their collision indicators have covariance equal to the variance of the conditional collision probability.'));
 });
}
function frame12(){
 main.innerHTML=head('69   /   December 21 · Beal transport','A triangle that no common frame can hold',
 'Each signed Pauli axis carries an edge label. Three edges at one center share a frame. Three sides of a triangle compare pairwise just as well, yet no frame contains all three. The native triple sum detects the difference.')+
 box('<h2>Two ways to pass the pair test</h2>'+tags12([[G,'One frame'],[V,'No common frame']])+slot12('edges'),
 '<h2>Sharp finite leakage bounds</h2><div class=row>'+pick12('bias',['Entry · 50/203','Entry · 4/13','Occupation · 0','Limit · 1/7'])+label11('slotsB12','Slots above 6',294,24)+'</div>'+slot12('rates'))+
 note('Select one held frame at the occupation clock, then sample inside it. Uniform occupation attains both bounds at six slots and positive multiples of fifteen. No finite order forces the correct triple law. Infinite extension recovers the six directing frames.');
 wire('bias12 slotsB12',()=>{
 let n=k12('slotsB')+6,bias=[50/203,4/13,0,1/7][k12('bias')],b=5*(1-bias)/6,q=.6/(1+Math.sqrt(1.2/b-.8)),C=.8/(.3-q+1.5*q*q),f=1.5*q*(1-q)**2,s='';
 for(let i=0;i<2;i++){let x=140+280*i,p=ring12(6,x,159,112);
 for(let a=0;a<6;a++)for(let j=a+1;j<6;j++)s+=edge12(p,a,j,L,1);
 for(let [a,j] of (i?[[0,1],[1,2],[0,2]]:[[0,1],[0,2],[0,3]]))s+=edge12(p,a,j,i?V:G,5);
 s+=dots12(p)+tx(x,317,i?'Sum = 0':'Sum ≠ 0',i?V:G,'middle',18)}
 read12('edges',svg(350,s)+stats([['Comparing triples',80],['Stars',60],['Triangles',20]]));
 let F=x=>C*f*x/((x-1)*(x-2)),X=x=>48+Math.log(x/6)*122,Y=y=>274-y*239;
 s='';for(let j=0;j<=4;j++)s+=line(48,Y(j/4),527,Y(j/4))+tx(39,Y(j/4)+5,fmt(j/4,2),gray,'end',12);
 for(let j of [6,15,30,60,120,300])s+=tx(X(j),300,j);
 for(let [fn,c] of [[x=>C/x,N],[F,V]])s+=curve12(X,Y,6,300,fn,c)+pt(X(n),Y(fn(n)),5,c);
 s+=line(X(n),32,X(n),274,A,1.3,'3 4')+tx(278,331,'Exchangeable slots · log scale');
 read12('rates',tags12([[N,'Whole tuple lacks a frame'],[V,'First three form a triangle']])+svg(338,s)+stats([['Slots',n],['Whole tuple ≤',fmt(C/n,5)],['First three ≤',fmt(F(n),5)]]));
 });
}

function contact12(){
 main.innerHTML=head('73   /   Mixed determinants','A high mark can reserve a whole ray',
 'Sixteen admissible Pauli translates have nonnegative centered product only on the same ray. For two separated determinant marks the shared load z prices every cross contact. The sign payment is exact. The full action has additional terms.')+
 box('<h2>The sharp simplex allocation</h2><div class=row>'+label11('ratio12','High to low mass · percent',50,4)+slot12('ratioText')+'</div>'+slot12('rays'),
 '<h2>Cost of the shared load</h2>'+tags12([[G,'Simultaneous payment'],[V,'Low pairs only']])+slot12('paid'))+
 note('Here g = √det X takes values 0.2 and 0.4. Low determinant-weighted mass is one in these units. At equal ordinary mass p at both marks, the ratio is 400%. With the rest singular, every law through p = 0.08195 is strictly excluded.');
 wire('ratio12',()=>{
 let m=k12('ratio')/100,a=(5979-3*Math.sqrt(3224649))/925,d=256*(.03986*a-.01818-.004625*a*a)/a**4-3.25,w=.4234/.08-3.25,
 z=Math.max(0,(1-15*m*w/d)/16),pts=ring12(16,196,186,141),s='';
 read12('ratioText',fmt(m*100,0)+'%');
 for(let i=0;i<16;i++)for(let j=i+1;j<16;j++)s+=edge12(pts,i,j,'#dbe5e6',.85);
 for(let [i,[x,y]] of pts.entries()){
 let q=i?(1-z)/15:z;
 if(!i)s+=pt(x,y,13+21*Math.sqrt(m),A,'High mark');
 if(q)s+=pt(x,y,42*Math.sqrt(q),G,'Low load '+fmt(q,6))}
 for(let i=0;i<16;i++)for(let j=0;j<16;j++)s+=rect11(382+i*10,102+j*10,9,9,i==j?G:'#e8dbf0',1);
 s+=tx(461,85,'Sign matrix',N)+tx(461,289,'Diagonal +',G)+tx(461,310,'Elsewhere −',V)+tx(195,190,'16 directions',N,'middle',18);
 read12('rays',svg(361,s)+tags12([[A,'High ray'],[G,'Low mass']])+stats([['Low on first',fmt(z,5)],['Each other ray',fmt((1-z)/15,5)],['High load',fmt(m,2)]]));
 let Q=x=>d*(x*x+(1-x)**2/15),F=x=>Q(x)+2*m*w*x,lo=d/16-.002,hi=Math.max(F(0),F(1/16))+.002,X=x=>72+7200*x,Y=y=>284-247*(y-lo)/(hi-lo);
 s='';
 for(let i=0;i<=4;i++){
 let y=lo+(hi-lo)*i/4;
 s+=line(72,Y(y),522,Y(y))+tx(62,Y(y)+5,fmt(y,4),gray,'end',13)+tx(X(i/64),308,i?i+'/64':'0')}
 s+=curve12(X,Y,0,1/16,Q,V,'5 4')+curve12(X,Y,0,1/16,F,G)+pt(X(z),Y(F(z)),6,A)+pt(X(1/16),Y(d/16),5,V)+tx(295,340,'Low mass on the high ray   z');
 read12('paid',svg(362,s)+stats([['Square only',fmt(d/16,6)],['Joint gain',fmt(F(z),6)],['Extra',fmt(F(z)-d/16,6)]]));
 });
}

function mixed12(){
 main.innerHTML=head('71   /   Independent populations · unrestricted spectra in a common splitting','Two whole classes miss the crossing',
 'At κ = 7/172 the normalized price of W and D is 0.94. The certified lower bounds below include cross terms even when the spectrum, orientation and type of a draw are dependent.')+
 box('<h2>One fixed tensor factorization</h2>'+label11('both12','Two indefinite factors · percent',100,22)+slot12('tensor'),
 '<h2>One fixed reducing two-plane</h2>'+label11('mean12','Clamped block mean × 100',200,100)+slot12('blocks'))+
 note('The tensor curve is an analytic lower bound. The block heatmap samples a rational lower envelope. The uniform block floor 0.99 follows from 28 exact Bernstein boxes. Neither floor is claimed sharp. Arbitrary populations outside these classes remain open.',true);
 wire('both12 mean12',()=>{
 let x=k12('both')/100,a=k12('mean')/100,X=t=>57+462*t,Y=v=>304-468*(v-.89),F=t=>(917+7*(2-9*t)**2)/900,s='';
 for(let v of [1,1.1,1.2,1.3,1.4])s+=line(57,Y(v),519,Y(v))+tx(44,Y(v)+5,fmt(v,1),gray,'end');
 for(let i=0;i<=5;i++)s+=tx(X(i/5),325,fmt(i/5,1));
 s+=curve12(X,Y,0,1,F,G)+line(57,Y(.94),519,Y(.94),A,2,'6 3')+tx(508,Y(.94)-9,'W and D   0.94',A,'end')+pt(X(2/9),Y(917/900),6,N)+pt(X(x),Y(F(x)),6,G)+tx(274,355,'Probability of two indefinite factors');
 read12('tensor',svg(373,s)+stats([['Probability',fmt(x,2)],['Bound',fmt(F(x),5)],['Uniform floor','917/900']]));
 let f=(p,u)=>.525*p*p+u*u/4+(p+u?5*p*p*u/(5*p+8*u):0),b=(i,r)=>f(i*a*a,4*r)+f(i*(2-a)**2,4*(1-i-r)),
 palette=['#085a58','#299083','#76b4a2','#c3e1c8','#ededdb','#edc780','#cd8738'],s0=48,t=1e5;s='';
 for(let i=0;i<=s0;i++)for(let j=0;j<=s0-i;j++){
 let y=i/s0,r=j/s0,v=b(y,r);t=Math.min(t,v);
 s+=pt(235+178*(2*r+y-1),316-y*276,3.95,palette[[1.07,1.15,1.3,1.6,2,3].filter(q=>q<v).length],fmt(v,6))}
 s+=tx(235,18,'Both blocks indefinite',N)+tx(55,344,'Second +',N)+tx(412,344,'First +',N);
 for(let i=0;i<7;i++)s+=rect11(450,64+i*31,20,29,palette[i])+tx(479,84+i*31,['≤ 1.07','≤ 1.15','≤ 1.30','≤ 1.60','≤ 2','≤ 3','> 3'][i],gray,'start',13);
 read12('blocks',svg(373,s)+stats([['Block mean',fmt(a,2)],['Grid minimum',fmt(t,5)],['Proved floor','0.99']]));
 });
}

function compact12(){
 main.innerHTML=head('72   /   Whole populations','What the diagonal puts back',
 'A balanced list of W or D atoms looks cheaper when two different indices are required. Give the same list independent draws and its saving disappears. Conditional sampling preserves cross terms and controls the remaining error.')+
 box('<h2>Excess after compact normalization</h2><div class=row>'+label11('mult12','Copies beyond one',24,3)+'</div>'+slot12('biasK'),
 '<h2>Finite price test · worst-case error</h2><div class=row>'+label11('cells12','Subdivisions above one',49,11)+'</div>'+slot12('mesh'))+
 note('The right plot gives error bounds, not computed optima. Each face has 15 free coordinates. A finite sign proof at a single size gives an approximate global result. Exact optimality still requires a uniform sign argument.',true);
 wire('mult12 cells12',()=>{
 let r=1+k12('mult'),h=1+k12('cells'),X=x=>58+(x-1)*19,Y=y=>49-y*2600,s='';
 for(let i=0;i<5;i++)s+=line(58,Y(-.02*i),514,Y(-.02*i))+tx(51,Y(-.02*i)+4,fmt(-.02*i,2),gray,'end',12);
 for(let i of [1,5,10,15,20,25])s+=tx(X(i),313,i);
 for(let [n,b,c] of [[10,.8,B],[16,75/98,V]]){
 let f=x=>-b/(n*x-1);s+=path(range(25).map(i=>[X(i+1),Y(f(i+1))]),c,2.6)+pt(X(r),Y(f(r)),6,c)}
 s+=line(58,Y(0),514,Y(0),G,3)+tx(509,36,'IID',G,'end')+tx(280,342,'Equal copies of each atom');
 read12('biasK',tags12([[B,'W without replacement'],[V,'D without replacement']])+svg(355,s)+stats([['W excess',fmt(-.8/(10*r-1),6)],['D excess',fmt(-75/98/(16*r-1),6)],['IID excess','0']]));
 let q=x=>64*x**15,U=x=>2.72/q(x),T=x=>206.4/(q(x)*x*x);
 X=x=>50+277*Math.log10(x);Y=x=>50-7.5*Math.log10(x);s='';
 for(let i of [0,7,14,21,28])s+=line(50,Y(10**-i),521,Y(10**-i))+tx(44,Y(10**-i)+5,-i,gray,'end');
 for(let i of [1,2,4,8,16,32,50])s+=tx(X(i),313,i);
 s+=tx(46,27,'log₁₀ error',N,'start')+curve12(X,Y,1,50,U,V,'4 4')+curve12(X,Y,1,50,T,G)+line(X(h),49,X(h),294,A,1.5,'4 4')+pt(X(h),Y(Math.min(U(h),T(h))),6,A)+tx(286,342,'Subdivisions per coordinate · log scale');
 read12('mesh',tags12([[V,'One cell'],[G,'Stratified on 32 faces']])+svg(355,s)+stats([['Subdivisions',h],['Support limit',q(h).toExponential(3)],['Error bound',Math.min(U(h),T(h)).toExponential(3)]]));
 });
}

function proof12(){
 let rows=data12.boxes,m=rows.length,idx=rows.findIndex(t=>t[0]==269394);
 main.innerHTML=head('70   /   Independent upper comparison · κ = 7/50','The final 6,283 pairs of spectral boxes',
 'The original partial replay and the exterior-cube supplement form a disjoint cover. The comparison and its rigidity conclusion apply from 1/8 through 7/50. The lower crossing at 7/172 is separate.')+
 box('<h2>All 734 × 734 base pairs</h2>'+tags12([[G,'Report 65'],[V,'Report 70'],[A,'Selected pair']])+'<canvas id=map12 width=734 height=734 style="width:100%;max-width:455px;display:block;margin:0 auto;cursor:crosshair"></canvas><small>Choose a location for the nearest supplementary pair. Both orders are shown.</small>',
 '<h2>Supplementary tree ledger</h2><div class=row>'+label11('pick12','Record',m-1,idx)+'<button id=last12>Last closed</button></div>'+slot12('trace'))+
 note('Each selected margin is a directed certificate bound, sometimes capped at 2⁻³⁵. The count includes delegated local comparisons and excluded boxes separately from accepted leaves. Proof decisions come from the tree replay.');
 let cv=el('map12'),ctx=cv.getContext('2d'),a=el('pick12'),im=document.createElement('canvas');im.width=im.height=734;
 let h=im.getContext('2d');h.fillStyle='#c6e3dc';h.fillRect(0,0,734,734);h.fillStyle=V;
 for(let [,i,j] of rows){h.fillRect(i,j,1,1);h.fillRect(j,i,1,1)}
 el('last12').onclick=()=>{a.value=idx;draw()};
 cv.onclick=ev=>{let x=734*ev.offsetX/cv.clientWidth,y=734*ev.offsetY/cv.clientHeight,r=1e8;
 if(x>y)[x,y]=[y,x];rows.forEach(([,i,j],k)=>{let d=(x-i)**2+(y-j)**2;if(d<r){r=d;a.value=k}});draw()};
 function draw(){
 let [id,i,j,mode,n,v,d,w]=rows[+a.value];ctx.drawImage(im,0,0);ctx.fillStyle=A;ctx.fillRect(i-1,0,2,734);ctx.fillRect(0,j-1,734,2);ctx.strokeStyle=A;ctx.lineWidth=3;ctx.strokeRect(i-9,j-9,18,18);
 let g=[i,j].map(t=>[t,...[0,2,4].map(x=>'['+ledger11.grid[t].slice(x,x+2).join(', ')+']')]);
 let t='',X=e=>40+e*24,bin=range(24).map(()=>0);for(let b of rows)bin[Math.floor(Math.log2(b[4]))]++;
 for(let y=0;y<20;y++){t+=rect11(X(y),143-Math.max(3,120*Math.sqrt(bin[y]/Math.max(...bin))),19,bin[y]?Math.max(3,120*Math.sqrt(bin[y]/Math.max(...bin))):0,Math.floor(Math.log2(n))==y?A:V,2);if(!(y%2))t+=tx(X(y)+9,164,y)}
 t+=tx(282,187,'floor(log₂ nodes) · height ∝ √count');
 read12('trace',stats([['Pair ID',id],['Nodes',n.toLocaleString('en-US')],['Depth',d]])+table(['Box','1024 w','1024 m₂','1024 d'],g)+svg(195,t)+stats([['Mode',mode],['Accepted',v.toLocaleString('en-US')],['Bound',w.toExponential(4)]])+note('269,745 unordered pairs covered. 6,071,018 accepted leaves, 389,748 excluded and 6,325 local delegates.'));
 }
 wire('pick12',draw);
}

function pack12(){
 main.innerHTML=head('74   /   A packing theorem for the actual price','Spend one row on every nearby direction',
 'Take the largest remaining radius and remove its neighbors of cosine at least 0.996. Each chosen center must pay for the entire second moment of the removed batch, including all the other radii in that batch.')+
 box('<h2>A stationary support with at most six centers</h2>'+label11('radial12','Mean R² above 1 · hundredths',120,73)+slot12('greedy'),
 '<h2>Any unrestricted mass outside the class</h2>'+label11('out12','Outside mass · basis points',400,200)+slot12('spill'))+
 note('These bounds allow both splittings through (1 + R)/16. The removal argument applies after minimizing the weights on the given support. In the balanced class, at most nine separated centers cost at least 0.95. Ten are attained by W.');
 wire('radial12 out12',()=>{
 let a=1+k12('radial')/100,m=k12('out')/10000,F=x=>(10+2*x)**2/120-52/75*((65*x/64-1)**2+(x/4)**2),H=x=>.57*x,
 X=x=>54+390*(x-1),Y=y=>272-(y-.23)*222,s='';
 for(let y of [.3,.5,.7,.9,1.1,1.3])s+=line(54,Y(y),522,Y(y))+tx(46,Y(y)+4,fmt(y,1),gray,'end');
 for(let i=0;i<=6;i++)s+=tx(X(1+i/5),301,fmt(1+i/5,1));
 s+=curve12(X,Y,1,2.2,F,V)+curve12(X,Y,1,2.2,H,B)+line(54,Y(.981),522,Y(.981),G,2,'6 4')+pt(X(a),Y(F(a)),5,V)+pt(X(a),Y(H(a)),5,B)+tx(295,330,'Mean squared radius A');
 read12('greedy',tags12([[V,'Symmetric square'],[B,'Six batches'],[G,'Joint floor 0.981']])+svg(344,s)+stats([['Mean R²',fmt(a,2)],['Square',fmt(F(a),4)],['Batches',fmt(H(a),4)]]));
 let f=x=>.981*(1-x)**2;X=x=>63+x*11400;Y=y=>270-(y-.9)*2660;s='';
 for(let y of [.90,.92,.94,.96,.98])s+=line(63,Y(y),519,Y(y))+tx(55,Y(y)+4,fmt(y,2),gray,'end');
 for(let i=0;i<=4;i++)s+=tx(X(i/100),301,i+'%');
 s+=curve12(X,Y,0,.04,f,G)+line(63,Y(.94),519,Y(.94),A,2.8,'4 4')+pt(X(m),Y(f(m)),6,N)+tx(290,330,'Unrestricted probability after trace weighting');
 read12('spill',tags12([[G,'Retained contribution'],[A,'W and D']])+svg(344,s)+stats([['Outside',fmt(100*m,2)+'%'],['Lower price',fmt(f(m),6)],['Exclusion',f(m)>.94?'Yes':'Open']]));
 });
}
function phase12(){
 main.innerHTML=head('Phase diagram   /   Unrestricted and conditional conclusions','Where the ten words are forced',
 'Three realized measures trace three exact price lines. A supporting inequality against all admissible populations is certified throughout the green interval. The equality of the two lowest lines at 7/172 is a candidate global transition.')+
 box('<h2>Actual prices · S + κT</h2><div class=row>'+pick12('priceK',['7/172 · lower tie','1/8 · original budget','7/50 · upper proof','1/6 · projection tie'])+'</div>'+slot12('actual'),
 '<h2>Unrestricted W optimum</h2>'+slot12('support'))+
 note('The projection law uses radius-one signed axes. The ten words W are unique up to a common unitary at the original budget T ≤ 9/80. A line above the illustrated minimum cannot be optimal. A line below the others still requires proof against every population.',true);
 wire('priceK12',()=>{
 let a=7/172,b=.125,c=.14,e=1/6,k=[a,b,c,e][k12('priceK')],X=k=>60+2430*k,Y=y=>291-7800*(y-.008),
 W=k=>(1+9*k)/80,D=k=>(.625+11.5*k)/64,P=k=>(1.2+4.8*k)/64,s=rect11(X(b),20,X(c)-X(b),273,'#daf0e9');
 for(let y of [.01,.02,.03,.04])s+=line(60,Y(y),546,Y(y))+tx(52,Y(y)+4,fmt(y,2),gray,'end');
 for(let i=0;i<=4;i++)s+=tx(X(.05*i),316,fmt(.05*i,2));
 s+=line(X(k),17,X(k),297,N,1.5,'3 3');
 for(let [f,col] of [[P,A],[D,V],[W,G]])s+=curve12(X,Y,0,.2,f,col)+pt(X(k),Y(f(k)),5,col);
 s+=tx(292,345,'Multiplier κ');
 read12('actual',tags12([[G,'W'],[V,'D'],[A,'Projection axes']])+svg(355,s)+stats([['W',fmt(W(k),7)],['D',fmt(D(k),7)],['Projection',fmt(P(k),7)]]));
 s='';
 for(let [x,y,col] of [[0,a,V],[a,b,L],[b,c,G],[c,e,L],[e,.2,A]])s+=rect11(X(x),81,X(y)-X(x),26,col);
 for(let [u,lab,t] of [[a,'7/172',45],[b,'1/8',45],[c,'7/50',157],[e,'1/6',45]])s+=line(X(u),t<80?54:135,X(u),t<80?80:108,N)+tx(X(u),t,lab,N);
 s+=pt(X(k),94,7,N);
 read12('support',tags12([[V,'D cheaper'],[G,'W forced'],[gray,'Gray · open'],[A,'Projection cheaper']])+svg(182,s)+table(['Realized law','S','T'],[['W','1/80','9/80'],['D','5/512','23/128'],['Projection','3/160','3/40']])+note(k>=b&&k<=c?'Unique W on the full admissible class.':'A tie of realized populations. The unrestricted optimum here is open.',k<b||k>c));
 });
}
