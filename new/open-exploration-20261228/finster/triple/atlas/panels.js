const qBit=(n,i)=>(n>>i)&1,qPick=(id,f)=>{main.querySelectorAll('[data-'+id+']').forEach(v=>v.onclick=()=>f(+v.dataset[id]))};
const qTicks=(lo,hi,n)=>range(n+1).map(i=>lo+(hi-lo)*i/n),qH=(x,a=4)=>Math.abs(x)<1e-12?'0':fmt(x,a);
function qCaps(){
 main.innerHTML=head('42　 /　 EXTREMAL NEIGHBORS','How many neighbors fit behind one plane?','A single query tests a whole law. At the demicube contact the five farthest points must form a regular simplex. At the word contact one opposite point uses the entire allowance.')+
 box('<h2>Two sharp configurations</h2><div class=row>'+select('qLaw',['D · demicube','W · ten words'])+'<label>Projection '+input('qSpin',180,22)+'</label></div><div id=qGeo></div><small>Select any point or Gram cell. The drawing is a rotating projection. All contacts use the five original coordinates.</small>',
 '<h2>The missing mass in the pair relaxation</h2><div class=row><label>Shell mark '+input('qMark',200,100)+'</label><span id=qMarkTxt></span></div><div id=qChart></div>')+
 note('The interior rows satisfy angular moments 0, 1/5 and 0. Their negative caps exceed what independent draws from a common law allow. This rules out those rows. The unrestricted price at κ = 7/172 remains open.',true);
 let id=0;
 function draw(){
 const W=+el('qLaw').value,spin=+el('qSpin').value*Math.PI/180,pts=W?range(10).map(i=>range(5).map(j=>Math.floor(i/2)==j?(i%2?1:-1):0)):range(32).filter(i=>sum(range(5).map(j=>qBit(i,j)))%2===0).map(i=>range(5).map(j=>(1-2*qBit(i,j))/Math.sqrt(5)));
 const dot=(a,b)=>sum(a.map((x,i)=>x*b[i])),n=pts.length,xy=pts.map(u=>[0,1].map(j=>[148,150][j]+(W?112:97)*sum(u.map((v,k)=>v*Math.cos(.52+k*1.255+j*Math.PI/2+spin*(k%3-1)*.37)))));
 const sh=Math.max(1,...xy.flatMap(([x,y])=>[Math.abs(x-148)/133,Math.abs(y-150)/132]));xy.forEach(t=>{t[0]=148+(t[0]-148)/sh;t[1]=150+(t[1]-150)/sh});
 if(id>=n)id=0;
 const neg=pts.map(u=>dot(u,pts[id])<-.4),C=(i,j)=>i==j?N:dot(pts[i],pts[j])<-.4?G:'#e0e9ed';
 let p='',r=193/n;
 pts.forEach((u,i)=>{
 if(neg[i]){p+=line(...xy[id],...xy[i],G,2.1);for(let j=0;j<i;j++)if(neg[j])p+=line(...xy[j],...xy[i],V,1.3,'4 3')}
 pts.forEach((v,j)=>p+=oRect(333+i*r,53+j*r,r-.55,r-.55,C(i,j),fmt(dot(u,v),2),'class="qSw" data-atom="'+i+'"'));
 });
 p+=oRect(332+id*r,51,r+1,196,'none','','stroke="'+A+'" stroke-width="2"')+tx(429,34,'COSINE MATRIX',N,'middle',13)+tx(429,270,W?'−1   /   0   /   1':'−3/5   /   1/5   /   1',gray);
 pts.forEach((u,i)=>p+=pt(...xy[i],i==id?12:neg[i]?9:7,i==id?A:neg[i]?G:'#9bb0c3','Point '+(i+1),'class="act" data-atom="'+i+'"'));
 p+=tx(148,302,'Anchor '+(id+1)+'   •   '+neg.filter(Boolean).length+' in green',N);
 el('qGeo').innerHTML=svg(319,p)+stats([['Sharp cap mass',W?'1/10':'5/16'],['Action S',W?'1/80':'5/512'],['Size T',W?'9/80':'23/128']]);
 qPick('atom',i=>{id=i;draw()});
 }
 wire('qLaw qSpin',draw);
 wire('qMark',()=>{
 const i=+el('qMark').value,z=d.qRows[i],X=i=>49+i*2.38,Y=t=>219-560*t;
 let p='';el('qMarkTxt').innerText='i = '+fmt(i/1000,3);
 [0,.1,.2,.3].forEach(y=>p+=line(49,Y(y),525,Y(y))+tx(39,Y(y)+5,fmt(y,1),gray,'end'));
 for(let j=0;j<=200;j+=50)p+=tx(X(j),239,fmt(j/1000,2));
 p+=path(d.qRows.map((u,j)=>[X(j),Y(num(u.limit))]),G,3)+path(d.qRows.map((u,j)=>[X(j),Y(num(u.proposed))]),A,2,'6 3');
 p+=line(X(i),24,X(i),220,N,1,'3 4')+pt(X(i),Y(num(z.proposed)),5,A)+pt(X(i),Y(num(z.limit)),4,G);
 p+=tx(50,16,'Cap mass',N,'start')+tx(525,16,'– – Requested',A,'end')+tx(386,16,'━ Allowed',G,'end');
 p+=tx(49,268,'Excess mass   × 1,000',N,'start')+line(49,331,525,331)+path(d.qRows.map((u,j)=>[X(j),331-4400*num(u.deficit)]),V,2.5)+pt(X(i),331-4400*num(z.deficit),5,V)+tx(525,268,qH(1000*num(z.deficit),3),V,'end');
 el('qChart').innerHTML=svg(348,p)+stats([['Requested',qH(num(z.proposed),6)],['Allowed',qH(num(z.limit),6)],['Cost shortfall',qH(num(z.slack),6)]])+'<p class=qSub>Exact fraction for the cost shortfall　'+z.slack+'</p>';
 });
}

