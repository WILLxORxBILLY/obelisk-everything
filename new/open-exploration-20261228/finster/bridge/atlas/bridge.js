// Numerical illustrations of exact formulas and directed data. All source data embedded.
const Q11=(l,b=.14)=>b*((1+l)/(1-l))**2+.8*(1-5*l*l)/((1-l)**2*(1+3*l)),
star11=b=>b>=.2?0:(15*b-Math.sqrt(15*(8*b-1)))/(15-45*b),
rect11=(x,y,w,h,c,r=0)=>'<rect x="'+x+'" y="'+y+'" width="'+w+'" height="'+h+'" rx="'+r+'" fill="'+c+'"/>',
label11=(id,text,max,init)=>'<label>'+text+' '+input(id,max,init)+'</label>',
hh11=(k,t,s)=>head(k,t,s),long11=(v,c)=>'<b style="color:'+c+'">'+v+'</b>';
function price11(){
 main.innerHTML=hh11('64   /   Exact conditional phase diagram','What does the third draw cost?',
 'Both tests know the radius law and the same three angular moments. The green line gives the independent minimum. The dashed curve allows a partner chosen conditionally on the first direction.')+
 box('<h2>Normalized price L at fixed multiplier</h2><div class=row>'+label11('bp11','β',260,0)+'<b id=bl11></b></div><div id=lp11></div>',
 '<h2>Sharp prices across the interval</h2><div id=rp11></div>')+
 note('Theorem for balanced spectra with the conditional moments of Report 41. W is the ten-word law. D uses sixteen sign vectors. The pair minimum is attained by a coupling, and can fall below both independent prices. The unrestricted transition is open.',true);
 wire('bp11',()=>{
 let b=(140+ +el('bp11').value)/1000,k=b/(4*(1-b)),l=star11(b),f=Q11(l,b),w=.8+b,dem=.625+2.25*b;
 el('bl11').innerText='β '+fmt(b,3)+'   ·   κ '+fmt(k,6);
 let X=i=>57+2310*i,scale=Math.max(.014,dem-w+.007),Y=p=>278-235*(p-w+.012)/(scale+.012);
 let g='';
 for(let i=0;i<=4;i++){let a=i*.05;g+=line(X(a),30,X(a),280,'#edf1f1')+tx(X(a),303,fmt(a,2))}
 for(let i=0;i<=4;i++){let y=w-.012+(scale+.012)*i/4;g+=line(57,Y(y),519,Y(y))+tx(49,Y(y)+5,fmt(y,3),gray,'end',12)}
 g+=line(57,Y(w),519,Y(w),G,2.8)+path(range(201).map(j=>[X(j/1000),Y(Q11(j/1000,b))]),V,3,'7 4')+pt(57,Y(w),6,G)+pt(X(.2),Y(dem),6,B)+pt(X(l),Y(f),5,V);
 g+=tx(66,Y(w)-12,'W',G,'start')+tx(510,Y(dem)-11,'D',B,'end')+tx(284,332,'Radius coordinate   ℓ = 1 − 2/a');
 el('lp11').innerHTML=svg(345,g)+stats([['Independent minimum',fmt(w,6)],['Pair minimum',fmt(f,6)],['Pair radius a',fmt(2/(1-l),6)]]);
 X=t=>55+(t-.14)*1790;Y=v=>185-v*15300;
 let R=tx(55,23,'SAVING FROM PAIR RELAXATION',gray,'start',12);
 for(let v of [0,.003,.006,.009])R+=line(55,Y(v),520,Y(v))+tx(48,Y(v)+4,fmt(v,3),gray,'end',12);
 R+=path(range(261).map(j=>{let t=.14+j*.001;return [X(t),Y(.8+t-Q11(star11(t),t))]}),V,3)+line(X(b),38,X(b),188,N,1,'3 4')+pt(X(b),Y(w-f),5,V);
 for(let [t,s] of [[.14,'7/172'],[.2,'1/16'],[1/3,'1/8'],[.4,'1/6']])R+=tx(X(t),208,s);
 R+=tx(288,237,'Multiplier κ   ·   linear in β');
 el('rp11').innerHTML=svg(250,R)+table(['Class','At this β','Status'],[['W',fmt(w,7),'Realized'],['D',fmt(dem,7),'Realized'],['Axes at a = 1','1.2000000','Realized'],['Pair saving',fmt(Math.max(0,w-f),7),'Relaxed']],3)+note('The pair obstruction ends at κ = 1/16. The independent theorem continues down to 7/172.');
 });
}
function triple11(){
 main.innerHTML=hh11('64    /    Three angles, six Gram patterns','The first impossible moment',
 'Let the three edges carry cosines 1, n or ℓ, where n = −(1+ℓ)/(1+5ℓ). Two edges n force the third cosine to be at least 2n² − 1. A change in that geometric constraint changes the required total degree.')+
 box('<h2>Can the third edge reach ℓ?</h2><div class=row>'+label11('lt11','ℓ',198,86)+'<b id=ll11></b></div><div id=tg11></div>','<h2>Probability per ordered pattern</h2><div id=tt11></div>')+
 note('The quadratic column is a realizable triple. The degree-six column is forced by moment matching. At total degree eight the conditional moments contradict the three permitted angles everywhere in the open interval. Theorem for these specified pair statistics.');
 wire('lt11',()=>{
 let l=(1+ +el('lt11').value)/1000,v=(1+l)/(1+5*l),u=1-l,w=l+v,x=(1-5*l*l)/(10*u*(1+3*l)),y=(1+5*l)**3/(10*(1+3*l)*(1+2*l+5*l*l)),z=1-x-y,det=u*(1+l-2*v*v),ok=det>=0;
 el('ll11').innerText=fmt(l,3)+'    n = '+fmt(-v,4);
 let r=121,a=203,b=144,s=Math.sqrt(1-v*v),p=[a+r,b],q=[a-r*v,b-r*s],m=[a-r*v,b+r*s];
 let g='<circle cx="'+a+'" cy="'+b+'" r="'+r+'" fill="#eff6f4" stroke="'+L+'"/>'+line(a,b,...p,G,2)+line(a,b,...q,B,2)+line(a,b,...m,B,2)+line(...q,...m,ok?G:A,3,'6 4')+pt(...q,6,B)+pt(...m,6,B)+pt(...p,6,G)+pt(a,b,4,N);
 g+=tx(347,149,'X',G)+tx(q[0]-16,q[1],'Y',B)+tx(m[0]-16,m[1]+10,'Z',B)+tx(380,77,'EXTREME COSINE',gray,'start',12)+tx(380,107,fmt(2*v*v-1,5),N,'start',23)+tx(380,199,'TARGET',gray,'start',12)+tx(380,229,fmt(l,5),ok?G:A,'start',23);
 g+=tx(280,304,'Coplanar limit   ·   Y and Z opposite around X');
 el('tg11').innerHTML=svg(321,g)+stats([['Gram determinant',fmt(det,5)],['Pattern nnℓ',ok?'Feasible':'Impossible'],['First failure',ok?'Degree 8':'Degree 6']]);
 function law(p){let q=(.04-l**3-p*u**3)/(3*u*w*w),r=x-p-q,t=(l*l-p*u*u-q*(w*w-2*u*w))/(w*w),h=y-2*q-2*t;return [p,q,r,t,h,z-2*r-t-2*h]}
 function solve(fn){let a=fn(law(0)),b=fn(law(1));return law(a/(a-b))}
 let a1=solve(e=>e[3]),a2=solve(e=>e[0]-v*e[1]+l*e[2]);
 el('tt11').innerHTML=table(['Edges','≤ 2 per draw','Total ≤ 6'],['111','1nn','1ℓℓ','nnℓ','nℓℓ','ℓℓℓ'].map((s,i)=>[s,fmt(Math.max(0,a1[i])),long11(fmt(a2[i]),i==3&&!ok?A:N)]),3)+note('Threshold ℓ = (√41 − 4)/25 ≈ 0.096125. '+(ok?'The required Gram matrix exists.':'The fourth row needs positive probability on an impossible triangle.'),!ok)+note('Cubic test discrepancy   '+fmt(2*l*(1-5*l)*(5*l*l+4*l+1)/(5*(1+3*l)*(1+5*l)),8));
 });
}

