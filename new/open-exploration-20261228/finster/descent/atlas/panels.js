const obsNames=range(12).map(i=>(i<6?'A':'B')+(1+i%6)),oEdge=d.obs.edges.map(e=>e.join(''));
const oRect=(x,y,w,h,col,lab='',attr='')=>'<rect x="'+x+'" y="'+y+'" width="'+w+'" height="'+h+'" fill="'+col+'" '+attr+'><title>'+lab+'</title></rect>';
function twoTens(){
 main.innerHTML=head('27　/　A SHARED CLIFFORD STAR','Same covariance. A different price.','Ten signed axes and a minimum observer preparation both have mean zero and second moment P / 5. Select a design and an atom to read the full cosine row. The drawing projects five dimensions onto two. The matrix uses exact inner products.')+
 '<div class=row><label>Design '+select('oDesign',obsNames)+'</label><label>Even turn '+select('oTurn',d.obs.even.map(p=>p.join(' ')))+'</label><label>Projection '+input('oAngle',360,0)+'</label><label>Row '+select('oRow',range(10).map(i=>i+1))+'</label><label>Map '+select('oMap',['Cosine','Action 64 S','Angular remainder'])+'</label></div><br>'+
 '<div class="grid pair"><section id=oLeft></section><section id=oRight></section></div>'+
 note('Both laws have zero wedge and symmetric-square defects. The observer excess in S + T/8 is entirely angular, exactly 1/80. Its T exceeds the old budget by 1/30. This comparison uses the supplied word spectrum and independent draws.')
 function draw(){
  let i=+el('oDesign').value,p=d.obs.even[+el('oTurn').value],t=+el('oAngle').value*Math.PI/180,r=+el('oRow').value,mode=+el('oMap').value;
  let j=d.obs.bias.findIndex(b=>b.every((v,k)=>v==d.obs.bias[i][oEdge.indexOf(d.obs.edges[k].map(x=>p[x]).sort().join(''))]));
  let cos=Math.cos,sin=Math.sin,q=range(5).map(k=>{let u=k*2*Math.PI/5;return [Math.sqrt(.4)*(cos(u)*cos(t)+cos(2*u)*sin(t)),Math.sqrt(.4)*(sin(u)*cos(t)+sin(2*u)*sin(t))]});
  function panel(cut){
   let names=cut?oEdge:range(10).map(k=>(k%2?'−':'+')+(k>>1));
   let vs=cut?d.obs.signs[j].map(s=>range(5).map(l=>(s[l]+s[5]/5)/Math.sqrt(6)-s[5]/5)):range(10).map(k=>range(5).map(l=>l==(k>>1)?(k%2?-1:1):0));
   let gram=cut?d.obs.gram3[j]:range(10).map(k=>range(10).map(l=>k==l?3:(k^1)==l?-3:0));
   let xy=vs.map(v=>range(2).map(h=>sum(v.map((x,k)=>x*q[k][h])))),zoom=114/Math.max(...xy.map(x=>Math.hypot(...x)));
   let points=xy.map(([x,y])=>[133+x*zoom,143-y*zoom]),g='',C=[V,'',A,'#e2e8e7','#70c8ae','',N];
   let values=[['−1','','−⅓','0','⅓','','1'],['0','','0','0','16/9','','8'],['0','','16/3','0','0','','0']][mode];
   for(let a=0;a<10;a++)for(let b=0;b<a;b++){
    let m=gram[a][b],inc=a==r||b==r;
    if(m==1||m==-3||inc||!cut)g+=line(...points[a],...points[b],inc?C[m+3]==C[3]?gray:C[m+3]:m==1?'#77afa6':'#c7d3da',inc?2.6:1.2,m<0?'5 3':'')
   }
   for(let a=0;a<10;a++){
    let extra='class="active" data-atom="'+a+'"',v=gram[r][a];
    g+=pt(...points[a],a==r?14:11,a==r?N:v<0?A:v>0?G:B,names[a]+' · cosine '+valuesFor(v),extra)+tx(points[a][0],points[a][1]+4,names[a],'white','middle',11)
    g+=tx(307+25*a,19,names[a],a==r?G:gray,'middle',12)+tx(288,41+25*a,names[a],a==r?G:gray,'end',12);
    for(let b=0;b<10;b++){
     let z=gram[a][b]+3,f=values[z],col=mode==0?C[z]:f=='0'?C[3]:z==6?N:z==4?G:A;
     g+=oRect(295+b*25,25+a*25,24,24,col,names[a]+' × '+names[b]+' = '+f,extra)+tx(307+b*25,41+25*a,f,[N,V,A,G].includes(col)?'white':N,'middle',f.length>3?9.5:12)
    }
   }
   function valuesFor(m){return ['−1','','−⅓','0','⅓','','1'][m+3]}
   g+='<rect x="294" y="'+(24+r*25)+'" width="251" height="26" stroke="#e8ad37" stroke-width="2" fill="none" pointer-events="none"/>'
   let label=cut?d.obs.signs[j][r].map(z=>z>0?'+':'−').join(''):'axis '+(r>>1)+' · '+(r%2?'negative':'positive');
   return '<h2>'+(cut?'Observer · '+obsNames[j]+' after the turn':'W · Five axes, both signs')+'</h2><p>'+(cut?'Solid green edges join positive off-diagonal pairs.':'Dashed pairs are antipodal. Other pairs are orthogonal.')+'</p>'+svg(289,g)+
   '<b>'+names[r]+'　'+label+'</b><p>Cosines　'+gram[r].map(valuesFor).join('　')+'</p>'+stats([['S',cut?'1/48':'1/80'],['T',cut?'7/48':'9/80'],['S + T/8',cut?'5/128':'17/640'],['Mean remainder',cut?'16/5':'0']])
  }
  el('oLeft').innerHTML=panel(false);el('oRight').innerHTML=panel(true)
  main.querySelectorAll('[data-atom]').forEach(v=>v.onclick=()=>{el('oRow').value=v.dataset.atom;draw()})
 }
 wire('oDesign oTurn oAngle oRow oMap',draw)
}
function reuseTest(){
 main.innerHTML=head('27　/　DISTINGUISHABILITY','What survives a hidden even turn?','A single turn is shared across the preparations. The two families give identical laws of every list of mutual cosines. An ordered product of five matrices retains one more observable, the sign of a volume.')+
 box('<h2>Five lifted points · one unknown basis</h2><p>Choose the graph of positive pairs after reordering the five points to the least bit string.</p><div class=row>'+select('oShape',d.oVol.map(r=>r.bits.slice(1)))+'</div><div id=oFive></div>',
 '<h2>Nine passive calls · labeled tables</h2><p>Each edge omits two addresses. Multiply the signs at the other three on a fresh table under the same turn.</p><div class=row>'+['E','F','G'].map(c=>'<label>'+c+' '+select('o'+c,oEdge)+'</label>').join('')+'</div><div id=oNine></div>')+
 note('Redrawing a fresh uniform even turn for each table erases the difference at all orders. Retaining the turn adds 1/320 to the mean conditional S + T/8 relative to the marginal product. This equality prices a sampling protocol, with no claim about the physical controller.')
 el('oShape').value=5;el('oF').value=4;el('oG').value=7
 function draw(){
  let k=+el('oShape').value,row=d.oVol[k],a=row.determinant,hit=!a.includes('/')&&a!='0';
  let xy=range(5).map(i=>[125+94*Math.sin(i*2*Math.PI/5),119-94*Math.cos(i*2*Math.PI/5)]),s='';
  d.obs.edges.forEach(([i,j],l)=>{let v=row.bits[l+1]=='1';s+=line(...xy[i],...xy[j],v?G:'#c2ced4',v?4:1.3,v?'':'4 4')})
  xy.forEach((p,i)=>s+=pt(...p,13,N)+tx(p[0],p[1]+5,i,'white'))
  let sign=a=='0'?'0':hit?(a=='96'?'+4/9':'−4/9'):'±4/9';
  s+=tx(388,50,'Normalized product trace',gray)+tx(388,91,'A     '+sign,G,'middle',24)+tx(388,132,'B     '+(hit?(a=='96'?'−4/9':'+4/9'):sign),V,'middle',24)+tx(388,178,row.count+' of 252 subsets',gray)+tx(388,203,hit?'Orbits separated':'Orbits agree',hit?G:A)
  el('oFive').innerHTML=svg(230,s)+table(['Subset type','Count','Use'],[['Zero volume',90,'None'],['Both signs',30,'None'],['One sign',132,'Decisive']])+stats([['TV through four','0'],['TV at five','99/625'],['Best success¹','362/625']])
  let ids=['E','F','G'].map(c=>+el('o'+c).value),z=d.oCalls[ids[0]*100+ids[1]*10+ids[2]]
  s='';
  ids.forEach((v,i)=>{
   let y=60+i*61;s+=tx(12,y+4,'Table '+(i+1),N,'start')
   range(5).forEach(j=>{let on=!d.obs.edges[v].includes(j),x=148+j*76;s+=pt(x,y,21,on?G:'#dce4e7')+tx(x,y+5,j,on?'white':gray)})
  })
  el('oNine').innerHTML=svg(225,s)+table(['Observable','A','B'],[['Nine-sign mean',z.path_A,z.path_B],['Single table mean per sign','0','0'],['Cross-table cosine mean','0','0']])+stats([['TV through eight','0'],['Best TV at nine','16/375'],['Best success¹','391/750']])+'<small>¹ Equal prior on the two hypotheses. Green positions are read.</small>'
 }
 wire('oShape oE oF oG',draw)
}
function extensions(){
 main.innerHTML=head('28　/　EXTENDIBILITY','How many exchangeable draws can the pairs survive?','A common rotation of a coordinated batch realizes the relaxed pairs for a few slots. An independent source would work at every length. The two tests below use the same angular law, with the second fixed at ℓ = 1/10.')+
 box('<h2>Maximum length · all interior shells</h2><div class=row><label>Shell '+select('oShell',['ℓ = 1/10',...d.oRoots.map(r=>'Exceptional root '+r.exceptional)])+'</label></div><div id=oSteps></div>',
 '<h2>Sharp distance · ℓ = 1/10</h2><div class=row><label>Batch length '+input('oN',98,5)+'</label><b id=oNlab></b></div><div id=oDistance></div>')+
 note('At ℓ = 1/10 a six-clique is impossible even for arbitrary planes with wedge and angular error at most 1/500. At most 4/5 of independent pairs can be in the two contact bands, versus 215/234 requested. The four-slot experiment itself fails at five. The pair alone survives six.',true)
 function draw(){
  let k=+el('oShell').value,x=l=>40+2470*l,y=n=>205-48*(n-5),a=(Math.sqrt(445)-20)/45,b=(Math.sqrt(13)-2)/9;
  let s='';
  for(let n=5;n<=8;n++)s+=line(40,y(n),534,y(n))+tx(22,y(n)+5,n,N)
  for(let i=0;i<=4;i++)s+=tx(x(i*.05),236,fmt(i*.05,2))
  s+=path([[x(0),y(7)],[x(a),y(7)],[x(a),y(6)],[x(b),y(6)],[x(b),y(5)],[x(.2),y(5)]],G,3)+tx(40,28,'Generic maximum',G,'start')+tx(534,28,'Six isolated exceptions',V,'end')
  d.oRoots.forEach((r,j)=>{s+=pt(x(num(r.l_low)),y(+r.max_batch),k==j+1?8:5,k==j+1?A:V,'Root '+(j+1),'class="active" data-root="'+(j+1)+'"')})
  if(!k)s+=pt(x(.1),y(6),8,A)
  el('oSteps').innerHTML=svg(254,s)+table(['Root','Isolating interval × 10⁶','Max N'],d.oRoots.map(r=>[r.exceptional,Math.round(1e6*num(r.l_low))+' – '+Math.round(1e6*num(r.l_high)),r.max_batch]),k-1)+
  '<p style="margin-top:10px">'+(k?'Negative edges　'+d.oRoots[k-1].edges:'At ℓ = 0 and 1/5 the W and D laws extend forever.')+'</p>'
  main.querySelectorAll('[data-root]').forEach(v=>v.onclick=()=>{el('oShell').value=v.dataset.root;draw()})
  let n=+el('oN').value,r=d.oTV[n],xx=i=>52+482*Math.log((i+2)/2)/Math.log(50),yy=t=>241-1570*t
  el('oNlab').textContent='N = '+r.N;s='';
  for(let t of [0,.04,.08,.12])s+=line(52,yy(t),534,yy(t))+tx(42,yy(t)+5,fmt(t,2),gray,'end')
  for(let j of [2,5,7,10,20,50,100])s+=tx(xx(j-2),263,j)
  s+=tx(52,22,'Total variation',N,'start')+tx(534,22,'Limit 139/1170',A,'end')+line(52,yy(139/1170),534,yy(139/1170),A,2,'4 3')+path(d.oTV.map((v,j)=>[xx(j),yy(num(v.TV))]),B)
  d.oTV.forEach((v,j)=>s+=pt(xx(j),yy(num(v.TV)),n==j?7:j<14?3.7:2.6,n==j?A:B,v.N+' slots · '+v.TV))
  el('oDistance').innerHTML=svg(280,s)+table(['Pair event','Probability'],[['Requested two angles','215/234'],['Maximum at N',r.legal_cap],['Exact minimum TV',r.TV],['Earlier rooted deficit','87/33800']],2)+stats([['Full batch max','4'],['Pair max','6'],['Universal exclusion','9']])+'<small>Horizontal spacing uses log N. Adjacent exact points are joined as a guide.</small>'
 }
 wire('oShell oN',draw)
}
function bealTest(){
 main.innerHTML=head('29　/　BEAL · EXACT F18 SELECTION','One collision separates three protocols','Start at one star with independent uniform actors including zero. Each protocol may choose its own exact Beal count law. Independent axis draws in the chosen frames give three disjoint probability ranges.')+
 box('<h2>Collision probability · unmarked axes</h2><p>Open dots are unattained limits. Filled dots are realized. The retained case uses a single frame for both axes.</p><div id=oCol></div>',
 '<h2>What more histories identify</h2><div class=row><label>Moment order '+input('oK',31,1)+'</label><b id=oKlab></b></div><div id=oOrder></div><div class=row><label>Pairs '+select('oPairs',range(15).map(i=>i+2))+'</label><label>Marked experiment · probes '+select('oProbes',range(9))+'</label></div><div id=oRanks></div>')+
 note('The independent protocol evaluates the price of a marginal product. Shared counts and retained frames average conditional prices. These are different joint experiments. None of the axis observations measures a duration, an entropy rate or an enacted turn count.')
 const labs=['Independent counts','One shared count','One retained frame'],cols=[B,G,V],x=e=>34+488*(e-.06)/.15
 let s='';
 for(let i=0;i<3;i++){
  let a=d.oReg[2*i],b=d.oReg[2*i+1],y=57+77*i
  s+=tx(34,y-21,labs[i],cols[i],'start')+tx(522,y-21,i==2?'1/5':'('+a.collision+', '+b.collision+']',N,'end')+line(34,y,522,y)+line(x(num(a.collision)),y,x(num(b.collision)),y,cols[i],6)
  if(i<2)s+=pt(x(num(a.collision)),y,7,cols[i])+pt(x(num(a.collision)),y,3,'white')
  s+=pt(x(num(b.collision)),y,7,cols[i])
 }
 for(let z of [.06,.09,.12,.15,.18,.21])s+=tx(x(z),240,fmt(z,2))
 el('oCol').innerHTML=svg(252,s)+table(['Protocol · endpoint','S','T','S + κT'],d.oReg.slice(0,5).map((r,i)=>[['Fresh · limit','Fresh · hit','Count · limit','Count · hit','Retained'][i],r.S,r.T,r.price]))+'<small>Independent signs at word radius • κ = 7/172. Endpoint names refer to collision.</small>'
 function draw(){
  let k=+el('oK').value,r=d.oMom[k],x=i=>51+15.4*i,y=a=>20-11*Math.log10(a),s='';
  el('oKlab').textContent='k = '+r.k
  for(let t of [0,5,10,15,20,25])s+=line(51,20+t*11,535,20+t*11)+tx(43,25+t*11,t?'1e−'+t:'1',gray,'end',12)
  d.oMom.forEach((v,i)=>{for(let a of ['ind','shared']){
   let u=y(num(v[a+'_lo'])),w=y(num(v[a+'_hi']));s+=line(x(i),u,x(i),w,a=='ind'?B:G,i==k?8:3)+pt(x(i),w,i==k?5:3,a=='ind'?B:G)
  }})
  for(let j of [1,4,8,12,16,20,24,28,32])s+=tx(x(j-1),333,j)
  function small(z){return k<4?z:num(z).toExponential(4)}
  el('oOrder').innerHTML=svg(341,s)+'<p style="color:'+B+'">Independent　('+small(r.ind_lo)+', '+small(r.ind_hi)+']</p><p style="color:'+G+'">Shared count　'+(+r.shared_lo_attained?'[':'(')+small(r.shared_lo)+', '+small(r.shared_hi)+(+r.shared_hi_attained?']':')')+'</p><small>Log scale. Each bar spans the attainable interval up to its endpoints.</small>'
  let v=d.oRanks[9*+el('oPairs').value+ +el('oProbes').value]
  el('oRanks').innerHTML=stats([['Observation rank',v.rank],['Known cap',v.known_cap],['Detectable cap',v.detect_cap]])
 }
 el('oProbes').value=2;wire('oK oPairs oProbes',draw)
}
function cubeTest(){
 main.innerHTML=head('30 – 31　/　SPLIT SPECTRA','What happens when the cap disappears?','A whole-law inequality from the symmetric cube excludes every law confined to the small-cap class. An ordered eigenbasis also restores a counting bound whenever opposite nonzero magnitudes stay apart.')+
 box('<h2>Certified dual domain · G × b</h2><div class=row><label>Box '+select('oBox',d.oBoxes.map(r=>r.id+' · '+r.n+' leaves'))+'</label><button id=oWeak>Least + margin</button></div><div id=oCover></div>',
 '<h2>Separation of opposite magnitudes</h2><div class=row><label>Trace four '+select('oSpec',d.oGaps.map(r=>r.eigenvalues))+'</label></div><div id=oFlag></div>')+
 note('The price exclusion covers whole laws confined to the indicated region. The 100,751 closed cells certify the reduced dual inequality. The unrestricted crossing with mixed spectra and orientation dependence is open.',true)
 function draw(){
  let k=+el('oBox').value,r=d.oBoxes[k],x=g=>48+(g-13000)*.037,y=b=>303-b*.027,s='';
  for(let v of [13000,16250,19500,22750,26000])s+=tx(x(v),327,v/10000)
  for(let v of [0,2500,5000,7500,10000])s+=tx(40,y(v)+4,v/10000,gray,'end')
  s+=tx(48,17,'b · common dual parameter',N,'start')+tx(530,353,'G · mean √det X',N,'end')
  d.oBoxes.forEach((v,i)=>{
   let g=Math.round(85-50*Math.log10(v.n)/5),col='hsl(171 42% '+g+'%)';
   s+=oRect(x(v.A),y(v.D),x(v.B)-x(v.A),y(v.C)-y(v.D),i==k?A:col,'Box '+v.id+' · '+v.n+' leaves','stroke="white" stroke-width=".9" class="active" data-dual="'+i+'"')
   if(y(v.C)-y(v.D)>17&&x(v.B)-x(v.A)>29)s+=tx(x((v.A+v.B)/2),y((v.C+v.D)/2)+4,v.id,i==k||g<52?'white':N,'middle',12)
  })
  el('oCover').innerHTML=svg(362,s)+'<small>Darker green indicates more leaves. Orange marks the selected certified box.</small>'+
   table(['G interval','b interval','P','J'],[[r.A/10000+' – '+r.B/10000,r.C/10000+' – '+r.D/10000,r.P/10000,r.J/10000]])+stats([['Positive tests',r.proof],['Tail tests',r.tail],['Open cells','0']])+note('Weakest positive-test enclosure ≥ 70901 / 500000000000 in box 3. The tail-test minimum lies in box 33.')
  main.querySelectorAll('[data-dual]').forEach(v=>v.onclick=()=>{el('oBox').value=v.dataset.dual;draw()})
  let j=+el('oSpec').value,f=d.oGaps[j],vals=f.eigenvalues.split(' ').map(Number);
  s=tx(30,21,'Sorted absolute values',N,'start')+tx(530,21,'Positive   /   negative',gray,'end')
  vals.forEach((v,i)=>{let h=46+40*i;s+=line(41,h+10,498,h+10,L,1)+oRect(41,h,Math.abs(v)*55,20,v<0?A:B)+tx(514,h+15,v>0?'+'+v:v,N)})
  el('oFlag').innerHTML=svg(203,s)+stats([['Plane gap d',f.d],['Flag gap Δ',f.delta],['Count via flags',f.flag_limit?'Finite':'Vacuous']])+
  note(num(f.d)<=1/5600?'The sample lies in the small-cap class. Any law supported entirely there has L > 471/500.':'This spectrum lies outside the small-cap class. The cubic theorem alone leaves it open.',num(f.d)>1/5600)+
  table(['At L ≤ 47/50','Required mass at d > 1/5600'],[['All laws','> 1/471'],['Constant potential','> 1/250']])+
  '<p style="margin-top:10px">Mass uses squared positive traces. Δ controls a count of distinct points on a positive definite support. It need not control their weights.</p>'
 }
 el('oWeak').onclick=()=>{el('oBox').value=2;draw()};el('oBox').value=2;el('oSpec').value=2;wire('oBox oSpec',draw)
}
function cutRays(){
 main.innerHTML=head('27　/　ARBITRARY RADII','All twenty cut directions lose at the crossing','Each sign and each cut can have its own radius distribution. These four squares cover every radius pair after compactification. The second panel compares ordered pairs of minimum preparation laws at the supplied word spectrum.')+
 box('<h2>91 certified cells · 1,456 positive coefficients</h2><div class=row><label>Cell '+select('oLeaf',d.oRays.map((v,i)=>i+1+' · '+v.path))+'</label><button id=oRayWeak>Weakest cell</button></div><div id=oTrees></div>',
 '<h2>Pair prices · S + T/8</h2><div class=row><label>First '+select('oD1',obsNames)+'</label><label>Second '+select('oD2',obsNames)+'</label></div><div id=oCross></div>')+
 note('The crossing bound uses L = 64(S + κT)/(1 + 4κ) at κ = 7/172. Each price on the right uses κ = 1/8. Off-diagonal entries use independent draws from two different preparations, so they do not give the action of a single law.')
 const weak=d.oRays.reduce((j,v,i)=>num(v.margin)<num(d.oRays[j].margin)?i:j,0)
 function draw(){
  let k=+el('oLeaf').value,v=d.oRays[k],s=''
  ;[-3,-1,1,3].forEach((m,j)=>{
   let x=61+260*(j%2),y=26+220*(j>>1);
   s+=tx(x+90,y-8,'m₀ = '+['−1','−1/3','1/3','1'][j],N)
   d.oRays.forEach((r,i)=>{
    if(+r.cosine3!=m)return;
    let a=0,b=0,w=182,h=182;
    [...r.path].forEach((bit,l)=>{if(l%2){w/=2;a+=+bit*w}else{h/=2;b+=+bit*h}})
    s+=oRect(x+a,y+182-b-h,w,h,i==k?A:+r.branch?G:B,'Leaf '+(i+1)+' · '+fmt(num(r.margin),7),'stroke="white" stroke-width=".9" class="active" data-leaf="'+i+'"')
   })
   s+=tx(x-8,y+182,'0',gray,'end',12)+tx(x-8,y+12,'1.7321',gray,'end',12)+tx(x+183,y+195,'1.7321',gray,'end',12)
  })
  el('oTrees').innerHTML=svg(452,s)+'<small>Horizontal √(3/a) · vertical √(3/b)　 Blue uses zero. Green uses the discriminant. The selected leaf is orange.</small>'+
  stats([['Leaf',k+1],['Minimum coefficient',fmt(num(v.margin),8)],['Required','> 0.002']])
  main.querySelectorAll('[data-leaf]').forEach(q=>q.onclick=()=>{el('oLeaf').value=q.dataset.leaf;draw()})
  let i=+el('oD1').value,j=+el('oD2').value,r=d.oPrices[12*i+j];s='';
  obsNames.forEach((a,b)=>s+=tx(94+34*b,21,a,N)+tx(65,52+34*b,a,N))
  d.oPrices.forEach(z=>{
   let a=+z.D1,b=+z.D2,paint={'5/128':N,'113/3200':'#7ba9c6','21/640':'#f2d49d','117/3200':G}[z.price]
   s+=oRect(78+34*b,31+34*a,33,33,paint,obsNames[a]+' × '+obsNames[b]+' · '+z.price,'class="active" data-both="'+(12*a+b)+'"')
  })
  s+='<rect x="'+(78+34*j)+'" y="'+(31+34*i)+'" height="33" width="33" stroke="#cb5729" stroke-width="4" fill="none" pointer-events="none"/>'
  el('oCross').innerHTML=svg(457,s)+'<small>Dark navy · same design　 Sand · complement　 Blue · same orbit　 Green · other orbit</small>'+
  stats([['S',r.S],['T',r.T],['Price',r.price],['Cubic',r.cubic]])
  main.querySelectorAll('[data-both]').forEach(q=>q.onclick=()=>{el('oD1').value=Math.floor(+q.dataset.both/12);el('oD2').value=q.dataset.both%12;draw()})
 }
 el('oRayWeak').onclick=()=>{el('oLeaf').value=weak;draw()};el('oLeaf').value=weak;el('oD2').value=6;wire('oLeaf oD1 oD2',draw)
}