function qProof(){
 main.innerHTML=head('41　 /　 CONDITIONAL MOMENTS','Three radii, one distribution','Each conditional angular law has vanishing odd moments and corrected second moment 1/5. The admissible star may change with radius. Select a slice of the exact proof, then vary the two populations independently.')+
 box('<h2>All 84 unordered blocks</h2><div class=row><label>Third interval '+input('qThird',6,2)+'</label><button id=qWeak3>Smallest control</button></div><div id=qSlice></div>',
 '<h2>Mass on two radii</h2><div class=row><label>First mark '+input('qI',330,32)+'</label><label>Second mark '+input('qJ',330,314)+'</label></div><div class=row><label>First share in ν '+input('qPct',100,55)+'</label></div><div id=qMixture></div>')+
 note('The triple certificate covers marks from −0.08 through 0.25. A separate analytic pair bound covers every pair with an exterior mark. Both conclusions here require the conditional angular moments. Without them, Report 41 gives an explicit error term.');
 let a=1,b=2;
 const cuts=['−.08','−.01','0','.01','.19','.20','.21','.25'],label=t=>cuts[t]+' to '+cuts[t+1];
 function slice(){
 let k=+el('qThird').value,S='',R;
 for(let i=0;i<7;i++)for(let j=0;j<7;j++){
  let t=d.qBlock.find(x=>x.block==[i,j,k].sort().join('')),x=124+i*41,y=12+(6-j)*41;
  if(i==a&&j==b)R=t;
  S+=oRect(x,y,39,39,+t.zeros?V:G,'Block '+t.block,'class="qSw" data-blk="'+(7*i+j)+'"')+tx(x+19.5,y+24,t.block,'white','middle',13);
  if(i==a&&j==b)S+=oRect(x-1,y-1,41,41,'none','','stroke="'+A+'" stroke-width="4"');
  if(i==0)S+=tx(112,y+25,label(j),N,'end',13);
  if(j==0)S+=tx(x+20,320,i,N);
 }
 S+=tx(434,32,'THIRD MARK',gray,'start',12)+tx(434,56,label(k),N,'start',14)+tx(434,104,'FIRST MARK',gray,'start',12)+tx(434,128,label(a),N,'start')+tx(434,176,'SECOND MARK',gray,'start',12)+tx(434,200,label(b),N,'start')+tx(267,344,'First interval index',gray);
 el('qSlice').innerHTML=svg(353,S)+stats([['Block',R.block],['Positive',729-R.zeros],['Zero',R.zeros]])+'<p class=qSub>Green has all positive coefficients. Purple includes exact zeros. Each tile represents a closed box. The axis spacing is by interval index.</p>';
 qPick('blk',t=>{a=Math.floor(t/7);b=t%7;slice()});
 }
 el('qWeak3').onclick=()=>{a=1;b=1;el('qThird').value=2;slice()};wire('qThird',slice);
 wire('qI qJ qPct',()=>{
 let i=(+el('qI').value-80)/1000,j=(+el('qJ').value-80)/1000,r=+el('qPct').value/100;
 const term=i=>i*i*(i-.2)**2/2,rate=t=>4/(1-t*i-(1-t)*j)**2,charge=t=>t*term(i)+(1-t)*term(j),cost=t=>t*(1-t)*(i-j)**2/100,gain=t=>rate(t)*(charge(t)+cost(t));
 let xs=qTicks(0,1,100),M=Math.max(...xs.map(gain),1e-9),X=t=>59+t*467,Y=y=>241-192*y/M,p='';
 for(let l=0;l<5;l++)p+=line(59,Y(M*l/4),526,Y(M*l/4))+tx(50,Y(M*l/4)+5,fmt(1000*M*l/4,2),gray,'end',12)+tx(X(l/4),264,(l*25)+'%');
 p+=tx(59,24,'Certified price premium × 1,000',N,'start')+path(xs.map(t=>[X(t),Y(gain(t))]),G,3)+path(xs.map(t=>[X(t),Y(rate(t)*charge(t))]),B,2,'4 4')+line(X(r),44,X(r),241,N,1,'2 3')+pt(X(r),Y(gain(r)),6,G);
 el('qMixture').innerHTML='<div class=qTag>'+fmt(i,3)+'　 /　'+fmt(j,3)+'　 ·　 '+Math.round(100*r)+'% on first mark</div>'+svg(283,p)+table(['Squared radius a','First','Second'],[['2 / (1 − i)',fmt(2/(1-i),4),fmt(2/(1-j),4)]])+stats([['Radial term',qH(rate(r)*charge(r),7)],['Mixing term',qH(rate(r)*cost(r),7)],['L at least',fmt(.94+gain(r),7)]])+'<p class=qSub>Dashed blue tracks the radial term. The green line includes the extra price for mixing. ν weights physical trace-one mass by a.</p>';
 });
}
const qDecode=(row)=>{let x=0,y=0,w=1;for(let u of row[0]){w/=2;x+=w*(u&1);y+=w*((u>>1)&1)}return [x,y,w]};
function qError(){
 main.innerHTML=head('38　 /　 NONLINEAR HINGE','Where the sign argument fails','The angular comparison passes across both contact radii. The full proof still contains a signed row term. The same ten directions at a larger radius expose exactly why dropping it would be invalid.')+
 box('<h2>Angular comparison · 15,832 cells</h2><div class=row><label>Ledger '+input('qCell',15831,992)+'</label><button id=qWorst>Weakest test</button></div><div id=qTiles></div>',
 '<h2>Exact obstruction on ten directions</h2><div class=row><label>Mark '+input('qOutside',200,60)+'</label></div><div id=qFail></div>')+
 note('All closed cells certify the angular comparison. The ledger minimum can concern curvature at an exact contact. The interval example defeats the signed remainder test. Its actual price exceeds the crossing target throughout.',true);
 const W=d.qGrid.reduce((m,r,j)=>num(r[2])<num(d.qGrid[m][2])?j:m,0),can=document.createElement('canvas');can.width=can.height=880;
 const ctx=can.getContext('2d');
 d.qGrid.forEach(t=>{let [a,b,w]=qDecode(t);ctx.fillStyle=['#a3dcd1','#51ab9e','#208579','#1d5360','#71448c'][Math.min(4,Math.max(0,Math.floor((t[0].length-5)/3)))];ctx.fillRect(880*a,880*(1-b-w),880*w+.7,880*w+.7)});
 const map=can.toDataURL();
 function cell(){
 let n=+el('qCell').value,t=d.qGrid[n],[a,b,w]=qDecode(t),p='<image href="'+map+'" x="65" y="13" width="322" height="322" class="act" id="qPickCell"/>';
 for(let l of [-.04,0,.1,.2,.22]){let u=(l+.04)/.26;p+=tx(65+322*u,l==.22?370:354,fmt(l,2),N,'middle',11)+tx(51,339-322*u,fmt(l,2),N,'end',11)}
 p+=pt(65+322*(a+w/2),335-322*(b+w/2),6,A)+tx(411,55,'DEPTH',gray,'start',12)+tx(411,84,t[0].length+' / 22',N,'start',21)+tx(411,139,'BRANCH BITS',gray,'start',12)+tx(411,163,t[1].toString(2).padStart(8,'0'),N,'start')+tx(411,221,'TEST FLOOR',gray,'start',12)+tx(411,249,(num(t[2])/10485760000000000).toExponential(3),N,'start',17)+tx(411,303,'Darker cells',V,'start')+tx(411,321,'are deeper.',V,'start');
 el('qTiles').innerHTML=svg(374,p)+'<small>Path '+t[0]+'　 ·　 cell '+(n+1)+'<br>i ∈ ['+fmt(.26*a-.04,9)+', '+fmt(.26*(a+w)-.04,9)+']　 j ∈ ['+fmt(.26*b-.04,9)+', '+fmt(.26*(b+w)-.04,9)+']</small>';
 el('qPickCell').onclick=e=>{let r=e.target.getBoundingClientRect(),u=(e.clientX-r.left)/r.width,v=1-(e.clientY-r.top)/r.height;
 let idx=d.qGrid.findIndex(t=>{let [x,y,h]=qDecode(t);return x<=u&&u<=x+h&&y<=v&&v<=y+h});if(idx>=0){el('qCell').value=idx;cell()}};
 }
 wire('qCell',cell);el('qWorst').onclick=()=>{el('qCell').value=W;cell()};
 wire('qOutside',()=>{
 const data=t=>{let i=.2+.02*t,P=.1-.27*i+.1*i*i,M=i+P,T=.2-P,H=T+i*M,f=(T-i*M)/P;return [1000*((1-i)/5-2*P),1000*((T-f/10)**2-i*(f/10-M)**2-((1-i)/10-P)*(f*f/10-H)),f]};
 let t=+el('qOutside').value/200,[e,r,f]=data(t),X=t=>55+465*t,s='';
 for(let j=0;j<2;j++){
  let Y=y=>j?280-(y+5.2)*72:122-(y-59)*14;
  s+=tx(55,18+155*j,j?'Signed row term  ·  1,000 D / U':'Actual excess  ·  1,000 (J − G)',j?V:G,'start',15);
  for(let y of j?[-5,-4.5,-4]:[60,62,64])s+=tx(44,Y(y)+4,y,gray,'end')+line(55,Y(y),520,Y(y));
  s+=path(qTicks(0,1,100).map(t=>[X(t),Y(data(t)[j])]),j?V:G,3)+pt(X(t),Y(data(t)[j]),6,j?V:G);
 }
 for(let l=0;l<=4;l++)s+=tx(X(l/4),302,fmt(.2+l*.005,3));
 el('qFail').innerHTML=svg(317,s)+stats([['Mark',fmt(.2+.02*t,4)],['F opposite',fmt(f,4)],['Actual L',fmt(.94+4*e/1000/(.8-.02*t)**2,6)]])+'<p class=qSub>Both the harmonic and the triple reserves vanish. The signed row term dominates the positive radial allowance with the wrong sign.</p>';
 });
}

