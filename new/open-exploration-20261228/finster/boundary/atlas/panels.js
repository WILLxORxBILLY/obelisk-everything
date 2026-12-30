const sup6=t=>String(t).split('').map(i=>'⁰¹²³⁴⁵⁶⁷⁸⁹'[i]).join('');
const pEdges=range(6).flatMap(i=>range(6).filter(j=>j>i).map(j=>[i,j])),pBit=(s,i)=>(s>>i)&1,pC=['#c4d1d4',G,B,V];
const pSwitch=(q,f)=>main.querySelectorAll('['+q+']').forEach(t=>t.onclick=()=>f(+t.getAttribute(q)));
function portGraph(){
 main.innerHTML=head('32　/　PRESENT JOINT PORTS','Which ports can carry an orientation?','Choose edges of the six-coordinate carrier. A signed product is possible exactly when every connected component has even order, including isolated vertices. Green marks one shortest all-odd witness.')+
 box('<h2>Available ports</h2><div class=row>'+select('pKind',['Star · 5','Matching · 3','Star and edge · 4','Split triangles','All edges','Empty','Custom'])+'<button id=pInv>Complement</button></div><div id=pNet></div><div id=pKeys class="row choices"></div>',
 '<h2>All 32,768 subsets</h2><div id=pCounts></div><div id=pWhy></div>')+
 note('An unsigned F18 register can compute the parity test. The values of the signs require a signed lift. The additional bits count distinct present readings up to simultaneous unitary change of basis with all labeled trace tests available.');
 let M=31;
 function show(){
  let [cc,k,w,r]=d.pGraphs[M],g='',bar='',vs=range(6).map(i=>[158+114*Math.sin(i*Math.PI/3),138-114*Math.cos(i*Math.PI/3)]),par=range(6).map(()=>0),m=0;
  el('pKeys').innerHTML=pEdges.map(([a,b],i)=>'<button data-port="'+i+'" aria-pressed="'+!!pBit(M,i)+'">'+a+b+'</button>').join('');
  pEdges.forEach(([a,b],i)=>{let on=pBit(M,i),hi=pBit(w,i);m+=on;par[a]+=hi;par[b]+=hi;
   g+=line(...vs[a],...vs[b],hi?G:on?B:'#dadfdf',hi?6:on?3:1,on?'':'4 5')});
  pEdges.forEach(([a,b],i)=>{g+=line(...vs[a],...vs[b]).replace('<line','<line class="chord" data-port="'+i+'"')});
  vs.forEach(([x,y],i)=>g+=pt(x,y,17,N)+tx(x,y+5,i,'white','middle',16));
  g+=tx(330,40,'WITNESS EDGES',gray,'start',12)+tx(330,69,pEdges.filter((e,i)=>pBit(w,i)).map(e=>e.join('')).join('  ·  ')||'None',G,'start',16)+tx(330,116,'VERTEX DEGREES',gray,'start',12)+tx(330,145,par.join('   /   '),N,'start',17)+tx(330,195,'MASK  '+M,gray,'start',12)+tx(330,223,m+' edges · '+cc+(cc===1?' component':' components'),N,'start',15);
  el('pNet').innerHTML=svg(276,g);pSwitch('data-port',i=>{M^=1<<i;el('pKind').value=6;show()});
  d.psummary.forEach((u,i)=>{let y=224,top=0;[u.blind,u.d3,u.d4,u.d5].forEach((n,j)=>{let h=n/32;top+=+n;y-=h;bar+=oRect(14+34*i,y,27,h,pC[j],n+' graphs')});bar+=tx(28+34*i,244,i,i===m?G:gray);if(m===i)bar+=tx(28+34*i,y-7,top,N,'middle',12)+line(15+34*i,252,41+34*i,252,G,3)});
  el('pCounts').innerHTML=svg(263,bar)+'<div class="row pLegend">'+['5,479 blind','24,823 at 3','2,370 at 4','96 at 5'].map((s,i)=>'<span style="color:'+(i?pC[i]:gray)+'">■ '+s+'</span>').join('')+'</div><small>Horizontal axis counts available edges. Height counts graphs. The underlined column contains the selected graph.</small>';
  el('pWhy').innerHTML=stats([['First signed degree',k||'None'],['Cycle bits',r-!!k],['Total sign bits',r]])+note(k?'The highlighted product changes sign under every common reflection.':'An improper stabilizer erases the orientation distinction.',!k)
 }
 el('pKind').onchange=()=>{let mask=list=>list.reduce((s,e)=>s|(1<<pEdges.findIndex(a=>a.join('')===e)),0);M=[31,mask(['01','23','45']),mask(['01','02','03','45']),mask(['01','02','12','34','35','45']),32767,0,M][+el('pKind').value];show()};
 el('pInv').onclick=()=>{M^=32767;el('pKind').value=6;show()};show()
}
function signedLift(){
 main.innerHTML=head('32　/　SIX FACTORS AND FOUR PHASES','The orientation bit and the clock bit','Left, mirror a four-plane configuration with identical pair spectra. Right, step a signed conjugation whose unsigned turn only swaps two labels. Both experiments require their declared inputs.')+
 box('<h2>Four planes with orthogonal bivectors</h2><div class=row><label>Tilt '+input('pTilt',100,50)+'</label>'+select('pFlip',['Original','Reflected'])+'</div><div id=pTwin></div>',
 '<h2>A single repeated signed actor</h2><div class=row><button id=pStep>Next phase →</button>'+select('pTick',range(4).map(i=>'Phase '+i))+'</div><div id=pClock></div>')+
 note('A boundary record works precisely when all present tests and admissible updates descend to it. The quarter turn uses the sign of a repeated edge or a triangle in three coordinates. It never needs the orientation of six-space.');
 function draw(){
  let l=+el('pTilt').value,r=d.ptilt[l],t=+el('pTick').value,sign=el('pFlip').value==0?1:-1,a=num(r.sin),c=num(r.cos),p=range(4).map(i=>[394+89*Math.sin(i*Math.PI/2),130-89*Math.cos(i*Math.PI/2)]);
  let g=tx(124,18,'Bivector Gram',N)+tx(397,18,'Signed volume',N);
  for(let i=0;i<4;i++){
   g+=tx(43+i*52,45,'PRQS'[i])+tx(10,80+i*49,'PRQS'[i]);
   for(let j=0;j<4;j++)g+=oRect(20+j*52,53+49*i,50,47,i===j?N:'#edf2f0')+tx(45+j*52,82+i*49,i===j?1:0,i===j?'white':gray)
  }
  let X=i=>284+2.5*i,Y=v=>141-168*v;
  for(let i of [-.5,0,.5])g+=line(284,Y(i),534,Y(i))+tx(275,Y(i)+5,i,gray,'end',12);
  for(let s of [1,-1])g+=path(d.ptilt.map((x,i)=>[X(i),Y(s*num(x.absVolume))]),s>0?G:V,sign===s?3.5:1.5,sign===s?'':'4 4');
  g+=line(X(l),42,X(l),239,N,1,'3 3')+pt(X(l),Y(sign*num(r.absVolume)),7,sign>0?G:V)+tx(410,250,'t = tan(θ/2)   ·   0 to 1',gray);
  el('pTwin').innerHTML=svg(263,g)+'<p>P = 01, R = 02, Q = 3 ∧ (c·4 + s·1), S = 35. Reflecting axis 0 preserves all contacts. Three commutators reveal the reversal.</p>'+stats([['sin θ',r.sin],['cos θ',r.cos],['Signed sc',(sign<0&&a*c?'−':'')+r.absVolume]])+note(a*c?'Every polynomial detecting reversal here needs at least six factors.':'The two lifts now coincide up to simultaneous unitary.',!a||!c);
  let b='',u=d.pphase[t],cycle='++−−';
  for(let i=0;i<4;i++){b+=line(...p[i],...p[(i+1)%4],L,2);b+=tx(93,44+57*i,'phase '+i,gray,'end')+pt(127,39+i*57,17,i==t?G:'#e3ebe9','', 'class="active" data-tick="'+i+'"')+tx(127,44+57*i,cycle[i],i==t?'white':N)+tx(161,44+57*i,(cycle+cycle).slice(i,i+4),N,'start',17)}
  b+=line(250,12,250,247,L);
  p.forEach(([x,y],i)=>{b+=pt(x,y,30,t===i?G:i%2===t%2?V:N,'Choose phase '+i,'class="active" data-tick="'+i+'"')+tx(x,y+5,['B','C','−B','−C'][i],'white','middle',18)});
  b+=tx(394,126,'actor 01',gray)+tx(394,147,'+¼ turn',G);
  el('pClock').innerHTML=svg(263,b)+'<p>Each row shows a four-symbol future including the current read. Violet marks the other phase with the same unsigned port. Select a circle to compare.</p>'+stats([['Unsigned port',u.port],['Sign',cycle[t]],['Current and next',cycle[t]+cycle[(t+1)%4]]])+note('Two unsigned states merge opposite readings. Four signed states predict every finite continuation.');
  pSwitch('data-tick',i=>{el('pTick').value=i;draw()})
 }
 el('pStep').onclick=()=>{el('pTick').value=(+el('pTick').value+1)%4;draw()};wire('pTilt pFlip pTick',draw)
}
function jointDraws(){
 main.innerHTML=head('29 + 32　/　THE TWO-PAIR BEAL SELECTOR','Three ways to share a frame','Both tests use the exact marginal target (3, 3, 1) / 7. The left test uses two random axes or five distinct labeled spokes. Only the named protocols have the certified ranges shown here.')+
 box('<h2>Separated probability ranges</h2><div class=row>'+select('pProtocol',['Five labeled spokes · all degrees odd','Two random axes · collision'])+'</div><div id=pRanges></div>',
 '<h2>The shared-count minimum occurs at 43</h2><div class=row><label>Count N '+input('pCount',64,43)+'</label>'+select('pSide',['Lower dual','Upper dual'])+'</div><div id=pDual></div>')+
 note('The sharp shared-count minimum uses counts 0, 2 and 43. This test allows arbitrary almost surely finite counts. The original two-pair cap of four would exclude this solution. One transported frame uses one history, while fresh histories request separate actors.');
 function draw(){
  let mode=+el('pProtocol').value,side=+el('pSide').value,n=+el('pCount').value,T=['Fresh counts','Shared count','One frame'],colors=[B,V,G],b='',rows=[],left=mode?.068:.025,right=mode?.083:.092,U=x=>35+360*(x-left)/(right-left);
  d.psupport.forEach((e,k)=>{
    let r=mode?d.oReg[2*k]:e,w=mode?d.oReg[2*k+1]:e,a=num(mode?r.collision:e.lower),c=num(mode?w.collision:e.upper),u=+(mode?r.attained:e.lo_hit),v=+(mode?w.attained:e.hi_hit),y=38+k*67,x=k<2?U(a):497,z=k<2?U(c):497;
    rows.push([T[k],k<2?(u?'[':'(')+fmt(a,8)+', '+fmt(c,8)+(v?']':')'):mode?'1/5':'1']);
    b+=tx(35,y-14,T[k],colors[k],'start')+line(35,y,402,y,L,1.3)+line(465,y,532,y,L,1.3)+line(x,y,z,y,colors[k],6);
    for(let [pos,hit] of [[x,u],[z,v]])b+=pt(pos,y,7,colors[k])+(hit?'':pt(pos,y,3,'white'));
  });
  for(let j=0;j<=3;j++)b+=tx(35+120*j,210,fmt(left+(right-left)*j/3,3));
  b+=tx(497,210,mode?'0.2':'1')+tx(433,210,'//',N);
  el('pRanges').innerHTML=svg(227,b)+table(['History','Range · rounded'],rows)+'<p><small>Open circles are unattained limits. The isolated point has its own scale.</small></p>';
  let X=i=>52+i*7.5,Y=s=>s?22-8.2*Math.log10(s):242,g='';
  for(let j of [0,6,12,18,24])g+=line(52,22+j*8.2,532,22+j*8.2)+tx(43,27+j*8.2,j?'10⁻'+sup6(j):'1',gray,'end',12);
  g+=tx(43,247,'0',N,'end')+line(52,242,532,242,N)+line(X(n),12,X(n),252,A,1.6,'4 4');
  for(let j of [0,8,16,24,32,40,48,56,64])g+=tx(X(j),266,j);
  d.pSlacks.forEach((p,i)=>g+=pt(X(i),Y(p[side]),i===n?6:3.8,p[side]?side?V:B:G,'N = '+i+' · '+p[side],'class="active" data-n="'+i+'"'));
  el('pDual').innerHTML=svg(276,g)+stats([['Count',n],['Dual slack · log plot',d.pSlacks[n][side]?.toExponential(5)]])+note((side?'The upper dual touches 0 and 1, with a third contact at infinity.':'The finite contact at 43 improves the limiting candidate by about 8.9 × 10⁻²².')+' Both tails from 65 onward are bounded analytically.');
  pSwitch('data-n',i=>{el('pCount').value=i;draw()})
 }
 wire('pProtocol pSide pCount',draw)
}
function radiusBand(){
 main.innerHTML=head('33 + 36　/　THE BALANCED BAND','Radii can depend on the plane','The crossing holds on the entire squared-radius band 2 to 5/2. The mark i = 1 − 2/a puts both radii on a closed square. Explore each exact dyadic cell or compare the two proofs.')+
 box('<h2>Closed domains in the two marks</h2><div class=row>'+select('pBand',['All planes · shared spinor','Meeting plane · five-space','Quantitative · Report 37'])+select('pPaint',['Certified margin','Proof branch'])+'</div><div id=pBoard></div>',
 '<h2>One spinor, two different variances</h2><div class=row><label>Center m '+input('pCos',200,65)+'</label><label>Wedge '+input('pWed',100,80)+'</label></div><div id=pSpin></div><div id=pCell></div>')+
 note('Only uniform W or D attains the target in this band. The common spinor is integrated out in the proof. The native instrument never samples it. Arbitrary split shapes and the full unbounded range of radii remain outside this theorem.',true);
 let data,chosen;
 function grid(){
  data=[d.pLift,d.pMesh,d.pPremium][+el('pBand').value];chosen=data.reduce((j,c,i)=>data[j][4]>c[4]?i:j,0);
  let X=x=>56+1720*x,Y=x=>363-1720*x,mode=+el('pPaint').value,col=['#efc690','#d5e6cc','#7fcdb9','#238e86','#175164'],idx=c=>mode?(c[5]==3?3:4):Math.min(4,Math.max(0,Math.floor(Math.log10(c[4])+9))),g='';
  data.forEach((c,i)=>g+=oRect(X(c[0]),Y(c[3]),1720*(c[1]-c[0])+.13,1720*(c[3]-c[2])+.13,col[idx(c)],'Leaf '+(i+1),'class="active" data-tile="'+i+'"'));
  for(let j=0;j<=4;j++)g+=tx(X(j*.05),382,fmt(.05*j,2))+tx(47,Y(j*.05)+4,fmt(.05*j,2),gray,'end');
  g+=tx(224,404,'first mark i',gray)+tx(10,16,'j',gray)+tx(426,35,'LEDGER',N,'start',13)+tx(426,66,data.length+' closed',G,'start',17)+tx(426,91,'0 open',G,'start',17);
  let legend=mode?['Discriminant','Monotone']:['< 10⁻⁸','10⁻⁸ to 10⁻⁷','10⁻⁷ to 10⁻⁶','10⁻⁶ to 10⁻⁵','≥ 10⁻⁵'];
  legend.forEach((l,i)=>{g+=oRect(427,132+32*i,13,13,col[mode?3+i:i])+tx(446,143+32*i,l,gray,'start',12)});
  g+='<circle id=pTarget r="7" fill="none" stroke="#ef6038" stroke-width="2.5" pointer-events="none"/>';
  el('pBoard').innerHTML=svg(412,g)+'<div class=row><label>Leaf '+input('pWhich',data.length-1,chosen)+'</label><button id=pWeak>Weakest enclosure</button></div><small>Near exact zeros the margin may bound an inward derivative. Colors describe proof tests, not the physical cost.</small>';
  function focus(i){
   let c=data[i];el('pWhich').value=i;el('pTarget').setAttribute('cx',X((c[0]+c[1])/2));el('pTarget').setAttribute('cy',Y((c[2]+c[3])/2));
   el('pCell').innerHTML=stats([['Leaf',i+1],['Test margin',c[4].toExponential(4)],['Branch',c.slice(5).join(' / ')]])+'<p class=val>i ∈ ['+c.slice(0,2).join(', ')+'] · j ∈ ['+c.slice(2,4).join(', ')+']</p>'
  }
  el('pWhich').oninput=e=>focus(+e.target.value);el('pWeak').onclick=()=>focus(chosen);pSwitch('data-tile',focus);focus(chosen)
 }
 function spin(){
  let m=+el('pCos').value/100-1,d=(1-Math.abs(m))*el('pWed').value/100,X=x=>280+240*x,Y=y=>180-182*y;
  let g=line(40,180,520,180)+path([[-1,0],[-1,.5],[1,.5],[1,0]].map(([x,y])=>[X(x),Y(y)]),V,2,'5 4')+path(range(101).map(i=>[X(i/50-1),Y(.75*(1-(i/50-1)**2))]),G,3);
  for(let x of [-1,-.5,0,.5,1])g+=tx(X(x),201,x);
  for(let x of [-1,1])g+=pt(X(x),180,6,A);
  g+=tx(280,21,'Density on the normalized interval ξ',N)+tx(280,225,'c = m + dξ',N);
  el('pSpin').innerHTML=svg(232,g)+'<p><b style="color:'+G+'">Spinor</b> uses ¾(1 − ξ²). <b style="color:'+V+'">Harmonic lift</b> uses uniform ξ. <b style="color:'+A+'">Actual blocks</b> sit at the endpoints.</p>'+stats([['Block cosines',fmt(m-d,3)+'  /  '+fmt(m+d,3)],['d² / 5',fmt(d*d/5,4)],['d² / 3',fmt(d*d/3,4)]])
 }
 wire('pBand pPaint',grid);wire('pCos pWed',spin)
}
function splitProbe(){
 main.innerHTML=head('34 + 34B　/　ARBITRARY INSERTIONS','Every split probe pays a distance premium','Average the actual product price against a complete W or D frame. For every admissible trace-four Y the excess over 47/50 is at least 1/200 of its squared distance to that frame in normalized Hilbert–Schmidt norm.')+
 box('<h2>Closed cone certificates</h2><div class=row>'+select('pTest',['D · unrestricted','W · unrestricted','D · small caps 1.02','W · small caps 1.15','D · first bound 0.96','W · first bound 1.02'])+'<button id=pSmall>Weakest polar</button></div><div id=pBars></div><div id=pHit></div>',
 '<h2>Balanced insertions against W</h2><div class=row><label>r = √(a − 1) '+input('pR',400,300)+'</label><button id=pR3>Outer contacts</button></div><div id=pSharp></div>')+
 note('Every cell controls all ten splitting coordinates with a positive matrix. Small caps have d ≤ 1/5600, including all interleaving. The two stronger small-cap tests use a refined bound on the determinant term.');
 function show(){
  let u=+el('pTest').value,data=d.pCones[u],X=j=>44+488*(j+.5)/data.length,Y=x=>25-52*Math.log10(x),s='',k=0;
  for(let g=0;g<=4;g++)s+=line(44,Y(10**-g),532,Y(10**-g))+tx(39,Y(10**-g)+5,['1','0.1','0.01','10⁻³','10⁻⁴'][g],gray,'end',12);
  data.forEach((p,i)=>{
   if(num(p.polar)<num(data[k].polar))k=i;
   s+=line(X(i),Y(.0001),X(i),Y(num(p.polar)),[G,B,V][p.root],Math.max(1,400/data.length))+pt(X(i),Y(num(p.matrix)),2.8,A);
  });
  data.forEach((p,i)=>s+=oRect(44+488*i/data.length,0,488/data.length,245,'transparent','Cone '+(i+1),'data-cone="'+i+'" style="cursor:pointer"'));
  s+='<line id=pCross y1="8" y2="242" stroke="'+N+'" stroke-width="2" stroke-dasharray="4 4" pointer-events="none"/>'+tx(278,261,'Cone in prefix order   ·   1 to '+data.length,N);
  el('pBars').innerHTML=svg(275,s)+'<div class=row><label>Cone '+input('pCone',data.length-1,k)+'</label><small>Bars by root · orange matrix reserve</small></div>';
  function focus(i){
   let p=data[i];el('pCone').value=i;for(let a of ['x1','x2'])el('pCross').setAttribute(a,X(i));
   el('pHit').innerHTML=stats([['Cone',i+1],['Strict polar',fmt(num(p.polar),7)],['Reserve',p.matrix],['Exact zeros',p.zeros]])+'<p class=val>Root '+p.root+' · path '+(p.path||'empty')+' · minimum positive normalized polar '+p.polar+'</p>'
  }
  el('pSmall').onclick=()=>focus(k);el('pCone').oninput=e=>focus(+e.target.value);pSwitch('data-cone',focus);focus(k)
 }
 function sharp(){
  let i=+el('pR').value,t=d.pChord[i],X=i=>54+1.2*i,Y=y=>260-(y-.9)*149,s='';
  for(let j of [.94,1.26,1.6,1.9,2.2])s+=line(54,Y(j),534,Y(j))+tx(48,Y(j)+4,j,gray,'end');
  for(let j=0;j<=4;j++)s+=tx(X(j*100),282,j);
  s+=path(d.pChord.map((r,j)=>[X(j),Y(num(r.lower))]),B,3)+path(d.pChord.map((r,j)=>[X(j),Y(num(r.linear))]),V,2,'6 4')+line(X(i),27,X(i),267,A,1.5)+pt(X(i),Y(num(t.lower)),5,A);
  for(let j of [100,300])s+=pt(X(j),Y(num(d.pChord[j].lower)),7,G)+tx(X(j),Y(num(d.pChord[j].lower))-17,j===100?'W':'32 directions',G);
  el('pSharp').innerHTML=svg(291,s)+'<p><b style="color:'+B+'">Analytic envelope</b> and <b style="color:'+V+'">sharp line</b> 47/50 + 4|r−1|/25. Green marks exact equality on the line.</p>'+stats([['r',t.r],['Squared radius',t.radius_squared],['Lower bound',fmt(num(t.lower),4)]])+note('All 32 sign directions in the W star at a = 10 meet the line at 63/50. They sit strictly above the crossing.')
 }
 el('pR3').onclick=()=>{el('pR').value=300;sharp()};wire('pTest',show);wire('pR',sharp)
}
function residualLaw(){
 main.innerHTML=head('35　/　ONE COMMON MEASURE','What can survive removal of complete frames?','Remove any mixture of uniform W and D frames. Independent sampling still charges cross pairs against the remainder. This is a necessary test on the residual law. An unexcluded point need not correspond to any law.')+
 box('<h2>Interleaved fraction of the residual</h2><div class=row><label>Residual mass '+input('pRest',100,60)+'</label><label>W share removed '+input('pEta',100,70)+'</label></div><div id=pMap></div>',
 '<h2>Common square and cube certificate</h2><div class=row><label>Mean √det, G '+input('pMean',300,215)+'</label><button id=pMin>Weakest slab</button></div><div id=pSlices></div>')+
 note('Over 16% of every contender lies outside interleaving. More than 10.25% has relative cap gap d > 1/100. A positive definite witness has order-4/3 Rényi entropy below 56 bits for shape weights. This supplies no bound on the number of enacted turns.');
 el('pRest').min=1;
 function draw(){
  let r=el('pRest').value/100,e=el('pEta').value/100,g=el('pMean').value/100,X=x=>49+158*x,Y=x=>291-265*x,k=x=>x*x*7/50>.94?0:Math.max(0,(.56-(x-2)**2/40)/(2/3+(.16+.26*e)*(1-r)/r)),m=k(g),s='';
  let z=Math.sqrt(47/7),trace=range(201).map(j=>[X(z*j/200),Y((.56-(z*j/200-2)**2/40)/(2/3+(.16+.26*e)*(1-r)/r))]);
  s+=oRect(49,26,474,265,'#d5ede5')+'<polygon fill="#f3e9d5" points="'+[[X(0),291],...trace,[X(z),291]].map(t=>t.join(',')).join(' ')+'"/>';
  for(let j=0;j<=4;j++)s+=line(49,Y(j/4),523,Y(j/4),'white',1.6)+tx(40,Y(j/4)+4,j*25+'%',gray,'end',12);
  for(let j=0;j<=6;j++)s+=tx(X(j/2),310,j/2);
  s+=path(trace,G,3)+line(X(z),Y(1),X(z),291,B,1.5,'4 4')+line(X(g),Y(1),X(g),291,N,1.5,'4 4')+pt(X(g),Y(m),7,N)+tx(272,331,'G in the residual measure',gray);
  el('pMap').innerHTML=svg(340,s)+'<p><b style="color:'+G+'">Green excludes a tie or improvement.</b> Sand remains open under this test. The dashed blue cutoff uses the determinant alone.</p>'+stats([['Residual',Math.round(100*r)+'%'],['Removed W share',r==1?'—':Math.round(100*e)+'%'],['Interleaving',m?'&lt; '+fmt(100*m,3)+'%':'Excluded']]);
  let graph='',rows=d.pSlabs,i=rows.findIndex(t=>g<=num(t.right)),u=rows[i],J=j=>48+49*j;
  rows.forEach((t,j)=>{let H=.68*t.closed,y=30-55*(Math.log10(num(t.lower))+2);
   graph+=oRect(J(j),263-H,38,H,i===j?G:'#a6c9c5')+tx(J(j)+19,255-H,t.closed,N,'middle',12)+pt(J(j)+19,y,5,V)+tx(J(j)+19,283,num(t.left),gray,'middle',12)+oRect(J(j),0,45,282,'transparent','Select slab '+(j+1),'class="active" data-slab="'+j+'"');
  });
  for(let j=0;j<=4;j++)graph+=tx(41,35+55*j,'10⁻'+sup6(2+j),V,'end',12);
  el('pSlices').innerHTML=svg(294,graph)+'<p>Bars count closed cells by left endpoint. Violet dots show the least certified slack per slab, rounded down. All 191,592 rational polars passed.</p>'+stats([['G',fmt(g,2)],['Slab',u.left+' – '+u.right],['Slack floor',num(u.lower).toExponential(4)]])+note('1,774 closed boxes · 0 open. Analytic tails cover unbounded splitting and determinant. This verifies the mixed moment inequality only.',true);
  pSwitch('data-slab',j=>{el('pMean').value=Math.round(50*(num(rows[j].left)+num(rows[j].right)));draw()})
 }
 el('pMin').onclick=()=>{el('pMean').value=230;draw()};wire('pMean pRest pEta',draw)
}
function splitGap(){
 main.innerHTML=head('37　/　A UNIFORM COST FOR MIXING RADII','How much splitting can the band absorb?','Clip the group separation to the balanced band in each eigenbasis. The average of the clipped squared radius is A. The error h is the operator distance to this projection capped at 1/16. Both means use positive traces weighted by trace squared.')+
 box('<h2>Certified exclusion at the crossing</h2><div class=row><label>Mean A '+input('mAv',100,50)+'</label><label>Mean h '+input('mErr',180,80)+'</label></div><div id=mPlot></div>',
 '<h2>Balanced radius price margin</h2><div class=row>'+select('mScale',['Balanced W and D in one law','Ten words changing radius together'])+'</div><div id=mCurves></div>')+
 note('The projected law has arbitrary orientation and radius dependence. Pairing the four product roots controls the change in price through collisions. The upper region has no sign from this inequality. No cheaper admissible point is known here.',true);
 function draw(){
  let i=+el('mAv').value,A0=2+i/200,e=+el('mErr').value,mode=+el('mScale').value,X=i=>57+4.74*i,Y=j=>288-1.42*j,F=i=>i*(100-i)/19200000000,limit=1e9*F(i),price=i=>384*F(i);
  let a=oRect(57,18,474,270,'#f7efd9')+'<polygon fill="#b0dfd0" points="'+range(101).map(j=>[X(j),Y(F(j)*1e9)].join(',')).join(' ')+'"/>';
  for(let j of [0,40,80,120,160])a+=line(57,Y(j),531,Y(j),'white',2)+tx(46,Y(j)+5,j,gray,'end');
  for(let j=0;j<=100;j+=20)a+=tx(X(j),308,fmt(2+j/200,1));
  a+=path(range(101).map(j=>[X(j),Y(F(j)*1e9)]),G,3)+tx(67,42,'mean h × 10⁹',gray,'start')+tx(290,330,'A  ·  projected mean square')+line(X(i),18,X(i),288,N,1,'4 4')+pt(X(i),Y(e),7,N);
  el('mPlot').innerHTML=svg(337,a)+stats([['A',fmt(A0,3)],['h × 10⁹',e],['Threshold × 10⁹',fmt(limit,3)]])+note(e<=limit?'Green region. Strict improvement excluded.':'Sand region. Test inconclusive.',e>limit);
  let C=73/50,actual=j=>mode?.14*(1+j/200)**2+.4*(2+j/200)-.94:2*(C-.94)*j*(100-j)/10000;
  let y=v=>30-34*Math.log10(Math.max(v,1e-7)),b='';
  for(let j=0;j<=7;j++)b+=line(57,30+j*34,531,30+j*34)+tx(47,35+j*34,j==7?'0':j?'10⁻'+sup6(j):'1',gray,'end');
  for(let f of [actual,price]){
   b+=path(range(101).map(j=>[X(j),y(f(j))]),f===actual?B:G,3)+pt(X(i),y(f(i)),6,f===actual?B:G)
  }
  for(let j=0;j<=100;j+=20)b+=tx(X(j),289,fmt(2+j/200,1));
  b+=tx(294,311,'A  ·  positive excess on log scale, zeros separate');
  el('mCurves').innerHTML=svg(322,b)+'<p><b style="color:'+B+'">Blue</b> is a realized excess L − 47/50. <b style="color:'+G+'">Green</b> bounds every balanced law in the band from below.</p>'+stats([['Realized excess',fmt(actual(i),6)],['Lower bound',fmt(price(i),7)]])+note(mode?'Each of the ten signed axes takes the same radius. Their action changes even with the frame fixed.':'D has mass '+i+'%. In the common star, this W–D cross price is exactly 73/50.')
 }
 wire('mAv mErr mScale',draw)
}
