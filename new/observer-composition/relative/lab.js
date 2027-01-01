'use strict';
const $=s=>document.querySelector(s), range=n=>Array.from({length:n},(_,i)=>i), S=Math.sqrt(2), tau=2*Math.PI;
const ink='#13303e', sea='#00796e',fire='#bc441b',dim='#526b75',fog='#dce6e4',ice='#deefe9',sand='#f9e5d7',gold='#bd7921';
const initial={code:3,turn:17,bank:0,angle:29,tilt:21,phase:0,arm:0,echo:17,block:198,tri:0,depth:3,mode:1,mark:0};
let q={...initial},tab=0;
const titles=['24-cell','Live rails','Cross term','Three lifts','Blind read','Wiring','Tour','Drift'];
const inked=(t,s)=>'<span style="color:'+s+'">'+t+'</span>';
function tx(x,y,t,s=14,c=ink,a='middle',bold=false){return '<text x="'+x+'" y="'+y+'" font-family="Arial,sans-serif" fill="'+c+'" text-anchor="'+a+'" font-size="'+s+'" font-weight="'+(bold?700:400)+'">'+t+'</text>'}
function line(x,y,X,Y,c=fog,w=1,d=''){return '<line x1="'+x+'" x2="'+X+'" y1="'+y+'" y2="'+Y+'" stroke="'+c+'" stroke-width="'+w+'" stroke-dasharray="'+d+'"/>'}
function box(x,y,w,h,c,r=0,k=''){return '<rect x="'+x+'" y="'+y+'" width="'+w+'" height="'+Math.max(0,h)+'" fill="'+c+'" rx="'+r+'" '+k+'/>'}
function dot(x,y,r,c,stroke='none',w=1,k=''){return '<circle cx="'+x+'" cy="'+y+'" r="'+r+'" fill="'+c+'" stroke="'+stroke+'" stroke-width="'+w+'" '+k+'/>'}
const key=(f,i)=>'data-k="'+f+'" data-v="'+i+'"';
const small=(t)=>'<small>'+t+'</small>',eq=t=>'<div class="equation">'+t+'</div>',tip=(t,b=false)=>'<div class="tip '+(b?'warn':'')+'">'+t+'</div>',row=(t)=>'<div class=row>'+t+'</div>';
const buttons=(f,list,values=range(list.length))=>row(list.map((x,i)=>'<button '+key(f,values[i])+' class="'+(q[f]===values[i]?'on':'')+'" aria-pressed="'+(q[f]===values[i])+'">'+x+'</button>').join(''));
const slider=(f,t,m=100)=>'<label for="'+f+'">'+t+'</label><input id="'+f+'" type="range" max="'+m+'" min="0" value="'+q[f]+'" data-range="'+f+'">';
const table=(rows)=>'<table>'+rows.map(([a,b,c,d])=>'<tr class="'+(d?'sel':'')+'"><th>'+a+'</th><td>'+b+'</td><td>'+(c||'')+'</td></tr>').join('')+'</table>';
function panel(t,lead,status,legend,svg,caption,read,controls,why){
  $('h1').textContent=t;$('#lead').textContent=lead;$('#tag').textContent=status;$('#cap').textContent='Plate 0'+(tab+1)+' / 08   ·   '+titles[tab];
  $('#legend').innerHTML=legend;
  $('#chart').innerHTML='<svg xmlns="http://www.w3.org/2000/svg" role="img" aria-label="'+t+'" viewBox="0 0 760 456"><title>'+t+'</title><desc>'+caption.replace(/<[^>]*>/g,'')+'</desc>'+box(0,0,760,456,'#fffefa')+svg+'</svg>';
  $('.caption').innerHTML=caption;
  $('.read').innerHTML=read.map(([a,b])=>'<div>'+small(a)+'<b>'+b+'</b></div>').join('');
  const prev=document.activeElement, or=prev.dataset.range, temp=document.createElement('aside'); temp.innerHTML=controls;
  if(or&&temp.querySelector('#'+or)){ // keep pointer capture while dragging a slider
    const current=$('aside'); [...temp.children].forEach((part,i)=>{let el=current.children[i];if(el!==prev){if(el)el.replaceWith(part);else current.append(part)}})
  } else {
    $('aside').innerHTML=controls;
    if(prev.dataset.k)$('aside').querySelector('[data-k="'+prev.dataset.k+'"][data-v="'+prev.dataset.v+'"]')?.focus({preventScroll:true});
  }
  $('#why').innerHTML=why;
}
const P=db.points,W=db.alternatives,T=db.tour,bank=()=>q.bank?'U':'E',bankChoice=()=>buttons('bank',['E bank','U bank']),color=d=>d>0?sea:d<0?fire:dim,sign=d=>d===null?'off':d>0?'+1':d<0?'−1':'0';
const coord=p=>p.point.slice(0,2).join(''),same=(a,b)=>a.join()==b.join(),rev=w=>w.split('').reverse().join(''),step=(i,a)=>P[i].step['ABCDXY'.indexOf(a)],run=(w,i=0)=>[...w].reduce(step,i),gateButtons=()=>buttons('apply',['H','Z','U','U⁻¹','Start'],[0,1,2,3,4]);
const unique=field=>P.slice(0,48).map((p,i)=>i).filter(i=>P.findIndex(p=>p[field]&&same(P[i][field],p[field]))===i);
function rotate(v,i,j,a){const x=v[i],y=v[j];v[i]=x*Math.cos(a)-y*Math.sin(a);v[j]=x*Math.sin(a)+y*Math.cos(a)}
function hull(field){
 let g='',is4=field==='v', pts=unique(field).map(i=>{
  let v=P[i][field].map(z=>z/(is4?2:S));
  if(is4){rotate(v,1,3,q.tilt*tau/360);rotate(v,2,3,.45)}
  rotate(v,0,2,q.angle*tau/360);rotate(v,1,2,is4?.31:q.tilt*tau/360);rotate(v,0,1,.23);
  return [244+188*v[0],226-188*v[1],v[2],i]
 });
 const active=i=>same(P[i][field],P[q.code][field]), edges=[];
 pts.forEach(([x,y,z,i],h)=>pts.slice(h+1).forEach(([a,b,c,j])=>{
    const prod=P[i][field].reduce((s,k,t)=>s+k*P[j][field][t],0);
    if(prod===(is4?2:1))edges.push([x,y,a,b,z+c,active(i)||active(j)])
 }));
 for(let [x,y,a,b,z,h]of edges.sort((a,b)=>a[5]-b[5]||a[4]-b[4]))g+=line(x,y,a,b,h?gold:z>0?'#749698':'#c5d5d4',h?2.7:z>0?1.5:1);
 for(let [x,y,z,i]of pts.sort((a,b)=>a[2]-b[2]))g+=dot(x,y,active(i)?12:7+2*z,active(i)?gold:color(P[i].Y),'#fffefa',1.6,key('code',i));
 return g+line(486,36,486,424)+tx(30,32,is4?'4D → 2D':'3D → 2D',13,dim,'start',true)+tx(30,436,pts.length+' vertices  /  '+edges.length+' edges',13,dim,'start')
}
function geometry(){
 let s=P[q.code],g=hull('v')+tx(615,55,'Signed coordinates',18,ink,'middle',true);
 s.v.forEach((v,i)=>{let y=106+48*i;g+=line(556,y,700,y,fog,2)+box(623+Math.min(0,v*33),y-8,Math.abs(v*33),16,v<0?fire:sea,2)+tx(521,y+5,'e'+i)+tx(722,y+5,v/2,14)});
 g+=line(623,80,623,278,ink,1.2)+tx(620,325,'Symmetry of the frame',15,ink,'middle',true);
 s.point.forEach((v,i)=>{g+=box(517+i*73,350,56,54,i===2?ink:ice,5)+tx(545+i*73,384,v,23,i===2?'white':ink)+tx(545+i*73,426,['x','y','t'][i],15)});
 panel('The reference lives in the moving pair','Select a point, rotate the projection or compose an operation. Two trits locate the colour. The third coordinate records where the original offset sits in the moving basis.','24 signed points','Gold selected   /   green +1   /   grey 0   /   rust −1',g,
  'All 96 edges join vertices at inner product 1/2. Crossing lines in the projection need not meet. Two physical configurations map to each point. Every move here acts on all 48 configurations.',
  [['colour',coord(s)],['position t',s.point[2]],['cross term',sign(s.Y)],['overlap²',s.overlap+'/4']],
  '<h2>Move the same reference</h2>'+gateButtons()+slider('code','Live configuration '+(q.code+1)+' of 48',47)+slider('angle','Spatial rotation '+q.angle+'°',360)+slider('tilt','Fourth axis '+q.tilt+'°',360)+eq('v = ('+s.v.join(', ')+') / 2')+tip(s.path?'One route from the start is '+s.path.toUpperCase()+' in chronological order.':'At the start the signed point is e₀, with t = 1.'),
  'The canonical coordinate map is the quotient by opposite cancellation and the neutral three-cycle relation. The comparison itself uses a separate bit circuit. The displayed overlap is a geometric invariant with the opening ray. No sampling law was used.');
}
const routes=[[0,2],[1,2],[0,3],[1,3],[3,2],[2,3]];
const pop=x=>{let v=0;while(x){x&=x-1;v++}return v};
function hit(x,y){
 let row=0;[22,41,73,134,97,146,148,104].forEach((r,i)=>{if(x>>i&1)row^=r});return pop(row&y)%2
}
function network(p,x,y,r,mark,labels=true){
 const slots=p.grades[bank()],xy=range(8).map(i=>[x+r*Math.sin(tau*i/8),y-r*Math.cos(tau*i/8)]);let g='';
 for(let i=0;i<8;i++)for(let j=0;j<i;j++)if(hit(slots[i],slots[j]))g+=line(...xy[i],...xy[j],'#96b7b2',1.7);
 if(mark)g+=line(...xy[mark[0]],...xy[mark[1]],gold,4);
 xy.forEach(([a,b],i)=>{
 let c=mark&&mark.includes(i)?gold:(i===2||i===3)?sea:ink;
 g+=dot(a,b,labels?22:12,labels?c:ink,'white',2);
 if(labels)g+=tx(a,b+5,slots[i],15,'white','middle',true)+tx(x+(a-x)*1.23,y+(b-y)*1.23+5,'p'+i,13,dim)
 });
 return g
}
const words=()=>buttons('arm',['Preserve','Erase','Reverse']);
function live(){
 let w=W[q.arm],path=w+rev(w),i=q.turn,p=P[run(path.slice(0,i))],a=i?path[i-1]:null,op=a?routes['ABCDXY'.indexOf(a)]:null;
 let g=network(p,234,225,156,op)+line(465,30,465,423);
 g+=tx(600,50,'Moving grades',18,ink,'middle',true);
 [2,3].forEach((id,j)=>{let y=93+66*j;g+=tx(485,y+6,'p'+id,14,dim,'start');
 range(8).forEach(k=>g+=box(522+26*k,y-15,22,32,(p.grades[bank()][id]>>(7-k)&1)?sea:fog,2)+tx(533+26*k,y+6,p.grades[bank()][id]>>(7-k)&1,14,(p.grades[bank()][id]>>(7-k)&1)?'white':dim))});
 g+=tx(605,228,'Select any turn',16,ink,'middle',true);
 [...path].forEach((a,j)=>{let x=485+(j%9)*27,y=248+Math.floor(j/9)*34;
 g+=box(x,y,24,30,i===j+1?gold:j<17?ice:fog,2,key('turn',j+1))+tx(x+12,y+20,a,14,i===j+1?'white':ink)});
 g+=tx(605,410,'First 17 forward   /   last 17 undo',13,dim);
 const numbers=p.grades[bank()];
 panel('What one turn actually changes','Each edge is a positive comparison. The highlighted pair took the preceding call. Follow the two active grades through the selected rotation and its exact reverse.','Eight live slots','Node = grade   /   small label = initial slot   /   rightmost bit has weight 1',g,
 'Only a hit writes the recipient. The diagnostic d is a service output on the occupied orbit. Intermediate states outside this orbit are marked off. A letter label represents one scheduled contact.',
 [['turn',i+' / 34'],['hits now',p.counts[bank()]],['X, Y',numbers[2]+', '+numbers[3]],['cross term',sign(p.Y)]],
 '<h2>Replay the contact word</h2>'+bankChoice()+words()+slider('turn','After '+i+' calls',34)+buttons('turn',['Start','Return','Undo'],[0,17,34])+eq(w)+(op?table([['Actor','p'+op[0],numbers[op[0]]],['Recipient','p'+op[1],numbers[op[1]]],['Contact',hit(numbers[op[0]],numbers[op[1]])?'hit':'miss']]):'<p>The eight initial grades form the complete stock.</p>')+tip('All three words return colours 12. The offset position distinguishes their actions.'),
 'This is a rendering of the exact checked state transitions. Grade numbers serve the evaluator. The anonymous reader later sees only two bits of the total hit count. All U-bank values are displayed in E coordinates.');
}
function term(){
 const p=P[q.code],v=p.r, nums=p.grades[bank()],g0=hull('r');
 let g=g0+tx(618,55,'Three returned signs',17,ink,'middle',true);
 v.forEach((s,i)=>{let y=115+i*86;g+=tx(550,y-14,['d','−d after U','d after Z, U'][i],15,ink,'start')+line(550,y+8,692,y+8,dim,2)+dot(621+71*s,y+8,9,color(s),'white',2)+tx(722,y+13,sign(s),16,color(s),'middle',true)});
 const taps=q.bank?['13','35','03','12','26']:['36','25','35'],values=taps.map(([i,j])=>hit(nums[+i],nums[+j]));
 const h=q.bank?values[0]^values[1]:values[0],l=q.bank?1^values[2]^values[3]^values[4]:values[1]^values[2];
 g+=tx(620,366,'One live response',16,ink,'middle',true)+tx(620,401,'h = '+h+'      ℓ = '+l+'      d = '+sign(h*(1-2*l)),17,sea);
 panel('A native reading of the cross term','The 24 signed points pair into twelve observable rays. The three future responses determine the ray and survive every legal composition on this menu.','Twelve rays','Cuboctahedron   /   select a ray to evaluate the current contact bits',g,
  'The first signed response is h(1 − 2ℓ). Its two-bit code is (h, hℓ). The other coordinates require actual continuations if measured. A simultaneous reversal of the coefficient convention leaves the relative test unchanged.',
 [['cross term',sign(p.Y)],['code',''+h+(h*l)],['scalar taps',taps.length],['products',1]],
 '<h2>Read from live values</h2>'+bankChoice()+gateButtons()+slider('angle','Rotation '+q.angle+'°',360)+table(taps.map((t,i)=>['Contact '+t,values[i],i<(q.bank?2:1)?'h':'ℓ']))+eq(q.bank?'h = b₁₃ ⊕ b₃₅<br>ℓ = 1 ⊕ b₀₃ ⊕ b₁₂ ⊕ b₂₆':'h = b₃₆<br>ℓ = b₂₅ ⊕ b₃₅'),
 'Only current comparisons and Boolean operations generate the first question. H, Z and U act by the three signed permutation matrices in the certificate. This realizes a finite two-coordinate nonreal geometry without asserting arbitrary quantum state access.');
}
function lifts(){
 const v=W.map(w=>P[run(w)]),p=v[q.arm];let g='';
 g+=tx(380,44,'Same two trits at all three exits',19,ink,'middle',true);
 v.forEach((s,i)=>{
    const x=135+245*i,y=218;
    g+=box(x-111,69,222,341,i===q.arm?'#e7efec':'#f6f6f0',7,key('arm',i))+tx(x,100,['Reference kept','Real competitor','Reversed reading'][i],16,ink,'middle',true)+tx(x,134,'t = '+s.point[2],17,dim);
    g+=dot(x,y,58,'#fffefa',fog,1)+line(x-68,y,x+68,y,dim)+line(x,y-68,x,y+68,dim);
    const a=+s.v[0]/2,d=s.Y;
    g+=line(x,y,x+90*a,y-50*d,color(d),3)+dot(x+90*a,y-50*d,8,color(d));
    g+=tx(x,313,'d = '+sign(d),20,color(d),'middle',true)+tx(x,346,'grades '+s.grades[bank()].slice(2,4).join(' / '),15)+tx(x,383,'b₂₄ = '+hit(s.grades[bank()][2],s.grades[bank()][4]),17,ink,'middle',true)
 });
 panel('Three real lifts, one common reference','Each candidate is a real isometry with the right trit action and the same square. Only one commutes with the reference defined by the old mixer.','Three alternatives','Horizontal = real return   /   vertical = signed d   /   the middle point is zero',g,
  'Each of the 81 choices of images for four independent axes was checked. Exactly three orthogonal maps survive. The opening b₂₄ bit distinguishes the intended one under this precise promise.',
 [['colour',coord(p)],['duration','17'],['position',p.point[2]],['same C',q.arm===0?'yes':'no']],
 '<h2>Try the rival lifts</h2>'+bankChoice()+words()+eq(W[q.arm])+table([['Before',hit(P[0].grades[bank()][2],P[0].grades[bank()][4])+'','b₂₄'],['After',hit(p.grades[bank()][2],p.grades[bank()][4])+'','b₂₄'],['Positive edges',p.counts[bank()]+'','of 28']])+tip(q.arm?'This return breaks the common reference despite matching the trit action.':'The calibrated square root satisfies CU = I + H.',q.arm!==0),
 'The one-bit discriminator has known relative endpoints and the whole real isometry promise. It does not test every possible substitution. Select Live rails to follow the same chosen alternative.');
}
const trace=(i,w)=>{let v=[i];for(let a of w)v.push(step(v.at(-1),a));return v};
const obs=p=>p.counts[bank()]%4;
function walk(){
 const w=q.mode?'ABABCDCD':'BABDCD',tr=trace(q.code,w),n=tr.length,dx=660/(n-1),r=tr.map(i=>obs(P[i]));
 let matches=range(54),g='';
 for(let j=0;j<=3;j++)g+=tx(36,226-j*51,j)+line(56,221-j*51,730,221-j*51);
 g+=tx(55,32,'Number of positive edges modulo 4',16,ink,'start',true)+tx(55,300,'Live candidates after each reading',16,ink,'start',true);
 for(let i=0;i<n;i++){
  const x=64+i*dx,y=221-r[i]*51;
  if(i)g+=line(x-dx,221-r[i-1]*51,x,y,sea,3);
  matches=matches.filter(l=>obs(P[run(w.slice(0,i),l)])===r[i]);
  const size=matches.length;
  g+=dot(x,y,11,ink,'white',2)+tx(x,y+5,r[i],14,'white','middle',true)+tx(x,255,i?w[i-1]:'start',15,dim)+box(x-19,420-size*4,38,size*4,size===1?sea:gold,2)+tx(x,411-size*4,size,15,ink,'middle',true);
 }
 const p=P[q.code];
 panel('A receiver without terminal names','Read every unordered pair once per cut. Keep only the two low bits of the hit total. The test word moves the same two operands and reverses when finished.','54 possible cuts','Upper trace = anonymous output   /   lower bars = remaining compatible inputs',g,
 'Six steps suffice for the signed point or an invalid-colour flag. Eight distinguish all 54 cuts, including the six zero-colour frames. Every shorter fixed walk was tested even with unrestricted counts.',
 [['walk length',w.length],['contacts',n*28],['still possible',matches.length],['cross term',sign(p.Y)]],
 '<h2>Erase the labels</h2>'+bankChoice()+buttons('mode',['Point • 6','Frame • 8'])+slider('code','Starting configuration '+(q.code+1),47)+eq(w+'<br>'+r.join(' · '))+table([['Forward + undo',w.length*2+''],['Total frames','54'],['Unique traces',q.mode?'54':'47']])+tip('Compatible frame indices, starting at one, are '+matches.map(m=>m+1).join(', ')+'.'),
 'At each cut the order of enumeration may change. This requires complete delivery of the pairs, honest totals and the specified actions or a certification of their future responses. It supplies no record of which microscopic body moved.');
}
function wire(){
 let info=db.paths[bank()].wire,g='',data=[56**6,info[0][0],info[1]],a=data[Math.min(2,q.depth-1)];
 // A single reply class cannot give a wiring. Use exact counts of compatible choices for each first contact.
 const b=P[0].grades[bank()],B=b.reduce((l,x)=>l+b.reduce((v,y)=>v+hit(x,y),0),0)/2;
 function count(ij){let [i,j]=ij;let t=b.slice();t[j]^=hit(t[i],t[j])*t[i];let s=0;for(let k=0;k<8;k++)for(let l=0;l<k;l++)s+=hit(t[k],t[l]);return s%4}
 let f=range(8).flatMap(i=>range(8).filter(j=>i!==j).map(j=>[i,j]));
 const single=routes.map(op=>f.filter(l=>count(l)===count(op)).length).reduce((x,y)=>x*y);
 data=[56**6,single,info[0][0],info[1]];a=data[q.depth];
 g+=tx(47,50,'Assignments consistent with every challenged word',17,ink,'start',true);
 data.forEach((num,i)=>{
    const y=107+i*79,w=44*Math.log10(num);
    g+=tx(45,y+6,'Depth '+i,16,i===q.depth?sea:dim,'start',i===q.depth)+box(151,y-14,470,28,'#eff1ed',3)+box(151,y-14,w,28,i===q.depth?sea:'#9dc1b8',3)+tx(735,y+5,num.toLocaleString('en-US'),14,ink,'end',true)
 });
 g+=tx(151,409,'1',13,dim)+tx(371,409,'10⁵',13,dim)+tx(591,409,'10¹⁰',13,dim)+tx(362,441,'Logarithmic assignment count',13,dim);
 panel('Can the wiring certify itself?','Assign any ordered pair of distinct slots to each of six commands, including repeated assignments. Test the terminal hit counts modulo four. Wiring must be stable within this experiment.','56⁶ hypotheses','Counts include all simultaneous renamings of the opening chart',g,
  'At depth two only initial symmetries survive on E. On U two additional length-three challenges, AYC and ADB, remove the remaining 384 alternatives. A single triple can eliminate at most 256.',
  [['depth',q.depth],['symmetries',info[1]],['other choices',a===info[1]?'none':a>1e5?'many':a-info[1]],['identified',a===info[1]?'yes':'no']],
  '<h2>Challenge depth</h2>'+bankChoice()+buttons('depth',['0','1','2','3'])+eq(a.toLocaleString('en-US')+' assignments')+table([['Opening hits',B+''],['First failing word',info[3]],['False response',info[4]+''],['Correct response',info[5]+'']])+tip(a===info[1]?'All surviving installations are simultaneous initial symmetries.':'At least one genuinely different assignment survives.',a!==info[1]),
  'The listed failing word distinguishes a concrete competitor at the final required depth. The exact search assigns individual contacts recursively and tests each new pair, retaining all aliases. No physical names are recovered.');
}
function tour(){
 const d=T[bank()],g0=q.block,offset=d.blocks.slice(0,g0).reduce((s,x)=>s+x.length,0),s=P.find(p=>p.code===d.states[g0]),u=d.blocks[g0],a=d.returns.slice(offset,offset+9);
 let g=tx(32,40,'378 consecutive blocks',16,ink,'start',true)+tx(726,40,'Select a block to inspect its fingerprint',14,dim,'end');
 const cols=21,rad=25;
 d.blocks.forEach((w,i)=>{let x=36+Math.floor(i%cols)*33,y=64+Math.floor(i/cols)*14;
  g+=box(x,y,28,10,i===g0?fire:w.length===8?sea:i<g0?'#75aba3':fog,1,key('block',i))});
 g+=tx(34,351,'Fingerprint of block '+(g0+1),16,ink,'start',true);
 a.forEach((v,i)=>{g+=box(36+i*77,371,68,48,v%2?ink:sea,3)+tx(70+i*77,402,v,20,'white','middle',true)+tx(70+i*77,439,i?u[i-1]:'entry',12,dim)});
 panel('One continuous certification walk','At most 54 reachable deterministic states are allowed, including all routing memory. A distinguishing word identifies each block start and recovers every transition without trusting an inverse.','No reset','One cell per block   /   dark green Q alone   /   orange selected   /   chronological order',g,
  'Q = ABABCDCD. At each of 54 states the circuit uses Q and each of six Qa blocks. A final Q identifies the last endpoint. The 55th-state countermodel passes the full tour and changes XY.',
  [['requests','3,356'],['states','54'],['transitions','324'],['reset calls','0']],
  '<h2>Inspect the tour</h2>'+bankChoice()+slider('block','Block '+(g0+1)+' / 378',377)+buttons('block',['First','Middle','Last'],[0,188,377])+eq(u)+table([['Start at call',String(offset+1)],['Colour',coord(s)],['Position t',String(s.point[2])],['Terminal action',u[8]||'Q alone']])+tip('The verifier stores the expected replies and issues the tape. The 54-state bound applies to the tested process.'),
  'Given the capacity and deterministic time-homogeneous output law, 54 distinct fingerprints exhaust the possible states. Q-only blocks certify the intervening Q map. Each Qa edge therefore identifies a single command from a known state. Without the bound a private copy can diverge later.');
}
function drift(){
 const g1=W[0]+'BABDCD',g2='YBYBAYXDAXABXAYAXYCDBCB',k=q.echo,paths=[g1,g2].map(w=>trace(0,w+rev(w))),p=paths.map(t=>P[t[k]]);
 let g='';
 p.forEach((s,i)=>{
    const x=189+382*i;
    g+=tx(x,36,i?'Drifted contacts':'Intended contacts',18,i?fire:sea,'middle',true)+network(s,x,178,110,null,!!q.mark);
    g+=tx(x,341,'Hits '+s.counts[bank()]+'    ·    colour '+coord(s)+'    ·    t = '+s.point[2],15,ink,'middle',true)
 });
 g+=line(380,26,380,351,fog,1.7)+tx(30,385,'Orange = changed contact',13,dim,'start')+tx(733,385,'17 preparation  +  6 diagnostic  +  23 inverse',13,dim,'end');
 range(47).forEach(j=>{let x=30+15*j;
 g+=box(x,399,12,23,j===k?ink:['',(g1+rev(g1))[j-1]].includes((g2+rev(g2))[j-1])||!j?fog:fire,1,key('echo',j));
 if([0,17,23,29,46].includes(j))g+=tx(x+6,442,j,13,dim)});
 panel('The same graph can hide a different event','These histories agree as unlabelled graphs at every cut. At cut 17 the intended cross term is +1. The substitute has zero. Both anonymous decoders report +1 and both executions restore the stock.','Sharp obstruction','Independent relabelling allowed at every cut   /   toggle slot labels for the auditor’s view',g,
  'Six changed forward calls are necessary and sufficient under full anonymous graph inspection for this program. With just the hit count modulo four, E needs three substitutions and U needs two. The patterns undo in reverse.',
  [['cut',k+' / 46'],['intended d',sign(p[0].Y)],['drifted d',sign(p[1].Y)],['graph','same']],
  '<h2>Follow a hidden change</h2>'+bankChoice()+buttons('mark',['Unlabelled','Audit labels'])+slider('echo','Cut '+k,46)+buttons('echo',['Start','17','23','46'],[0,17,23,46])+eq(g1+'<br>'+g2)+tip(k===17||k===29?'Different live values have the same contact graph. A correct return cannot certify the earlier route.':'The drawing uses fixed slot positions to show the difference. The blind reader cannot track these positions.',true),
  'The rival uses different actual contacts for the nominal commands. This is allowed in the drifting model. The deterministic bounded certificate in the previous panel excludes such an unexplained future divergence within the tested response law. The two graphs have equal canonical forms by exhaustive degree-class permutation.');
}
function draw(){
 document.querySelectorAll('nav button').forEach((e,i)=>{e.classList.toggle('on',tab===i);e.setAttribute('aria-pressed',tab===i)});
 [geometry,live,term,lifts,walk,wire,tour,drift][tab]();
}
function update(f,i){
 if(f==='page'){tab=i;$('details').open=false}
 else if(f==='apply')q.code=i===4?0:i===3?P.findIndex(p=>p.next[2]===q.code):P[q.code].next[i];
 else q[f]=i;
 draw()
}
$('nav').innerHTML=titles.map((n,i)=>'<button '+key('page',i)+'><i>0'+(i+1)+'</i>'+n+'</button>').join('');
document.addEventListener('click',e=>{let el=e.target.closest('[data-k]');if(el)update(el.dataset.k,+el.dataset.v)});
document.addEventListener('input',e=>{let el=e.target;if(el.dataset.range)update(el.dataset.range,+el.value)});
document.addEventListener('keydown',e=>{if(!e.ctrlKey&&!e.metaKey&&!e.altKey&&/^[1-8]$/.test(e.key))update('page',+e.key-1)});
$('#reset').onclick=()=>{q={...initial};draw()};
function download(text,type,ext){
  const a=document.createElement('a'),u=URL.createObjectURL(new Blob([text],{type}));
  a.href=u;a.download='Obelisk47-'+(tab+1)+'.'+ext;a.click();setTimeout(()=>URL.revokeObjectURL(u),3000)
}
$('#save').onclick=()=>download(JSON.stringify({panel:titles[tab],settings:q,values:$('.read').innerText,db},null,2),'application/json','json');
$('#vector').onclick=()=>download(new XMLSerializer().serializeToString($('svg')),'image/svg+xml','svg');
draw();