function qSplit(){
 main.innerHTML=head('39　 /　 SPECTRAL STABILITY','How much splitting fits inside the margin?','Here 2 ≤ R² ≤ 5/2 at every point. Set p = q = e for the display. The horizontal axis is the mean A of R². W₂ measures non-incidence of projected planes. Green gives sufficient conditions. Sand leaves the price undecided.')+
 box('<h2>Certified region in the split parameters</h2><div class=row>'+select('qBound',['Best of the three bounds','Quadratic charge','Near incidence','Linear charge'])+'<label>W₂ '+select('qWedge',['0','10⁻⁶','10⁻⁵','10⁻⁴','0.1','1'])+'</label></div><div id=qZone></div>',
 '<h2>Compare at one parameter choice</h2><div class=row><label>Mean A '+input('qMean',100,50)+'</label><label>Split e '+input('qEps',600,458)+'</label></div><div id=qCompare></div>')+
 note('The two error penalties use different angular information. The quadratic charge works without incidence. Near a common star, W₂ is small enough for the second estimate to do much better. The bounds also apply to unequal splits with the corresponding norms in Report 39.');
 wire('qMean qEps qBound qWedge',()=>{
 const W=[0,1e-6,1e-5,1e-4,.1,1][+el('qWedge').value],k=+el('qBound').value,A0=2+.005*el('qMean').value,E=10**(-8+.01*el('qEps').value),benefit=a=>(a-2)*(5-2*a)/2500;
 const all=(a,e)=>[1e-5*W-Math.min(24,384*e,4700000*e*e),-31*e*e-W-(100*e*e-Math.max(0,10*e-Math.sqrt(W))**2),.001*W-384*e].map(y=>benefit(a)+y);
 const best=(a,e)=>k?all(a,e)[k-1]:Math.max(...all(a,e)),threshold=a=>{let l=0,r=.01;for(let n=0;n<52;n++){let m=(l+r)/2;if(best(a,m)<0)r=m;else l=m}return l};
 const X=a=>68+920*(a-2),Y=e=>Math.min(304,16-48*(Math.log10(Math.max(e,1e-10))+2)),xs=qTicks(2,2.5,400).map(a=>[X(a),Y(threshold(a))]);
 let p=oRect(68,16,460,288,'#faebd9')+'<polygon fill="#b8e4d9" points="68,304 '+xs.map(x=>x.join(',')).join(' ')+' 528,304"/>';
 for(let i=2;i<=8;i++)p+=tx(56,Y(10**-i)+5,'10⁻'+sup6(i),N,'end')+line(68,Y(10**-i),528,Y(10**-i),'#ffffff',.9);
 for(let a of qTicks(2,2.5,5))p+=tx(X(a),328,fmt(a,1),N);
 p+=path(xs,G,2)+line(X(A0),16,X(A0),304,N,1,'4 4')+pt(X(A0),Y(E),6,N)+tx(298,355,'Mean squared radius',N);
 el('qZone').innerHTML=svg(365,p)+'<p class=qSub>Split e on a logarithmic scale. The curve interpolates 401 evaluations of analytic bounds. A parameter pair need not be realized by a law.</p>';
 const vals=all(A0,E),m=best(A0,E);
 el('qCompare').innerHTML=stats([['Mean A',fmt(A0,3)],['e',E.toExponential(2)],['W₂',W.toString()]])+table(['Bound','L lower bound','Excess'],vals.map((y,j)=>[['Quadratic','Near incidence','Linear'][j],fmt(.94+y,8),y.toExponential(3)]),k?k-1:vals.indexOf(m))+note(m>=0?'The selected estimate certifies L ≥ 47/50.':'The selected bound leaves this choice open.',m<0)+'<p class=qSub>Largest e in this view at the chosen A　<b>'+threshold(A0).toExponential(4)+'</b></p><p class=qSub>At A = 9/4 with W₂ = 0, the two quadratic sufficient thresholds are 1/√94,000,000,000 and 1/√620,000.</p>';
 });
}
function qRank(){
 main.innerHTML=head('40　 /　 ARBITRARY SPECTRA','What the second moment rules out','The traceless part of a trace-four shape lives in 15 real dimensions. An improving law must concentrate its second moment. This restriction remains valid for large splits, singular matrices and dependent eigenbases.')+
 box('<h2>Participation ratio of the second moment</h2><div class=row>'+select('qCenter',['Centered law','Mean unrestricted'])+'<label>Isotropic fraction '+input('qMix',100,58)+'</label></div><div id=qEigen></div>',
 '<h2>Five different spectral populations</h2><div class=row><label>Eigenbasis '+select('qBase',['XI · IX · XX','YI · IY · YY','ZI · IZ · ZZ','XY · YZ · ZX','XZ · YX · ZY'])+'</label></div><div id=qShapes></div>')+
 note('The family on the right is realized with equal basis probabilities and independent uniform permutations of each spectrum. It has isotropic covariance. Each basis may carry a different spectrum, including rank defects. The displayed lower bound uses only moments.');
 wire('qCenter qMix',()=>{
 const t=el('qMix').value/100,u=1+Math.sqrt(47/7),c=(1+2*u-47/7)/u**2,g=+el('qCenter').value?8:4,limit=1/(1/15+(c-1/15)/g);
 let e=range(15).map(j=>t/15+(j<5?(1-t)/5:0)),r=1/sum(e.map(x=>x*x)),p='';
 for(let y of [0,.05,.10,.15,.20])p+=line(57,213-950*y,535,213-950*y)+tx(45,218-950*y,fmt(y,2),gray,'end');
 e.forEach((s,i)=>p+=oRect(62+31.5*i,213-950*s,24,950*s,i<5?B:V,fmt(s,5))+tx(74+31.5*i,233,i+1,gray,'middle',12));
 const X=x=>58+(x-1)*34;p+=oRect(58,264,34*(limit-1),21,'#f5ddbd')+oRect(X(limit),264,34*(15-limit),21,'#98d9c5')+pt(X(r),274,7,N)+tx(X(5),309,'5 · W or D',N)+tx(X(limit),309,fmt(limit,3),G)+tx(535,309,'15',N,'end')+tx(58,256,'Effective rank',gray,'start',12);
 el('qEigen').innerHTML=svg(322,p)+stats([['Isotropic share',fmt(100*t,0)+'%'],['Effective rank',fmt(r,4)],['Required', '&lt; '+fmt(limit,4)]])+note(r>=limit?'The participation ratio rules out this mixture.':'This rank passes a necessary test. Optimality remains undecided by rank alone.',r<limit)+'<p class=qSub>Normalized eigenvalues for a mixture of two centered second moments, one on five axes and one isotropic. The unrestricted test also covers nonzero means.</p>';
 });
 wire('qBase',()=>{
 const a=+el('qBase').value,[r,p,q]=[[1,2,0],[Math.sqrt(3),0,0],[1.5,Math.sqrt(5)/2,.5],[Math.SQRT2,Math.SQRT2,0],[Math.sqrt(10)/2,Math.sqrt(3)/2,.5]][a];
 let eig=[1+r+p,1+r-p,1-r+q,1-r-q],s='';
 for(let y=-1;y<=4;y++)s+=line(56,165-37*y,516,165-37*y,y===0?N:L)+tx(44,170-37*y,y,N,'end');
 eig.forEach((t,j)=>s+=oRect(73+j*114,Math.min(165,165-37*t),75,37*Math.abs(t),t>0?B:V)+tx(110+j*114,t>0?155-37*t:183-37*t,fmt(t,3),N));
 el('qShapes').innerHTML=svg(249,s)+table(['R','p','q','Mean square u'],[[fmt(r),fmt(p),fmt(q),'3']])+stats([['Basis weight','1/5'],['Overall rank','15'],['L at least','166/125']])+'<p class=qSub>Blue and violet mark positive and negative eigenvalues. Slots are padded by zeros. The lower bound concerns the whole mixture.</p>';
 });
}

