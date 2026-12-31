// Four additional offline views. Decimal displays are illustrations of the exact reports.
const row10=i=>sign9[i].map(s=>s<0?'−':'+').join(''),cos10=(i,j)=>dot9(sign9[i],sign9[j])/5;
function qGraph10(){
 main.innerHTML=head('59    /    FROM EVERY ROW TO THE WHOLE LAW','A minimizing law must have sixteen classes',
 'At a nonpositive minimum of the relaxed problem in the proved band, each row splits into three separated angle ranges. Pick an anchor. Its five opposite neighbors give coordinates for the ten remaining classes.')+
 box('<h2>Which two neighbors identify each row?</h2><div class=row><label>Anchor '+select('anchor10',sign9.map((_,i)=>i+'   '+row10(i)))+'</label><label>Outer row <select id="code10"></select></label></div><div id=graph10></div>',
 '<h2>Recovered directions  ·  ideal cosines</h2><div id=matrix10></div>')+
 note('The rings show incidence. The proof uses exact mass bounds and approximate inner products. The sign rows come from the native comparisons. Normalization, sampling and the cost are supplied separately.');
 const others=i=>range(16).filter(j=>cos10(i,j)==.2);
 function draw(){
  let i=+el('anchor10').value,five=range(16).filter(j=>cos10(i,j)==-.6),ten=others(i),k=ten[+el('code10').value];
  const pos=(a,j,r)=>[193+r*Math.cos(2*Math.PI*j/a.length-Math.PI/2),181+r*Math.sin(2*Math.PI*j/a.length-Math.PI/2)];
  let s='',a=[i,...five,...ten],code=five.filter(j=>cos10(j,k)<0);
  five.forEach((u,j)=>{
   s+=line(193,181,...pos(five,j,81),V,2);
   ten.forEach((v,l)=>{if(cos10(u,v)<0)s+=line(...pos(five,j,81),...pos(ten,l,158),v==k?A:'#cbd8dd',v==k?3:1.4)})
  });
  function node(u,x,y,c){return pt(x,y,16,c,row10(u),'class="act" data-anchor="'+u+'"')+tx(x,y+4,u,'white')}
  s+=node(i,193,181,N);
  five.forEach((j,h)=>s+=node(j,...pos(five,h,81),code.includes(j)?A:V));
  ten.forEach((j,h)=>s+=node(j,...pos(ten,h,158),j==k?A:G));
  s+=key9(385,57,N,'Anchor')+key9(385,85,V,'Five neighbors')+key9(385,113,G,'Ten outer rows')+key9(385,141,A,'Selected code')+
    tx(386,200,'ROW   '+k,gray,'start',13)+tx(386,234,row10(k),N,'start',23)+tx(386,280,'OPPOSITE TO',gray,'start',13)+tx(386,311,code.join('   &   '),A,'start',22);
  el('graph10').innerHTML=svg(361,s)+table(['Anchor','Five opposite','Code for '+k],[[i,five.join(', '),code.join(', ')]]);
  el('graph10').querySelectorAll('[data-anchor]').forEach(n=>n.onclick=()=>{el('anchor10').value=n.dataset.anchor;reset()});
  let g=grid9(33,37,(p,q)=>p==q?N:cos10(a[p],a[q])<0?V:'#89c8b3');
  a.forEach((v,j)=>{g+=tx(42+19*j,27,v,v==k?A:N,'middle',11)+tx(24,50+19*j,v,v==k?A:N,'end',11)});
  let z=37+a.indexOf(k)*19;g+=line(30,z,339,z,A,2)+line(30,z+18,339,z+18,A,2);
  el('matrix10').innerHTML=svg(357,g+key9(368,85,N,'1     ·     self')+key9(368,119,'#89c8b3','1/5     ·     adjacent')+key9(368,153,V,'−3/5     ·     opposite')+tx(369,218,'UNORDERED',gray,'start',12)+tx(369,248,'80 contacts',G,'start',19)+tx(369,278,'40 opposites',V,'start',19))+
   table(['Row class','Mass under ν','Count'],[['Same','0.060 to 0.065',1],['Opposite','0.3055 to 0.3195',5],['Adjacent','By complement',10]]);
 }
 function reset(){el('code10').innerHTML=opts(others(+el('anchor10').value).map(j=>j+'   '+row10(j)));draw()}
 el('anchor10').oninput=reset;el('code10').oninput=draw;reset()
}
function qBand10(){
 main.innerHTML=head('59   /   ARBITRARY DEPENDENCE WITHIN A DRAW','How much splitting does the bound allow?',
 'Fix |x| ≤ 0.00005 with x = 0.8 − 2/a. The chart uses two different probability weights. The horizontal axis uses the radius-weighted law ν. The vertical axis uses the shape law μ. Both endpoints of a pair are independent draws.')+
 box('<h2>Two-sided band near a = 5/2</h2><div class=row><label>RMS mark '+input('mark10',60,40)+'</label><label>RMS split '+input('split10',16,7)+'</label></div><div id=band10></div>',
 '<h2>From an average to every contact</h2><div id=pay10></div>')+
 note('Green is a proved sufficient region for L ≥ 47/50. Gray means this test leaves the sign open. Atoms, continuous laws and correlated orientations are permitted. The price bound is rigorous over the rectangle left of the dashed line, including where it is negative.');
 function draw(){
  let r=+el('mark10').value,h=+el('split10').value,lim=45e6/Math.sqrt(16250000000000),val=.0004*r*r*1e-16-6.5e9*h*h*1e-28;
  const X=t=>70+7.6*t,Y=t=>304-16*t;
  let s=sw9(70,48,456,256,'#eff2f4')+'<polygon points="70,304 412,304 412,'+Y(lim)+'" fill="#c6ebde"/>';
  for(let t=0;t<=60;t+=15)s+=line(X(t),48,X(t),304,t==45?N:L,1.2,t==45?'5 4':'')+tx(X(t),324,t);
  for(let t=0;t<=16;t+=4)s+=line(70,Y(t),526,Y(t),L)+tx(57,Y(t)+5,t,gray,'end');
  let ok=r<=45&&h<=r*1e6/Math.sqrt(16250000000000);
  s+=tx(69,29,'Root mean square split   /   10⁻¹⁴',N,'start')+tx(292,354,'Root mean square mark   /   10⁻⁸',N)+line(70,304,412,Y(lim),G,2.5)+tx(214,107,'Undecided by this test',gray)+tx(319,276,'Proved',G)+pt(X(r),Y(h),7,ok?G:A);
  el('band10').innerHTML=svg(369,s)+table(['RMS x','RMS e','Lower bound on L − 0.94'],[[r+' × 10⁻⁸',h+' × 10⁻¹⁴',r>45?'Out of band':val.toExponential(4)]]);
  const s0=8e-7,z=2.1e-13;
  let keys=['Two fixed rows','Conditional pair','Hinge rounding','Mixed product','Mixed mark'],amount=[2*s0/.06/1.1,.661*z/.06**2/1.1,3*.31e-6/1.1,2*s0/.06/2.6,10*.00005**2].map(v=>2.501*v*1e6),colors=[G,V,B,'#5aa790',A],q='',top=0;
  for(let t=0;t<5;t++){
   q+=sw9(30+4.92*top,55,4.92*amount[t],45,colors[t])+key9(32,172+t*34,colors[t],keys[t])+tx(516,172+t*34,fmt(amount[t],5),N,'end',15);top+=amount[t]
  }
  q+=line(522,39,522,111,N,2)+tx(521,26,'Ceiling  100',N,'end')+tx(30,26,'Scaled displacement   /   10⁻⁶',N,'start')+tx(30,123,'0',gray,'start')+tx(30+4.92*top,123,fmt(top,3),G,'end',16);
  el('pay10').innerHTML=svg(346,q+line(32,323,518,323))+table(['At the penalized minimum','Uniform bound'],[['Mean slack in every row','8 × 10⁻⁷'],['Scaled error on all 80 contacts','< 10⁻⁴']]);
 }
 wire('mark10 split10',draw)
}
function qSupport10(){
 main.innerHTML=head('57    /    A GLOBAL SPECTRAL TEST','Singular supports miss the crossing at every radius',
 'G is the mean square root of the determinant of a trace-four shape. The fraction χ has tr(X²) below 11.5. Dropping a nonnegative squared norm gives the floor 0.9401 + 0.0009 χ − 0.4234 G² for any joint distribution inside one draw.')+
 box('<h2>How much determinant is necessary?</h2><div class=row><label>Mean G '+input('g10',60,12)+'</label><label>Share χ '+input('chi10',100,40)+'</label></div><div id=floor10></div>',
 '<h2>Exact coverage of the spectral comparisons</h2><div class=row><label>First bin '+input('bin10',69,38)+'</label><label>Second '+input('bin2x10',93,91)+'</label></div><div id=cells10></div>')+
 note('Each cell certifies a continuum of pair inputs. Color records the number of accepted rational subintervals. The square reflects its lower triangle. The former high–high proof runs separately. The independent reader used exact root counts on 15,785 segments.');
 const colors=['#c7e7e0','#8bd1bd','#399e95','#116e73','#18384d'];
 let grid='';
 ledger10.counts.forEach((row,i)=>{let a=0;for(let j=1;j<=94;j++){if(row[j]!=row[a]||j==70){
   grid+=sw9(57+a*5,34+4.15*(69-i),(j-a)*5+.15,4.27,colors[row[a]-3]);a=j
 }}});
 function draw(){
  let g=+el('g10').value/1000,h=+el('chi10').value/100,t=Math.sqrt((1+9*h)/4234),val=.0001+.0009*h-.4234*g*g;
  const X=i=>62+i*7400,Y=j=>299-j*255;
  let points=range(101).map(i=>[X(Math.sqrt((1+.09*i)/4234)),Y(i/100)]);
  let s=sw9(62,44,444,255,'#f0f2f3')+'<polygon points="62,299 '+points.join(' ')+' 62,44" fill="#c4ecdf"/>'+path(points,G,2.5);
  for(let j=0;j<=4;j++)s+=line(62,Y(j/4),506,Y(j/4),L)+tx(50,Y(j/4)+5,fmt(j/4,2),gray,'end');
  for(let j=0;j<=6;j++)s+=tx(X(j/100),321,fmt(j/100,2));
  s+=tx(62,26,'Fraction χ',N,'start')+tx(282,349,'Mean determinant root   G',N)+tx(193,104,'Excluded',G,'middle',18)+tx(417,251,'Unresolved',gray)+line(X(g),Y(h),X(t),Y(h),N,1.6,'4 3')+pt(X(t),Y(h),5,N)+pt(X(g),Y(h),7,val>0?G:A);
  el('floor10').innerHTML=svg(365,s)+table(['G','χ','Required G at least','Price floor'],[[fmt(g,3),fmt(h,2),fmt(t,6),fmt(.94+val,7)]]);
  let i=+el('bin10').value,j=+el('bin2x10').value,n=ledger10.counts[i][j],b=grid+line(407,31,407,327,'white',2);
  b+=tx(57,21,'First tr(X²)',N,'start')+tx(49,40,'11.5',gray,'end')+tx(49,324,'8',gray,'end')+tx(226,343,'Second tr(X²)   ·   8 to 11.5',N)+tx(469,343,'High d',N)+pt(59.5+5*j,36+4.15*(69-i),5,'#c6500a')+tx(56,375,'Leaves',gray,'start');
  colors.forEach((c,k)=>b+=key9(156+71*k,375,c,k+3));
  el('cells10').innerHTML=svg(389,b)+table(['Low M','Other interval','Leaves'],[[fmt(8+i/20,2)+' – '+fmt(8.05+i/20,2),j<70?'M  '+fmt(8+j/20,2)+' – '+fmt(8.05+j/20,2):'d  '+fmt(.089*(j-70)/24,5)+' – '+fmt(.089*(j-69)/24,5),n]]);
 }
 wire('g10 chi10 bin10 bin2x10',draw)
}
function sample10(n,j){
 let r=n*1e-5,t=j*1e-5,x=sign9.map(v=>r*v[0]),a=x.map(m=>2/(.8-m));
 let v=sign9.map(u=>{let w=u.map((z,k)=>z/Math.sqrt(5)+(k?0:t));return w.map(q=>q/Math.sqrt(dot9(w,w)))});
 let m=0,d=0,charges=range(16).map(i=>range(16).map(h=>{
  if(i==h)return 0;
  let s=Math.sqrt(a[i]*a[h]),w=Math.sqrt((a[i]-1)*(a[h]-1)),c=1+s*dot9(v[i],v[h]);
  if(cos10(i,h)==.2)m=Math.max(m,Math.abs(c-w));
  let u=Math.max(0,(c-w)*(c+w))*(2.5/s)**2/256;
  return u<1e-16?0:u
 }));
 d=sum(charges.flat());
 return {m,d,charges,lower:.02*sum(a.map(b=>(Math.sqrt((b-1)/1.5)-1)**2))/16}
}
function qMove10(){
 main.innerHTML=head('56 + 58    /    CORRELATED MOVEMENTS','When the directions move with the marks',
 'Give each sign row the mark x = ±ρ from its first coordinate. Translate each unit direction along that axis and renormalize it. Keep ν uniform. The diagonal and determinant already pay 0.94, so each active contact adds directly to the price.')+
 box('<h2>Ordered pair contributions to L − 0.94</h2><div class=row><label>ρ × 10⁵ '+input('r10',38,20)+'</label><label>Shift × 10⁵ '+input('t10',100,72)+'</label></div><div id=move10></div>',
 '<h2>Price along the path</h2><div id=curve10></div>')+
 note('This is a realized family of balanced laws. The line joins 101 evaluated shifts. The analytic floor of Report 58 allows all orientations and all weights at these radii. Orange marks a limit of the contact test, not a violation of the crossing.');
 function draw(){
  let n=+el('r10').value,j=+el('t10').value-50,{m,d,charges,lower}=sample10(n,j),top=Math.max(...charges.flat()),pos=charges.flat().filter(x=>x>0).length;
  let z=grid9(20,19,(i,h)=>i==h?N:cos10(i,h)<0?'#f0f2f4':charges[i][h]?(charges[i][h]<top*.5?'#7fbeaf':G):'#d9dfea');
  z+=key9(350,46,N,'Self')+key9(350,76,'#f0f2f4','Opposite')+key9(350,106,'#d9dfea','Inactive contact')+key9(350,136,'#7fbeaf','Below half peak')+key9(350,166,G,'At least half peak')+tx(350,228,'ACTIVE ORDERS',gray,'start',13)+tx(350,260,pos+' / 160',N,'start',24)+tx(350,306,'Shift   '+j+' × 10⁻⁵',N,'start',15);
  el('move10').innerHTML=svg(339,z)+table(['Maximum edge error','Report 56','Report 58'],[[ex9(m),m<=1e-4?'Inside':'Outside','Inside']]);
  let series=range(101).map(i=>sample10(n,i-50)),ymax=Math.max(...series.map(a=>a.d))*1.12;
  const X=i=>65+4.58*(i+50),Y=v=>319-250*v/ymax;
  let s=tx(65,33,'Price gain   /   10⁻⁴',N,'start');
  for(let i=0;i<=4;i++)s+=line(65,Y(ymax*i/4),523,Y(ymax*i/4))+tx(55,Y(ymax*i/4)+5,fmt(ymax*i*2500,2),gray,'end');
  for(let i=-50;i<=50;i+=25)s+=tx(X(i),344,i);
  s+=line(X(0),61,X(0),319,L,1.5,'4 3')+path(series.map((a,i)=>[X(i-50),Y(a.d)]),B,2.6)+pt(X(0),Y(series[50].d),5,N)+pt(X(j),Y(d),7,m>1e-4?A:G)+tx(289,369,'Translation   /   10⁻⁵',N);
  el('curve10').innerHTML=svg(380,s)+table(['Realized gain','Zero shift  ·  45ρ/32','Floor  ·  0.02 U'],[[ex9(d),ex9(45*n*1e-5/32),ex9(lower)]]);
 }
 wire('r10 t10',draw)
}
function qSharp10(){
 main.innerHTML=head('60    /    THE SHARP LOCAL COST','Moving the directions changes the order of the price',
 'For the fixed demicube directions the marked example costs 45ρ/32 above 0.94. Once directions can move, the best gain is quadratic in the radial mark. The three bars give the exact leading coefficients of the minimum, each with its own set of admissible laws.')+
 box('<h2>Sharp limits of (L − 0.94) / V</h2><div id=bars10></div>',
 '<h2>Independent interval check</h2><div class=row><label>Amplitude '+select('amp10',['10⁻⁴','10⁻⁷','10⁻¹⁰'])+'</label><label>Family '+select('fam10',['Shift','Reweight','Boost'])+'</label></div><div id=sample10></div>')+
 note('The limiting lower bound is analytic. Each interval at right comes from rational enclosures of 256 actual ordered pairs in a realizing family. The amplitudes are ρ for the two shifts and the boost parameter s for the last row. V is the mean squared mark under ν in each law.');
 function draw(){
  let j=+el('fam10').value,p=+el('amp10').value,colors=[B,V,G],name=['Move the directions','Also free the weights','Allow arbitrary laws'],f=['125 / 32','2059 / 640','2027 / 1920'],v=[125/32,2059/640,2027/1920],s='';
  for(let k=0;k<3;k++){
   let y=44+95*k;
   s+=tx(24,y,name[k],N,'start',16)+tx(531,y,f[k],colors[k],'end',17)+sw9(24,y+14,504,31,'#f0f3f4')+
    sw9(24,y+14,126*v[k],31,colors[k],'class="act" data-sharp="'+k+'"')+tx(28+126*v[k]-12,y+35,fmt(v[k],6),'white','end',15)
  }
  for(let k=0;k<5;k++)s+=tx(24+126*k,318,k);
  el('bars10').innerHTML=svg(337,s)+table(['Choice','Radial marks','Sampling'],[['Shift','8 of each sign','Uniform ν'],['Reweight','8 of each sign','Free'],['Boost','Free in shrinking band','Free']],j);
  el('bars10').querySelectorAll('[data-sharp]').forEach(e=>e.onclick=()=>{el('fam10').value=e.dataset.sharp;draw()});
  const digits=i=>Math.floor(i/1e12)+'.'+String(i%1e12).padStart(12,'0');
  let [l,r]=ledger10.samples[3*j+p],c=colors[j];
  let t=tx(23,35,'ACTUAL PRICE GAIN DIVIDED BY V',gray,'start',13)+tx(22,82,digits(l),c,'start',29)+tx(23,107,'lower endpoint',gray,'start')+
    line(30,148,525,148,c,2)+pt(30,148,6,c)+pt(525,148,6,c)+tx(277,137,'width  10⁻¹²',N)+tx(523,204,digits(r),c,'end',29)+tx(523,228,'upper endpoint',gray,'end');
  el('sample10').innerHTML=svg(245,t)+table(['Amplitude','Lower endpoint','Upper endpoint'],['10⁻⁴','10⁻⁷','10⁻¹⁰'].map((a,i)=>[a,...ledger10.samples[3*j+i].map(digits)]),p)+
   '<p class=hint9 style="margin-top:12px">'+['Translate every sign direction along the marked axis and restore its unit norm.','Use the same translation and adjust the masses against the squared radius.','One spatial axis mixes with the auxiliary time coordinate. All 80 contacts remain closed.'][j]+'</p>';
 }
 el('fam10').value=2;wire('amp10 fam10',draw)
}
