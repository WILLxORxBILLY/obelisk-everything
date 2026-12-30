function triple(){
 main.innerHTML=head('14　/　THE THREE-PLANE TEST','When pair statistics cannot coexist','At κ = 7/172 every common balanced radius is settled. The false pair distribution passes all positive-kernel tests, yet it asks for too little overlap between two neighbors of the same plane.')+
 box('<h2>One anchor, two negative neighbors</h2><div class=row><button id=left>W</button><label>ℓ '+input('level',200,100)+'</label><button id=right>D</button><span id=levelval></span></div><div id=triangle></div>',
 '<h2>Can the pair errors pay for the repair?</h2><p>Green is the required correction D. Orange is the maximum available from all angular losses if the law costs no more than W.</p><div id=capacity></div>')+
 note('The sharp W interval is [7/172, 1/6] on a common shell and for independent radii after squared-trace weighting. The unrestricted lower switch is open. The Phases view separates the certified global result around 1/8.',true);
 let set=i=>{el('level').value=i;draw()};
 function draw(){
  let i=+el('level').value,r=d.triple[i],l=num(r.l),contact=i==0||i==200;
  el('levelval').textContent=fmt(l,3)+'   ·   a = '+r.a;
  let s=line(279,45,117,164,N,2)+line(279,45,441,164,N,2)+line(117,164,441,164,contact?G:A,3,'6 4')+
    tx(279,18,'Anchor  x',N)+pt(279,45,13,N)+pt(117,164,12,G)+pt(441,164,12,G)+
    tx(158,88,'−'+r.v,N)+tx(400,88,'−'+r.v,N)+tx(279,151,'Overlap test',A)+tx(117,197,'Neighbor  y',G)+tx(441,197,'Neighbor  u',G);
  let w=28;
  for(let [k,c] of [['x',N],['y',G],['z',B]]){
   let n=504*num(r[k]);s+=line(w,230,w+n,230,c,12);w+=n
  }
  el('triangle').innerHTML=svg(250,s)+table(['Pair row','Cosine','Mass'],[['Self',1,fmt(num(r.x),6)],['Negative','−'+r.v,fmt(num(r.y),6)],['Contact',r.l,fmt(num(r.z),6)]])+
   stats([['Minimum · v² y',fmt(num(r.need))],['Available · ℓ y + (1−ℓ) x',fmt(num(r.have))]])+
   note(contact?(i?'D realizes this row on 16 vertices.':'W realizes this row on 10 vertices.'):'Impossible for independent samples. The missing overlap is '+fmt(num(r.need)-num(r.have),7)+'.',!contact);
  let x=j=>56+2.38*j,y=v=>262-88*v*1000;
  let p=tx(56,19,'Correction × 10³',gray,'start');
  for(let j=0;j<=5;j++)p+=line(56,y(j/2000),532,y(j/2000))+tx(46,y(j/2000)+5,fmt(j/2,1),gray,'end');
  for(let j=0;j<=200;j+=50)p+=tx(x(j),285,fmt(j/1000,2));
  p+=tx(290,308,'Threshold ℓ  =  1 − 2/a',N)+line(x(i),34,x(i),262,N,1,'5 3');
  for(let [k,c] of [['D',G],['cap',A]])p+=path(d.triple.map((a,j)=>[x(j),y(num(a[k]))]),c,3,k=='cap'?'7 4':'')+pt(x(i),y(num(r[k])),6,c);
  el('capacity').innerHTML=svg(321,p)+table(['Angular bound','Value'],[['Best pair certificate F',r.F],['Price required G',r.G],['Triple demand D',fmt(num(r.D),9)],['Maximum repair C (G − F)',fmt(num(r.cap),9)]])+
   note(contact?'The gap closes at this radius. Incidence and the contact angles force '+(i?'the demicube.':'the ten words.'):'Demand exceeds capacity by '+fmt(num(r.D)-num(r.cap),9)+'. The bound is strict for every interior ℓ, including between the plotted points.');
 }
 el('left').onclick=()=>set(0);el('right').onclick=()=>set(200);wire('level',draw)
}
function mixed(){
 main.innerHTML=head('15 – 16　/　MIXED RADII','Two ways to control cross terms','The midpoint test holds after averaging two independent orientations from the same law. The reversal test allows dependence on radius when each conditional law includes both signs equally.')+
 box('<h2>Two inverse radii</h2><div class=row><label>t '+input('ta',100,65)+'</label><label>s '+input('tb',100,80)+'</label></div><div id=tile></div>',
 '<h2>Where the endpoint is settled</h2><div id=regions></div>');
 let method=(t,s)=>{let u=((t+s)/2)**2,h=((t-s)/2)**2;return u<=.249?0:1.6*u-.28-.8*h>=.001?1:2};
 function draw(){
  let t=+el('ta').value/100,s=+el('tb').value/100,ct=31/(41*Math.sqrt(2)),x=t=>65+t*352,y=s=>375-s*352;
  let colors=['#e2dced','#c4e7de','#e9bd77'],names=['Baseline','Midpoint','Moment'],p='';
  for(let j=0;j<160;j++){
   let k=0;
   while(k<160){
    let f=method((k+.5)/160,(j+.5)/160),u=k++;
    while(k<160&&method((k+.5)/160,(j+.5)/160)==f)k++;
    p+=line(x(u/160),y((j+.5)/160),x(k/160),y((j+.5)/160),colors[f],2.5)
   }
  }
  for(let i=0;i<=5;i++)p+=tx(x(i/5),398,fmt(i/5,1))+tx(51,y(i/5)+4,fmt(i/5,1),gray,'end');
  p+=tx(248,421,'t = 1 / √a',N)+tx(15,203,'s',N)+line(x(0),y(0),x(1),y(1),gray,1.5,'4 3')+
   '<rect x="'+x(ct)+'" y="23" width="'+(1-ct)*352+'" height="'+(1-ct)*352+'" fill="none" stroke="'+B+'" stroke-width="2"/>';
  for(let j=0;j<3;j++)p+=line(438,51+j*35,456,51+j*35,colors[j],12)+tx(465,56+j*35,names[j],N,'start');
  p+=line(438,167,456,167,B,2)+tx(465,172,'Reversal',B,'start');
  for(let [n,a] of [['W',2],['D',2.5]]){
   let v=1/Math.sqrt(a);p+=pt(x(v),y(v),5,N)+tx(x(v)+(n=='W'?12:-14),y(v)-7,n,N)
  }
  p+=pt(x(t),y(s),8,A);
  let j=method(t,s),even=Math.min(s,t)>=ct;
  el('tile').innerHTML=svg(433,p)+stats([['t',fmt(t,2)],['s',fmt(s,2)],['Proof branch',names[j]]])+note('The diagonal uses a common radius. Zero denotes a compactification boundary. The blue box is the additional certified range for conditional reversal.');
  let pair=t*s>0;
  el('regions').innerHTML=table(['Assumption','Scope at κ = 7/172'],[['Same angular law at each radius','W or D'],['Equal signs at each radius, a ≤ 3362/961','W'],['All planes in one ℝ⁵ hyperplane','Strictly above W'],['Any of the original 26 rays','W or D'],['Balanced, price index ≤ 10','W'],['Index ≤ 10, determinant ≤ 1¹','W'],['All admissible measures','Open']])+
  note('¹ At trace four. This pair '+(even?'lies inside':'lies outside')+' the reversal box. The whole law must meet its hypotheses.',!even)+
  '<h3 style="margin-top:24px">Midpoint guarantee</h3><p>Mean cross price in units 64(S + κT)/(1 + 4κ). The extra term is a lower bound on the cost of unequal radii.</p>'+
  table(['Quantity','Value'],[['a',t?fmt(1/t/t,5):'boundary'],['b',s?fmt(1/s/s,5):'boundary'],['Effective squared radius',t+s?fmt(4/(t+s)**2):'boundary'],['Premium above 47/50',pair?fmt(((t-s)/(t*s))**2/4000,10):'compact limit']])+
  note('Any balanced improvement must correlate radius with orientation. It must also use all six ambient directions. Neither condition alone supplies a competitor.',true);
 }
 wire('ta tb',draw)
}
function localGraph(){
 main.innerHTML=head('17　/　CONTACT RIGIDITY','How much can the support move?','At the crossing, both configurations resist small clouds of arbitrary split spectra. Every contact imposes four real equations. Only thirty simultaneous directions survive their linearization.')+
 box('<h2>Contacts at distance two</h2><div class=row>'+select('support',['Ten words W','Demicube D'])+'<label>Anchor '+input('anchor',9,0)+'</label></div><div id=network></div>',
  '<h2>Collective constraints</h2><div id=dimensional></div>');
 function draw(){
  let j=+el('support').value,r=d.contacts[j],n=+r.N,a=el('anchor');a.max=n-1;let k=+a.value;
  let pos=i=>[280+167*Math.cos(i*2*Math.PI/n-Math.PI/2),198+167*Math.sin(i*2*Math.PI/n-Math.PI/2)];
  let p='',near=new Set();
  for(let e of d.edges)if(e.law==r.law&&+e.edge){
   let i=+e.i,h=+e.j,active=i==k||h==k;if(active)near.add(i==k?h:i);
   let z=line(...pos(i),...pos(h),active?G:'#d6e0e3',active?2.8:1.1);p=active?p+z:z+p;
  }
  for(let i=0;i<n;i++){
   let [x,y]=pos(i);
   p+='<g class="act" data-node="'+i+'">'+pt(x,y,15,i==k?A:near.has(i)?G:N,'Vertex '+(i+1))+tx(x,y+4,i+1,'#fff')+'</g>'
  }
  el('network').innerHTML=svg(394,p)+stats([['Vertex',k+1],['Neighbors',near.size],['Edges',r.edges]])+note('Click a vertex to inspect its contacts. Orange is the anchor and green marks its neighbors. The circular layout shows adjacency only.');
  document.querySelectorAll('[data-node]').forEach(b=>b.onclick=()=>{a.value=b.dataset.node;draw()});
  let u=15*n;
  el('dimensional').innerHTML=table(['Linear map','Real dimension'],[['Shape variables',u],['Contact equations',4*r.edges],['Vector rank',r.vector_rank],['Bivector rank',r.bivector_rank],['Total rank',r.rank],['Kernel',u-r.rank]])+
   '<h3 style="margin-top:20px">Second-order cost at the crossing</h3>'+
   table(['Surviving modes','Count','Coefficient'],[['Unitary changes',15,0],['Translation',5,r.translation_net],['Spectral splitting',10,r.split_net]])+
   note('Coefficients use the coordinates of Report 17 after minimizing mass changes. Growth is strict modulo unitary rotations.')+
   '<h3 style="margin-top:20px">Local interval · β = 4κ / (1 + 4κ)</h3>'+
   note(j?'D remains a strict local minimum through β = (2 + √10)/18. At the endpoint the translation cost first appears at fourth order.':'W remains a strict local minimum for 0 ≤ β < 3/5. At 3/5 a collective translation with changed weights lowers the price.',true);
 }
 wire('support anchor',draw)
}
function identification(){
 main.innerHTML=head('18　/　COUNTS AND CLOCKS','Which experiment recovers a selector?','A and B are exact positive count laws at cap 2m. They give the same target dimension and the same invariant pair marginals. A shared count with three fresh histories separates them.')+
 box('<h2>Two request laws</h2><div class=row>'+select('markm',['m = 2','m = 3','m = 4','m = 5'])+'<label>Dimension j '+input('jj',2,0)+'</label></div><div id=selectbars></div>',
 '<h2>Reading the held dimension</h2><div id=returns></div>');
 el('markm').value=2;
 function draw(){
  let m=+el('markm').value+2;el('jj').max=m;let j=+el('jj').value;
  let laws=['a','b'].map(law=>d.newselectors.filter(a=>a.m==m&&a.law==law).map(a=>num(a.mass))),n=2*m+1,max=Math.max(...laws.flat()),w=499/n;
  let s=tx(44,18,'A',B)+tx(86,18,'B',G)+tx(537,18,'Probability mass',gray,'end');
  for(let i=0;i<4;i++){let y=232-62*i;s+=line(43,y,543,y)+tx(38,y+5,fmt(max*i/3,2),gray,'end')}
  for(let i=0;i<n;i++){
   let x=43+w*(i+.5);s+=tx(x,253,i);
   for(let a=0;a<2;a++){
    let v=laws[a][i],u=x+(a-.5)*w*.32;
    s+=line(u,232,u,232-186*v/max,[B,G][a],w*.28)
   }
  }
  let r=d.newranks.find(x=>x.m==m);
  el('selectbars').innerHTML=svg(263,s)+
   '<p style="text-align:center">Requested turns N per history</p>'+
   table(['At an interior selector','Free dimensions'],[['Exact J only',m],['All iid angular samples plus J',m-1],['J and all shared-count pair marginals',r.after_pairs],['J and collision bit jointly',0]])+
   note('The shared-count experiment draws one N for a dimension and two axes. The joint law identifies the selector up to cap '+(2*m+1)+'. At cap '+(2*m+2)+' it loses injectivity.')+
   (m>=4?note('These two selectors also match every ordinary iid angular sample law.'+(m==5?' Even the mean request counts agree.':'')):'');
  let rows=d.newclock.filter(a=>a.m==m&&a.J==j),delta=d.changes.find(a=>a.m==m&&a.J==j);
  let contrasts=d.changes.filter(a=>a.m==m),scale=Math.max(...contrasts.map(a=>Math.abs(num(a.lag2_return))));
  let pp=tx(42,20,'Lag-two return difference  ·  B minus A',N,'start')+line(47,108,529,108);
  contrasts.forEach((a,k)=>{
   let x=54+(k+.5)*465/(m+1),h=66*num(a.lag2_return)/scale;
   pp+=line(x,108,x,108-h,k==j?A:B,28)+tx(x,221,'j = '+k)+tx(x,108-h+(h>0?-8:20),num(a.lag2_return).toExponential(1),N,'middle',12)
  });
  el('returns').innerHTML=svg(240,pp)+table(['j = '+j,'Law A','Law B','Δ'],[['One step','lag1_return'],['Two steps','lag2_return'],['J and hit','mass_hit']].map(([name,k])=>[name,...rows.map(a=>fmt(num(a[k]),7)),num(delta[k])?num(delta[k]).toExponential(3):'0']))+
   stats([['Linear rank',2*(m+1)],['Predictive states','Countably infinite']])+
   note('At guest attempts each of the '+(2*m+2)+' hidden names has equal occupation. Adjacent held dimensions conceal the selector. All lag-two return rates together recover it.')+
   note('This clock needs fresh iid blocks and waits through the next match. One block uses 3 E[N] requests. Attempt time, executed changes and record entropy use different units.',true);
 }
 wire('markm jj',draw)
}