function qHigh(){
 main.innerHTML=head('43　 /　 UNCONDITIONAL HIGH-RADIUS THEOREM','The demicube wins on the high side','At κ = 7/172 every balanced law supported on a ≥ 5/2 has normalized price at least 47/50. Only D reaches it. Directions, radii and masses may depend arbitrarily on one another. The general crossing remains open.')+
 box('<h2>Two marks in the exact certificate</h2><div class=row><label>First '+input('qH1',800,220)+'</label><label>Second '+input('qH2',800,687)+'</label><button id=qOnlyD>D contact</button></div><div id=qHighMap></div>',
 '<h2>Angular slack</h2><div class=row><label>Cosine m '+input('qHM',1000,200)+'</label>'+select('qTrace',['Price and cubic','Slack near zero'])+'</div><div id=qHiCurve></div>')+
 note('The compact comparison ends at a = 206045/37538. Beyond it, the determinant bound covers all pairs on this high side. The previous band theorem covers laws entirely within [2, 5/2]. Neither argument alone prices every cross term between those two classes.',true);
 function draw(){
 function mark(id){
  let t=+el(id).value/100,x=t/160,k=Math.min(7,Math.floor(t)),r=t-k,T=(1-6*x*x-6*x)/(1+6*x*x)*Math.sqrt(.4),Q=(1-6*x*x+4*x)/(1+6*x*x)*Math.sqrt(.6);
  return {t,i:1-2*T*T,k,T,Q,a:1/(T*T),v:d.qFactors[k].map((w,j)=>w*(1-r)+d.qFactors[k+1][j]*r)};
 }
 const a=mark('qH1'),b=mark('qH2'),R=range(3).map(i=>a.v[i]*b.v[i]),C=3*R[0]/7,H=25*R[1]/32,Z=25*R[2]/32,l=a.Q*b.Q-a.T*b.T,h=a.Q*b.Q+a.T*b.T,g=.2*(1+a.i*b.i)-.27*(a.i+b.i)+(a.i+b.i-.4)/2500;
 let P='',idx;
 for(let i=0;i<8;i++)for(let j=0;j<8;j++){
  let x=53+38*i,y=9+38*(7-j),t=d.qProofs.find(u=>u.left==Math.min(i,j)&&u.right==Math.max(i,j)&&u.test=='discriminant'),active=(a.k==i&&b.k==j);
  if(active)idx=t;
  P+=oRect(x,y,37,37,i+j==0?V:active?N:i>=j?G:'#52a79c','Use this radius block','class="qSw" data-hi="'+(8*i+j)+'"')+tx(x+18.5,y+22,i+'·'+j,'white','middle',12);
  if(active)P+=oRect(x,y,37,37,'none','','stroke="'+A+'" stroke-width="3"');
  if(i===0)P+=tx(40,y+23,j,N,'end');
  if(j===0)P+=tx(x+18,334,i,N);
 }
 let S=[['ORDERED HALF','36 blocks'],['EXACT SIGNS','10,980'],['OPEN BLOCKS','0'],['ORIGIN ZEROS','3']];
 S.forEach(([h,v],i)=>P+=tx(385,40+75*i,h,gray,'start',12)+tx(385,68+75*i,v,i==2?G:N,'start',21));
 P+=tx(205,359,'Interval in the first mark',N);
 el('qHighMap').innerHTML=svg(366,P)+stats([['Radius a',fmt(a.a,5)],['Radius a′',fmt(b.a,5)],['Block',a.k+' × '+b.k]])+'<p class=qSub>Choose a block. Teal cells pass strictly, with the upper triangle filled by symmetry. Purple has equality at D. Intervals are uniform in x.</p>';
 qPick('hi',n=>{el('qH1').value=Math.floor(n/8)*100+50;el('qH2').value=(n%8)*100+50;draw()});
 const focus=+el('qTrace').value,m=el('qHM').value/500-1,rhs=m=>g+C*m+H*(m*m-.2)+Z*(m**3-3*m/7),cost=m=>(m+h)*Math.max(0,m-l),gap=m=>cost(m)-rhs(m),xx=qTicks(-1,1,500).concat([l]).sort((a,b)=>a-b),X=t=>60+(1+t)*232,top=focus?.12:1.8,base=focus?-.01:-.8,Y=t=>29+248*(top-Math.max(base,Math.min(t,top)))/(top-base);
 let p='';
 for(let y of focus?[0,.03,.06,.09,.12]:[-.6,0,.6,1.2,1.8])p+=line(60,Y(y),524,Y(y),y?L:N)+tx(50,Y(y)+4,fmt(y,focus?2:1),gray,'end');
 for(let t of [-1,-.5,0,.5,1])p+=tx(X(t),302,t,N);
 p+=line(X(l),26,X(l),278,V,1,'4 3')+tx(X(l),17,'Hinge',V)+line(X(m),24,X(m),278,N,1,'3 4');
 if(focus)p+=path(xx.map(t=>[X(t),Y(gap(t))]),G,3)+pt(X(m),Y(gap(m)),5,G)+tx(62,330,'Slack   ·   display capped at 0.12',G,'start');
 else p+=path(xx.map(t=>[X(t),Y(cost(t))]),G,3)+path(xx.map(t=>[X(t),Y(rhs(t))]),B,2.3,'6 4')+pt(X(m),Y(cost(m)),5,G)+pt(X(m),Y(rhs(m)),4,B)+tx(65,330,'━ Positive branch',G,'start')+tx(520,330,'– – Cubic minorant',B,'end');
 const T=(a.a+b.a)/2;
 el('qHiCurve').innerHTML=svg(344,p)+stats([['Cosine m',fmt(m,3)],['Scalar slack',qH(gap(m),6)],['Hinge',fmt(l,5)]])+'<p class=qSub>At equal physical weights and mean A = '+fmt(T,4)+', the balanced theorem gives <b>L ≥ '+fmt(.94+2*T*(T-2.5)/3125,7)+'</b>. The sufficient RMS split limit from Report 43 is '+Math.sqrt(Math.max(0,2*T*(T-2.5)/3125/(13064+1.4*(T-1)))).toExponential(3)+'.</p>';
 }
 wire('qH1 qH2 qHM qTrace',draw);el('qOnlyD').onclick=()=>{el('qH1').value=0;el('qH2').value=0;el('qHM').value=200;el('qTrace').value=1;draw()};
}