function slice11(){
 main.innerHTML=hh11('61    /    Exact feasibility at unequal spectra','One plane fixes all three coefficients',
 'X has spectrum (3, 3, −1, −1) and Y has (4, 2, −1, −1). The trace t and exterior trace e₃ record diagonal overlaps. The missing constraint on e₂ comes from a two-dimensional compression of the same plane.')+
 box('<h2>Joint image of (t, e₃)</h2><div id=sg11></div>','<h2>Move through the sharp slice</h2><div class=row>'+label11('st11','20 − t',100,100)+label11('ss11','Second tilt',100,0)+label11('sc11','Coupling',100,0)+'</div><div id=sr11></div>')+
 note('Blue points are permutations. Every point of the green polygon occurs, yet the full coefficient triple can fail. The bottom table at right fixes t = 19. The action column here uses the raw trace-four scale in Report 61.');
 wire('st11 ss11 sc11',()=>{
 let h=+el('st11').value/100,t=20-h,b=h*el('ss11').value/1200,a=Math.max(0,(h-12*b)/20),g=a*b*el('sc11').value/100,j=162-120*a-144*b,e=(13-20*a)*(7-12*b)+18-240*g,k=7/172,low=(t-7)**2+13-(.25-k)*t*t,c=(.75+k)*t*t-2*e;
 let X=i=>65+(i+12)*12.5,Y=y=>325-(y+102)*.91,P=ledger11.controls.slice(0,4).map(v=>[X(+v.trace),Y(+v.e3)]),s='';
 for(let i of [-100,-50,0,50,100,150])s+=line(65,Y(i),480,Y(i))+tx(53,Y(i)+5,i,gray,'end');
 for(let i of [-12,-4,4,12,20])s+=line(X(i),55,X(i),332,L,1,'3 3')+tx(X(i),356,i);
 s+='<polygon points="'+[0,1,3,2].map(i=>P[i].join(',')).join(' ')+'" fill="#d9eee7" stroke="'+G+'" stroke-width="2"/>'+P.map(p=>pt(...p,6,B)).join('');
 s+=line(X(19),Y(156),X(20),Y(162),N,3)+pt(X(19),Y(161),5,A)+pt(X(t),Y(j),5,V)+tx(57,24,'e₃',N)+tx(495,354,'t',N)+tx(238,22,'e₃ ≤ 6t + 42',G)+line(307,24,406,97,G,1.3);
 s+=rect11(355,199,191,137,'#f1f4f6',7)+tx(450,216,'DETAIL   ·   t ∈ [19, 20]',N,'middle',12);
 s+='<path d="M394 310 L394 271 L524 232 Z" fill="#a6d9c7" stroke="'+G+'"/>'+pt(394,238.5,5,A)+pt(524-130*h,232+6.5*(162-j),5,V)+tx(405,242,'False',A,'start',12)+tx(387,237,162,gray,'end',11)+tx(387,313,150,gray,'end',11)+tx(394,328,19,gray,'middle',12)+tx(524,328,20,gray,'middle',12);
 el('sg11').innerHTML=svg(374,s)+stats([['Product trace',fmt(t,2)],['Exterior trace',fmt(j,3)],['e₂',fmt(e,4)]]);
 el('sr11').innerHTML=stats([['Raw minimum',fmt(low,4)],['Actual raw price',fmt(c,4)],['Excess',fmt(Math.max(0,c-low),5)]])+note('α = '+fmt(a,5)+'   ·   β = '+fmt(b,5)+'   ·   γ = '+fmt(g,7)+'<br>Equality requires β = γ = 0. These letters are compression parameters only.')+'<br>'+table(['At t = 19','e₃','e₂','Feasibility'],ledger11.controls.slice(4).map((r,i)=>[['Cube limits','Hull only','Sharp pair'][i],fmt(num(r.e3),4),fmt(num(r.e2),4),long11(['Fails joint','Fails plane','Attained'][i],i==2?G:A)]),2)+note('The first false tuple would save 10 raw units. The convex hull also admits a smaller false improvement.',true);
 });
}
function tree11(){
 main.innerHTML=hh11('62    /    Real matrix pairs and a false joint law','Even independent spectral labels can mislead',
 'Two nonsingular types suffice to defeat the six positive blocks. Each row uses actual relative orientations. The signed column is obtained by mixing between two realizations of that row’s entire product spectrum.')+
 box('<h2>Signed overlaps, in units of fg</h2><div id=tr11></div>','<h2>Conditional variance on the second type</h2><div class=row>'+label11('tc11','Mean inner product',4650,2646)+'</div><div id=tv11></div>')+
 note('This obstructs the specified cubic certificate through κ = 0.077 even with iid labels. The weighted pairs do not come from independent matrices. The conditional test uses a common population, without introducing a coordination rule.',true);
 let X=t=>113+(1+t)*200,g='';
 for(let t of [-1,-.5,0,.5,1])g+=line(X(t),18,X(t),294,t?L:N,1,'4 4')+tx(X(t),316,t);
 [[-.69334,.677557],[.999999,1],[1,1],[-.834446,.814694],[-.838403,.818896],[-.001195,.999997]].forEach(([l,h],i)=>{
 let y=37+i*47;g+=tx(15,y+4,'0 0|0 0|0 0|0 1|0 1|1 1'.split('|')[i],N,'start')+tx(76,y+5,i+1,gray)+line(X(l),y,X(h),y,G,4)+pt(X(l),y,6,G)+pt(X(h),y,5,B)});
 el('tr11').innerHTML=svg(330,g)+table(['Labels','0','1'],[['0','4/9','2/9'],['1','2/9','1/9']])+ '<small>Label probabilities are 2/3 and 1/3. The intervals show rounded outer endpoints. Two rows coincide at this resolution.</small>';
 wire('tc11',()=>{
 let a=4.65,c=+el('tc11').value/1000,xx=t=>50+t*99,yy=t=>226-130*t,s='';
 for(let i of [0,.5,1,1.5])s+=line(50,yy(i),515,yy(i))+tx(40,yy(i)+5,i,gray,'end');
 for(let t of [0,1,2,3,4,4.65])s+=tx(xx(t),249,t);
 let f=t=>t>=a/15?(a-t)**2/14:a*a/15-t*t;
 s+=path(range(466).map(i=>[xx(i/100),yy(f(i/100))]),G,3)+line(xx(c),yy(f(c)),xx(c),yy(0),V,1.4,'4 3')+pt(xx(c),yy(f(c)),5,V)+pt(xx(2.6464915),yy(0),6,A)+tx(276,214,'Pair witness',A,'end')+line(283,214,301,224,A)+tx(365,57,'Independent lower bound',G)+tx(282,277,'Mean z   ·   z = tr(XY) − 1');
 el('tv11').innerHTML=svg(286,s)+stats([['Mean z',fmt(c,3)],['Variance floor',fmt(f(c),6)]])+note('At the exact witness mean 5292983/2000000, independence requires variance above 2/7. The witness has variance zero.');
 });
}


