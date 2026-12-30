function fourLaw(){
 main.innerHTML=head('20　/　THE SAMPLING TEST','Four real planes can still give the wrong pairs','At κ = 7/172 we need independent draws from a single probability measure. A coordinated draw of four planes can reproduce every relaxed pair statistic, including those that no such independent sampler can realize.')+
 box('<h2>Exchangeable draw · four slots</h2><div class=row><label>Shell ℓ '+input('fourlevel',200,100)+'</label><b id=flab></b></div><div id=fbox></div>',
 '<h2>Independent draw · two radii</h2><div class=row><label>Mass on D '+input('massd',100,50)+'</label><b id=mlab></b></div><div id=mbox></div>')+
 note('The left experiment tests admissibility. The right curve is a realized family of independent mixtures in the same Clifford star. The general lower bound also holds for different angular 3-designs and different stars at every squared radius from 2 to 5/2. The unrestricted minimum remains open.',true)
 function draw(){
  let i=+el('fourlevel').value,r=d.four[i],l=num(r.l),j=+el('massd').value,u=d.mixtures[j];
  el('flab').textContent=r.l+'  ·  a = '+d.triple[i].a;
  el('mlab').textContent=j+'%';
  let s='';
  for(let k=0;k<3;k++){
   let x=89+191*k,vs=[[x-46,54],[x+46,54],[x-46,140],[x+46,140]];
   s+=tx(x,20,['All equal','Matching','All contacts'][k],N);
   if(k){
    for(let a=0;a<4;a++)for(let b=0;b<a;b++){
     let hit=k==1&&a%2==1&&b==a-1;
     s+=line(...vs[a],...vs[b],hit?A:'#8eb6bf',hit?4:1.7,hit?'':'5 3')
    }
    vs.forEach(v=>s+=pt(...v,9,N))
   }else s+=pt(x,97,23,N)+tx(x,102,'×4','#fff');
   let mass=num([r.all,r.match,r.clique][k]);
   s+=tx(x,180,fmt(100*mass,2)+'%',N)+line(x-75,198,x+75,198,L,8)+line(x-75,198,x-75+150*mass,198,[N,A,B][k],8)
  }
  let x=k=>37+2.47*k,y=v=>340-33500*v;
  s+=tx(37,233,'Rooted deficit · positive rules out iid',N,'start')+line(37,340,531,340)+
   path(d.four.map((r,k)=>[x(k),y(num(r.gap))]),A,3)+pt(x(i),y(num(r.gap)),6,N)+tx(37,363,'W',G)+tx(531,363,'D',G);
  el('fbox').innerHTML=svg(374,s)+stats([['Matched cosine','−'+d.triple[i].v],['Rooted deficit',fmt(num(r.gap),8)]])+note(i&&i<200?'All pair positivity tests pass. Independent sampling fails by '+r.gap+'.':'The pair law is attainable at this endpoint. The four-slot draw itself need not be independent.',!!(i&&i<200))
  x=k=>53+4.77*k;y=v=>314-(v-.94)*930;
  let p=tx(54,21,'Price L',gray,'start')+tx(530,21,'W and D in the same basis',gray,'end');
  for(let t of [.94,1,1.06,1.12,1.18])p+=line(53,y(t),530,y(t))+tx(44,y(t)+5,fmt(t,2),gray,'end')
  for(let k of [0,25,50,75,100])p+=tx(x(k),342,k+'%');
  p+=path(d.mixtures.map((v,k)=>[x(k),y(num(v.price))]),B,3)+path(d.mixtures.map((v,k)=>[x(k),y(.94+num(v.premium))]),G,4,'5 3')+
    line(x(j),y(num(u.price)),x(j),y(.94+num(u.premium)),N,1,'3 3')+pt(x(j),y(num(u.price)),6,B)+pt(x(j),y(.94+num(u.premium)),6,G);
  el('mbox').innerHTML=svg(355,p)+table(['Price comparison','Exact','Decimal'],[['Realized · blue',u.price,fmt(num(u.price),6)],['Lower premium · green',u.premium,fmt(num(u.premium),6)],['Target','47/50','0.940000']])+note('Independent cross pairs cost 73/50. Every nontrivial mixture loses. The green line shows the target plus the certified premium. The radial weighting changes D’s mass to '+u.weightedD+'.')
 }
 wire('fourlevel massd',draw)
}
function splitView(){
 main.innerHTML=head('22, 22B, 25　/　ARBITRARY ORIENTATIONS','Two different tests for split eigenvalues','On the left, one operator faces all ten words. On the right, every operator in the measure may move. Both tests use trace-four shapes and the same crossing price.')+
 box('<h2>Insertion against W · certified cover</h2><div class=row><label>Cell '+input('cell22',32,0)+'</label><button id=weak22>Least margin</button></div><div id=ledger22></div>',
 '<h2>Whole measure · sufficient exclusion</h2><div class=row><label>Cap parameter ℓ '+input('ell25',80,80)+'</label>'+select('meet25',['Any planes','All meet pairwise'])+'</div><div id=local25></div>')+
 note('W is strictly stable even under weak admixtures of remote split spectra. The 33 cells certify its insertion test only. Analogous split insertions against D are unresolved. Two false scalar controls are documented in 22B.',true)
 function draw(){
  let j=+el('cell22').value,rows=d.certs,r=rows[j],val=u=>Math.min(num(u.leastAverage),num(u.leastBernstein)),x=a=>53+473*(a-1.4)/16.6,y=q=>260-208*q;
  let s=tx(52,23,'s / U(A)',N,'start')+tx(526,23,'Lower margins  ·  dark = smaller',gray,'end');
  rows.forEach((u,i)=>{
   let a=x(num(u.Amin)),b=x(num(u.Amax)),m=y(num(u.ratioMax)),n=y(num(u.ratioMin));
   let t=Math.min(1,Math.max(0,(Math.log10(val(u))+4.2)/3.2)),col='hsl(173,43%,'+(29+54*t)+'%)';
   s+='<rect class="act" data-box="'+i+'" x="'+a+'" y="'+m+'" width="'+(b-a)+'" height="'+(n-m)+'" fill="'+col+'" stroke="#fff" stroke-width="1.4"><title>Cell '+(i+1)+' · '+val(u).toExponential(6)+'</title></rect>'
  });
  let a=x(num(r.Amin)),b=x(num(r.Amax)),m=y(num(r.ratioMax)),n=y(num(r.ratioMin));
  s+='<rect x="'+a+'" y="'+m+'" width="'+(b-a)+'" height="'+(n-m)+'" fill="none" stroke="#ee9c27" stroke-width="4" pointer-events="none"/>';
  for(let k of [1.4,4,7,10,13,16,18])s+=tx(x(k),281,k);
  for(let k of [0,.25,.5,.75,1])s+=tx(43,y(k)+4,k,gray,'end')
  s+=tx(287,306,'A = τ((Y − I)²) − 1',N);
  rows.forEach((u,i)=>{let xx=53+473*i/32;s+=line(xx,396,xx,396-14*(5+Math.log10(val(u))),i==j?A:B,7)});
  s+=tx(52,328,'Minimum per cell · log scale from 10⁻⁵',gray,'start');
  el('ledger22').innerHTML=svg(407,s)+table(['Cell '+(j+1)+' of 33','Lower','Upper'],[['A',r.Amin,r.Amax],['s / U(A)',r.ratioMin,r.ratioMax]])+
   stats([['Bernstein margin',num(r.leastBernstein).toExponential(5)],['Mean margin',num(r.leastAverage).toExponential(5)]])+note('Click a cell. All 28,512 coefficients and 132 corner tests pass. Here s measures squared bivector content. U(A) is its upper cap. Outside the 33-cell domain the proof is analytic. Only W itself gives equality.')
  main.querySelectorAll('[data-box]').forEach(e=>e.onclick=()=>{el('cell22').value=e.dataset.box;draw()});
  let k=+el('ell25').value,u=d.strips[k],meet=+el('meet25').value,coef=meet?90:14400,allow=w=>Math.sqrt(num(w.max_E_square)*(14400/coef)),max=1.14*Math.max(...d.strips.map(allow));
  x=a=>62+5.82*a;y=a=>280-221*a/max;
  let p=tx(62,23,'Allowed RMS splitting × 10³',N,'start')+tx(527,23,'Sufficient bound',G,'end');
  for(let v of [0,.25,.5,.75,1])p+=line(62,y(v*max),528,y(v*max))+tx(54,y(v*max)+5,fmt(1000*v*max,2),gray,'end')
  for(let h of [0,20,40,60,80])p+=tx(x(h),301,fmt(h/1000,2))
  let pts=d.strips.map((w,i)=>[x(i),y(allow(w))]);
  p+='<polygon fill="#d4efe3" points="'+[...pts,[528,280],[62,280]].map(u=>u.join(',')).join(' ')+'"/>'+path(pts,G,3)+pt(...pts[k],6,N)+tx(295,327,'ℓ  ·  cap b = 2 / (1 − ℓ)',N);
  el('local25').innerHTML=svg(342,p)+table(['Sufficient condition','Value'],[['Cap b',u.cap],['Minimum mean R²',fmt(num(u.minimum_mean),9)],['Upper RMS split',allow(u).toExponential(6)],['Split penalty coefficient',coef]])+
   note('Use spectra 1 + R ± p and 1 − R ± q. Require R ≥ 21/20, R² ≤ b and the indicated mean. Green gives strict exclusion for ℓ > 0. RMS refers to √E[(p² + q²)/2].')+
   note('Above the curve this estimate is inconclusive. The curve connects 81 rational slices of a continuous theorem.',true)
 }
 el('weak22').onclick=()=>{el('cell22').value=d.certs.findIndex(v=>num(v.leastBernstein)==Math.min(...d.certs.map(u=>num(u.leastBernstein))));draw()};
 wire('cell22 ell25 meet25',draw);el('weak22').click()
}
function indicesView(){
 main.innerHTML=head('21, 23　/　NECESSARY SUPPORT SIZE','How many independent cost directions?','The positive index counts positive eigenvalues of the actual cost matrix on finite subsets. Even allowing arbitrary splittings, traces and orientations, ten directions suffice to force the word bound.')+
 box('<h2>Any normalized support</h2><div class=row><label>Index cap '+input('pindex',90,1)+'</label><b id=pidx></b></div><div id=boundR></div>',
 '<h2>Stationary positive definite witness</h2><div class=row><label>Mean determinant root '+input('detg',200,150)+'</label><label>Split excess '+input('splg',100,0)+'</label></div><div id=boundG></div>')+
 note('Independent exclusion for balanced points at any radius. Conditional on the unsigned plane and radius, keeping both signs at probabilities of at least 1/20 forces the W bound. The proof checks 135 closed cells. A one-sided law such as D escapes this test.')
 function draw(){
  let i=+el('pindex').value,j=+el('detg').value,r=d.indices[i],g=d.bounds[j],e=+el('splg').value/100;
  el('pidx').textContent=r.index;
  let x=k=>53+474*Math.log(1+k/10)/Math.log(10),y=v=>296-262*v;
  let s=tx(54,16,'Certified lower bounds',N,'start');
  for(let t of [0,.2,.4,.6,.8,1])s+=line(53,y(t),527,y(t))+tx(46,y(t)+5,fmt(t,1),gray,'end');
  for(let h of [10,15,20,30,50,70,100])s+=tx(x(h-10),317,h);
  s+=tx(294,340,'Positive index  ·  log scale',gray);
  for(let [f,col] of [['s_floor_low',G],['crossing_floor_low',B]]){
   s+=path(d.indices.map((u,k)=>[x(k),y(num(u[f]))]),col,3)+pt(x(i),y(num(r[f])),6,col)
  }
  el('boundR').innerHTML=svg(350,s)+table(['Normalized objective','Lower bound','W'],[['Pure 64S  ·  green',fmt(num(r.s_floor_low),7),'4/5'],['Crossing L  ·  blue',fmt(num(r.crossing_floor_low),7),'47/50']])+
    note('Each curve uses the index of its own price. The bounds are sharp at 10. Higher-index points on these curves are lower estimates only. No competing measure is asserted.',i>0);
  x=k=>52+2.37*k;y=v=>296-6.1*v;
  let rad=u=>num(u.index_bound)+e*num(u.split_coefficient);
  let p=tx(52,16,'Required rank before integer rounding',N,'start');
  for(let t of [0,10,20,30,40])p+=line(52,y(t),526,y(t))+tx(44,y(t)+5,t,gray,'end');
  for(let t of [0,.5,1,1.5,2])p+=tx(x(t*100),317,t);
  p+=path(d.bounds.slice(0,201).map((v,k)=>[x(k),y(rad(v))]),G,3)+line(52,y(10),526,y(10),A,2,'5 3')+
    tx(292,340,'G = mean √det X',N)+pt(x(100),y(10),6,B)+tx(x(100)-10,y(10)-15,'W',B)+pt(x(150),y(16),6,B)+tx(x(150)-10,y(16)-16,'D',B)+pt(x(j),y(rad(g)),7,A)
  let minN=Math.max(11,Math.floor(rad(g)+1e-9)+1);
  el('boundG').innerHTML=svg(350,p)+stats([['G',g.G],['E[a − 1 − g]',fmt(e,2)],['Strict failure needs','≥ '+minN]])+
    note('The orange line is the ten-direction barrier. W and D attain the green estimate at zero splitting. A strict failure must lie above both bounds. Independent triple comparisons can raise the required rank further.')
 }
 wire('pindex detg splg',draw)
}
function markedView(){
 let a=d.bias.filter(r=>r.beta=='7/50');
 main.innerHTML=head('24　/　F18 AND THE ATTEMPT CLOCK','When a record rules out a shared count','On the left the unsigned axis law is fixed by frame bias. On the right the common count must explain the dimension, axis, radius mark and lag-two probe together. The attempt clock uses independent blocks and waits through a match.')+
 box('<h2>Best radius given the axis probabilities</h2><div class=row>'+select('bias24',a.map(r=>'Bias '+r.bias))+'</div><div id=cost24></div>',
 '<h2>One off-star axis · profile 3</h2><div class=row>'+select('witness24',['Radius² 1','Radius² 2'])+'<span>Two positive definite clocks</span></div><div id=tail24></div>')+
 note('Exact independent selection has bias at most 4/13. The best such price is 2766/1625. Transporting one common frame for the entire law gives W at 47/50. These experiments differ even at the same mean count of 240/91 requests.')
 function draw(){
  let i=+el('bias24').value,r=a[i],j=+el('witness24').value,rows=d.tails.slice(3*j,3*j+3);
  let x=t=>47+478*t,y=v=>313-215*(v-.9),kv=num(r.bias);
  let cost=t=>1+(1+2*t*t)/15+.688*(1-t*t),h=t=>cost(t)+5*(1+2*t)**2/225*(12*(1-t)/(1+2*t)-1.3);
  let s='<rect x="'+x(1/7)+'" y="37" width="'+(x(4/13)-x(1/7))+'" height="276" fill="#e1f3ec"/>'+tx(48,19,'L  ·  κ = 7/172',N,'start')+tx(x(107/146),19,'Switch 107/146',N);
  for(let t of [1,1.25,1.5,1.75,2])s+=line(47,y(t),525,y(t))+tx(40,y(t)+4,t,gray,'end')
  s+=line(x(107/146),37,x(107/146),313,N,1,'4 3');
  for(let t of [0,.2,.4,.6,.8,1])s+=tx(x(t),334,t);
  for(let [f,c] of [[cost,B],[h,V]])s+=path(range(201).map(u=>[x(u/200),y(f(u/200))]),c,3)+pt(x(kv),y(f(kv)),6,c);
  s+=tx(285,357,'Bias λ = E[(5/8)ᴺ]',N)
  el('cost24').innerHTML=svg(369,s)+table(['Realized assignment','L','Exact'],[['Projection · blue',fmt(num(r.projections)),r.projections],['Hybrid · violet',fmt(num(r.hybrid)),r.hybrid]],r.winner=='both'?-1:r.winner=='hybrid'?1:0)+note('Green shows the Beal range (1/7, 4/13]. All axes have squared radius one in the projection law. The hybrid raises only the five starting axes to two. The selected minimum is '+r.minimum+'.')
  let p=tx(28,22,'Lag-two change  ·  clock B minus A',N,'start')+line(28,135,530,135);
  let scale=Math.max(...rows.map(v=>Math.abs(num(v.lag2_change))));
  rows.forEach((u,k)=>{
   let h=num(u.lag2_change),cx=109+167*k,Y=135-79*h/scale;
   p+=line(cx,135,cx,Y,k==2?A:B,26)+tx(cx,Y+(h>0?-10:21),h.toExponential(4),N)+tx(cx,259,'J = '+k,N)
  });
  el('tail24').innerHTML=svg(273,p)+table(['Record','Clock A','Clock B'],[['All adjacent tests','Same','Same'],['Zero-count functional',rows[0].test_A,rows[0].test_B],['Shared count','Possible','Impossible']])+
    note(j?'This mark passes the one-sided test alone. The first mark still rules out clock B.':'A positive value is impossible at any count cap, even with an infinite tail. Clock B is ruled out by +3/1,000,000.',true)+
    note('Zero on the entire off-star group certifies counts through five in the model. The unmarked axis record detects support through ten. No inference about arbitrary clocks follows.')
 }
 el('bias24').value=a.findIndex(t=>t.bias=='4/13');wire('bias24 witness24',draw)
}
function capView(){
 main.innerHTML=head('26　/　POSITIVE INDEX AND LOCAL SPECTRA','A finite ceiling for a balanced counterexample','A positive definite witness can have at most 100 points whose product spectra are pairwise real and nonnegative. Drawing one common reference plane turns that local count into a global size bound.')+
 box('<h2>Smallest possible witness · upper cutoffs</h2><div class=row><label>Cap on a '+select('rcap',d.caps.map(r=>r.squared_radius_cap))+'</label></div><div id=ccount></div>',
 '<h2>Which split shapes still count?</h2><div class=row><label>R '+input('sep26',200,50)+'</label><label>Split fraction '+input('spr26',100,18)+'</label></div><div id=cost26></div>')+
 note('The lower size threshold is 11 at the crossing. For arbitrary balanced correlations the upper cutoff is finite. Only 6,064 points are needed in the single-star alternative. Neither search has been exhausted.',true)
 function draw(){
  let j=+el('rcap').value,v=d.caps[j],x=k=>58+58*k,y=t=>312-32*Math.log10(t),
    s=tx(58,20,'Upper bound · logarithmic scale',N,'start');
  for(let k=2;k<=8;k+=2)s+=tx(49,y(10**k)+4,'10^'+k,gray,'end')+line(58,y(10**k),530,y(10**k));
  d.caps.forEach((r,i)=>s+=tx(x(i),308,r.squared_radius_cap));
  s+=tx(289,335,'Squared radius cap',N);
  for(let [n,col] of [['all_planes_index',G],['single_star_index',B]]){
   s+=path(d.caps.map((r,i)=>[x(i),y(+r[n])]),col,2);
   d.caps.forEach((r,i)=>s+=pt(x(i),y(+r[n]),i==j?8:4,i==j?A:col))
  }
  el('ccount').innerHTML=svg(349,s)+stats([['All planes · green',(+v.all_planes_index).toLocaleString('en-US')],['One star · blue',(+v.single_star_index).toLocaleString('en-US')]])+
    note('The dots give rigorously rounded bounds. Connecting lines guide the eye. Smaller caps can be useful even where other arguments already exclude a cheaper law.')
  let R=1+(+el('sep26').value)/100,w=+el('spr26').value/100;
  let a=(1+R)*(1-w),b=(R-1)*(1+w),g=a>b?(a-b)/(a+b):0,p=((1-Math.sqrt(1-g*g))/2)**4;
  let q=tx(45,24,'Magnitudes at trace four',N,'start');
  for(let [i,lo,hi,c,label] of [[0,a,(1+R)*(1+w),G,'Positive slots'],[1,(R-1)*(1-w),b,V,'Negative']]){
   let Y=78+82*i;
   q+=tx(45,Y-19,label,c,'start')+line(45,Y,517,Y,L,2)+line(45+59*lo,Y,45+59*hi,Y,c,6)+pt(45+59*lo,Y,6,c)+pt(45+59*hi,Y,6,c)
  }
  for(let i=0;i<=8;i++)q+=tx(45+59*i,193,i);
  q+=tx(45,242,'Inclusion probability for one reference plane',N,'start')+line(45,273,517,273,L,8)+line(45,273,45+472*16*p,273,G,8)+tx(45,301,'0')+tx(517,301,'1/16');
  el('cost26').innerHTML=svg(316,q)+table(['R = '+fmt(R,2)+'  ·  fraction '+fmt(w,2),'Value'],[['Least positive slot',fmt(a,4)],['Largest negative magnitude',fmt(b,4)],['Relative separation',fmt(g,5)],['Cap probability',p?p.toExponential(6):'0']])+
   note((p?'The point contributes to the count.':'No cap charge here. The count alone leaves this region open.')+' All cap probabilities on one positive definite support must sum to at most 100.',!p)
 }
 el('rcap').value=8;wire('rcap sep26 spr26',draw)
}