function barrier11(){
 main.innerHTML=hh11('63    /    A uniform inequality at κ = 7/172','Which mixed populations can still compete?',
 'For a trace-four shape let g be the square root of its determinant. G is the mean of g and F is the mean of g² − (g − 0.226)₊². Both are zero on a singular population. The full estimate also includes the mean determinant and two nonnegative defects.')+
 box('<h2>Two moment projection</h2><div class=row>'+label11('gm11','G',80,43)+label11('fm11','F',125,85)+'</div><div id=gf11></div>','<h2>Sharp price of the determinant correction</h2><div id=gs11></div>')+
 note('Green excludes a law even after dropping the tensor and exterior payments. Sand marks unresolved moment values. Gray lies outside the basic moment inequalities. The sharp pair realizes the correction coefficient, without providing an optimizing population.');
 wire('gm11 fm11',()=>{
 let g=+el('gm11').value/1000,f=+el('fm11').value/10000,X=t=>58+t*5700,Y=t=>292-21200*t,
 lo=t=>Math.max(t*t,(.0003)/(1.875*t-.05)),hi=t=>(.4234*t*t-.0003)/.05;
 let s=rect11(58,27,456,265,'#e5eaeb');
 for(let k=0;k<456;k++){
 let t=(k+.5)/5700,mi=t*t,ma=Math.min(.0125,.452*t);
 if(ma>mi)s+=rect11(58+k,Y(ma),1.08,Y(mi)-Y(ma),'#b0dfcf');
 let a=Math.max(mi,lo(t)),b=Math.min(ma,hi(t));
 if(b>a&&t>.05/1.875)s+=rect11(58+k,Y(b),1.08,Y(a)-Y(b),'#f9ddb2');
 }
 for(let t of [0,.004,.008,.012])s+=tx(50,Y(t)+4,fmt(t,3),gray,'end',12)+line(58,Y(t),514,Y(t),'#ffffff',.7);
 for(let t of [0,.02,.04,.06,.08])s+=tx(X(t),316,fmt(t,2));
 s+=path(range(81).map(j=>[X(j*.001),Y((j*.001)**2)]),N,1.5)+line(X(.043),27,X(.043),292,G,2,'6 4')+tx(58,17,'F',N)+tx(550,314,'G',N)+tx(192,82,'EXCLUDED',G)+tx(430,81,'OPEN',A)+pt(X(g),Y(f),6,V);
 let lower=.9403+.05*f-Math.min(.4234*g*g,1.875*g*f),actual=f>=g*g-1e-14 && f<=.452*g+1e-14;
 el('gf11').innerHTML=svg(336,s)+stats([['G',fmt(g,3)],['F',fmt(f,4)],['Lower L',fmt(lower,7)]])+note(!actual?'Outside the necessary moment region.':lower>.94000000001?'Excluded by the projected bound.':'No conclusion from this projection.',!actual||lower<=.94000000001);
 let data=t=>256*(.03986*t-.01818-.004625*t*t)/t**4,c=(5979-3*Math.sqrt(3224649))/925,xx=t=>52+(t-.5)*921,yy=t=>247-23*t,z='';
 for(let i of [0,2,4,6,8])z+=line(52,yy(i),514,yy(i))+tx(38,yy(i)+4,i,gray);
 for(let j of [.5,.6,.7,.8,.9,1])z+=tx(xx(j),270,fmt(j,1));
 z+=path(range(251).map(i=>[xx(.5+i/500),yy(data(.5+i/500))]),B,3)+pt(xx(c),yy(data(c)),6,G)+tx(xx(c)+15,34,'s* ≈ '+fmt(c,7),G,'start')+tx(280,298,'Sum of product root moduli s');
 el('gs11').innerHTML=svg(310,z)+table(['Report 63 · See also 66','Threshold'],[['E √det X','> 0.043'],['E det X','> 0.006'],['E det X if g ≤ 0.226','> 0.0097'],['Sharp coefficient Λ',fmt(data(c),8)]],3);
 });
}
const mask11=atob(ledger11.mask),id11=(i,j)=>{let a=Math.min(i,j),b=Math.max(i,j);return a*734-a*(a+1)/2+b};
function audit11(){
 let [wm,wid,wi,wj]=ledger11.weak;
 main.innerHTML=hh11('65    /    Directed certificate coverage','Which boxes passed the upper comparison?',
 'Each pixel represents a pair of spectral boxes, with both orientations of the index order shown. Select a pixel or use the sliders. Intensity records the lowest accepted proof margin, not the gap from an optimizer.')+
 box('<h2>Upper endpoint   ·   κ = 7/50</h2><canvas width=734 height=734 style="display:block;width:min(100%,440px);margin:10px auto;cursor:crosshair" id=map11></canvas><div class=row>'+long11('■ Open',A)+long11('■ Margin < 2⁻²⁴',V)+long11('■ < 2⁻¹⁶',B)+long11('■ Larger',G)+'</div>',
 '<h2>Select two spectral boxes</h2><div class=row>'+label11('ii11','Row',733,wi)+label11('jj11','Column',733,wj)+'</div><div class=row><button id=weak11>Weakest</button><button id=hole11>Open example</button><button id=full11>Certified row</button></div><div id=cell11></div>')+
 note('All 269,745 base pairs passed at 1/8. At 7/50 these trees certify 263,462 pairs, with 6,283 left open. Separate all-radius and local results can cover additional points. A missing tree is not a counterexample.',true);
 let cv=el('map11'),ctx=cv.getContext('2d'),a=el('ii11'),b=el('jj11');
 function color(k){return !k?'#bd630f':k==1?'#ced5d6':k>26?V:k>18?B:G}
 let bg=document.createElement('canvas');bg.width=734;bg.height=734;let cx=bg.getContext('2d');
 for(let i=0;i<734;i++)for(let j=0;j<734;j++){let k=mask11.charCodeAt(id11(i,j));cx.fillStyle=color(k);cx.fillRect(j,i,1,1)}
 function change(i,j){a.value=i;b.value=j;draw()}
 cv.onclick=e=>{let t=cv.getBoundingClientRect();change(Math.floor((e.clientY-t.top)*734/t.height),Math.floor((e.clientX-t.left)*734/t.width))};
 el('weak11').onclick=()=>change(wi,wj);el('hole11').onclick=()=>change(721,721);el('full11').onclick=()=>change(ledger11.debit.findIndex(x=>!x[0]),410);
 function draw(){
 let i=+a.value,j=+b.value,m=id11(i,j),k=mask11.charCodeAt(m),r=ledger11.debit[i],s=ledger11.debit[j];
 ctx.drawImage(bg,0,0);ctx.lineWidth=1.5;ctx.strokeStyle='#fff';ctx.beginPath();ctx.moveTo(0,i);ctx.lineTo(734,i);ctx.moveTo(j,0);ctx.lineTo(j,734);ctx.stroke();ctx.lineWidth=4;ctx.strokeStyle=N;ctx.strokeRect(j-8,i-8,16,16);
 let data=[i,j].map(t=>{let q=ledger11.grid[t];return [t,...[0,2,4].map(j=>'['+q[j]+', '+q[j+1]+']')]});
 el('cell11').innerHTML=stats([['Pair ID',m],['Upper test',!k?'Open':k==1?'Excluded':'Certified']])+table(['Box','1024 w','1024 m₂','1024 d'],data)+note(k==0?'No comparison from this tree. The fallback debit is at most '+fmt(r[1]*s[1]/1e6,6)+' in normalized kernel units.':k==1?'Outside the admissible domain.':'Smallest directed margin '+(m==wid?wm.toExponential(7):'in [2^'+(2-k)+', 2^'+(3-k)+')'),!k)+'<br>'+table(['Coverage','Base pairs'],[['Full lower replay','269,745'],['Upper certified','263,462'],['Upper open','6,283']])+ '<p>Open neighbors for these boxes: '+r[0]+' and '+s[0]+'. Each of 413 rows passes against every partner.</p>';
 }
 wire('ii11 jj11',draw);
}

function pop11(){
 main.innerHTML=hh11('66    /    The cost of independent sampling','A sharp pair cannot set the population price',
 'Weight the population by determinant and draw twice independently. If the traceless directions span r dimensions, a share of at least 1/(r+1) has nonnegative inner product. That share admits the smaller correction 13/4.')+
 box('<h2>The extremal graph for the dimension argument</h2><div class=row>'+label11('dim11','Dimension minus one',14,14)+'<b id=rank11></b></div><div id=shape11></div>',
 '<h2>Upper bound for the population coefficient</h2><div id=cut11></div>')+
 note('The regular simplex is sharp for the counting argument alone. Its diagram shows signed incidences. No claim is made that the desired matrix spectra realize it. This improves the global lower estimate at 7/172. Optimality there remains open.',true);
 wire('dim11',()=>{
 let r=1+ +el('dim11').value,n=r+1,c=(5979-3*Math.sqrt(3224649))/925,K=256*(.03986*c-.01818-.004625*c*c)/c**4,U=t=>(t*K+3.25)/(t+1);
 el('rank11').innerText='r = '+r;
 let points=range(n).map(i=>[164+127*Math.sin(2*Math.PI*i/n),164-127*Math.cos(2*Math.PI*i/n)]),s='';
 points.forEach(([a,b],i)=>points.slice(0,i).forEach(p=>s+=line(a,b,...p,i==0||p==points[0]?B:L,1.3)));
 points.forEach(([a,b],i)=>s+=pt(a,b,8,i?B:G));
 s+=tx(340,59,'REGULAR SIMPLEX',gray,'start',12)+tx(340,98,n+' vertices',N,'start',22)+tx(340,145,'Off diagonal',gray,'start')+tx(340,171,'cosine = −1/'+r,B,'start',20)+tx(340,225,'Same vertex',gray,'start')+tx(340,254,'probability 1/'+n,G,'start',20)+tx(165,327,'Highlighted edges share the first draw');
 el('shape11').innerHTML=svg(345,s)+stats([['Guaranteed share',fmt(100/n,3)+'%'],['Coefficient bound',fmt(U(r),7)],['Reduction',fmt(K-U(r),5)]]);
 let X=i=>55+(i-1)*33,Y=y=>248-79*(y-5.5),z='';
 for(let x of [6,7,8])z+=line(55,Y(x),517,Y(x))+tx(41,Y(x)+4,x);
 z+=line(55,Y(K),517,Y(K),A,2,'5 3')+tx(56,Y(K)-10,'Single pair   8.294683…',A,'start')+path(range(15).map(j=>[X(j+1),Y(U(j+1))]),G,2);
 for(let j=1;j<=15;j++){z+=pt(X(j),Y(U(j)),j==r?7:4,j==r?V:G)+tx(X(j),262,j,gray,'middle',12)}
 z+=tx(283,289,'Real dimension of the traceless span');
 el('cut11').innerHTML=svg(303,z)+table(['Necessary for L ≤ 47/50','Report 63','Report 66'],[['Mean determinant','> 0.006','> 0.00613'],['If √det X ≤ 0.226','> 0.0097','> 0.01']],1)+note('At full dimension the new coefficient is below 7.9794. The proof retains the exterior-cube payment.');
 });
}
