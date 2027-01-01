'use strict';
const $=s=>document.querySelector(s), range=n=>Array.from({length:n},(_,i)=>i), S=Math.sqrt(2), tau=2*Math.PI;
const ink='#13303e', sea='#00796e',fire='#bc441b',dim='#526b75',fog='#dce6e4',ice='#deefe9',sand='#f9e5d7',gold='#bd7921';
const initial={edges:7,aux:1,lambda:0,t:70,p:50,k:0,b:0,x:1,y:0,keep:3,field:0,pair:0,requests:7,angle:21,mode:1,scale:0,label:0};
let q={...initial},tab=0;
const titles=['Reference','Joint test','Mixer','Spectators','One carrier','24-cell','Bell inputs','Calibration'];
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
const threshold=(7+4*S)/17, tbar=()=>slider('t','Reversal strength   t = '+(q.t/100).toFixed(2))+buttons('t',['0.60','0.70','0.75','1.00'],[60,70,75,100]);
function ladder(){
  const t=q.t/100, x=a=>145+a*548, limits=[1,1,threshold,.6], fail=limits.findIndex(l=>t>l)+1;
  let g=tx(145,37,'Allowed reversal strength',16,ink,'start',true);
  range(11).forEach(i=>{g+=line(x(i/10),85,x(i/10),385)+tx(x(i/10),409,(i/10).toFixed(1),13,dim)});
  limits.forEach((l,i)=>{
    let y=120+76*i, pass=l>=t;
    g+=tx(35,y+4,i<3?'k = '+(i+1):'k ≥ 4',17,ink,'start',true)+box(x(0),y-17,548,34,sand,4)+box(x(0),y-17,548*l,34,ice,4)+line(x(l),y-21,x(l),y+21,sea,2.6)+tx(x(l)-3,y+35,[1,1,'(7 + 4√2) / 17','3 / 5'][i],15,sea,'end',true)+tx(35,y+21,pass?'passes':'fails',13,pass?sea:fire,'start');
  });
  g+=box(x(t)-32,47,64,27,ink,4)+tx(x(t),66,t.toFixed(2),16,'white');
  limits.forEach((l,i)=>{g+=line(x(t),87+76*i,x(t),141+76*i,ink,1.5,'5 3')+dot(x(t),120+76*i,7.5,l>=t?sea:fire,'#fffefa',2)});
  const a=(1+S+t*(1-3*S))/2,b=3-5*t;
  panel('How much reference is enough?','Reverse five calibrated directions at once. A small reference lets different rotations explain different inputs. A single channel must survive every input.','Exact cutoffs',inked('■ passes',sea)+'   '+inked('■ rejected',fire)+'   /   k = complex reference dimension',g,
    'Equality passes. The third threshold is '+threshold.toFixed(6)+'… . The four-level test detects a failure invisible to every smaller reference when 0.6 &lt; t ≤ '+threshold.toFixed(6)+'… .',
    [['first failure',fail?'k = '+fail:'none'],['3-level test',a.toFixed(4)],['4-level test',b.toFixed(4)],['one channel',fail?'No':'Yes']],
    '<h2>One map, four demands</h2>On the span of identity and five fixed-volume signs, preserve identity and send each Gᵢ to −tGᵢ.'+tbar()+eq('w₃ = [1 + √2 + t(1 − 3√2)] / 2<br>w₄ = 3 − 5t')+'A negative value rules out the indicated reference size. Each cutoff has a matching constructive proof.'+tip(!fail?'Average five sign conjugations at t = 3/5. Dilute with the identity-output trace map for smaller t.':fail===4?'All three-level tests pass. A single four-level reference rules out every completely positive extension.':'Three levels suffice to catch this reversal. A pair of levels can never do it.',!!fail),
    'Reference.md proves the third bound using three explicit compressed Kraus factors and a positive 12 × 12 input. For k = 2 the five coefficient matrices are real-linearly dependent. In a rotated frame, flipping only four axes fits each test. These statements use the supplied matrix order and a fixed orientation. The control sweeps a map on a subspace, leaving its other ten responses unspecified.');
}
function joint(){
  let g='', t=q.t/100, rows=db.roster.joint, [pattern,s]=rows[q.pair];
  ['pattern','five joint signs','C','3 + C','3 − t C'].forEach((z,i)=>g+=tx([64,237,400,510,648][i],35,z,15,ink,'middle',true));
  rows.forEach(([v,c],i)=>{
    let y=61+24*i,val=3-t*c;
    g+=box(20,y-15,720,23,i===q.pair?'#d7e5e5':(i%2?'#f6f6f1':'#fffefa'),2,key('pair',i))+tx(64,y+1,i,14,dim);
    v.forEach((n,j)=>{g+=dot(150+j*43,y-4,9,n>0?sea:'#b9cdca')+tx(150+j*43,y+1,n>0?'+':'−',15,n>0?'white':ink)});
    g+=tx(400,y+1,c,14)+tx(510,y+1,c+3,14)+box(600,y-11,Math.abs(val)*17,15,val<0?sand:ice)+tx(650,y+1,val.toFixed(2),14,val<0?fire:sea,'middle',true);
  });
  panel('A joint witness in the original chart','The five cross products commute. Their product is +1. Only the sixteen even sign patterns survive. Select a row to inspect its evaluation.','Rational word test','Spectral projectors   /   normalized trace 1⁄16 each',g,
    'C = Σ Hᵢ Aᵢ has spectrum 5 once, 1 ten times and −3 five times. The signed chart supplies the algebraic words. A positive joint test and a returned reference still need an operational realization.',
    [['pattern',pattern.map(z=>z>0?'+':'−').join('')],['sum',s],['input',s+3],['output',(3-t*s).toFixed(2)]],
    '<h2>Five silent cross pairs</h2>'+table(db.roster.W.map((h,i)=>['H'+(i+1)+' · '+h,'A'+(i+1)+' · '+db.roster.N[i],pattern[i]===1?'+':'−']))+tbar()+slider('pair','Pattern '+q.pair,15)+tip(s*t>3?'This positive input turns negative. The map fails on this projector.':'This projector accepts. Inspect row 0 to see the extremal test.',s*t>3),
    'Use eₛ = ∏ᵢ₌₁⁴(1 + sᵢ HᵢAᵢ)/16. The fifth sign follows by volume. The 16 idempotents resolve the identity, and 3 + C is a nonnegative combination of them. Each projector is its own adjoint square. The conclusion about actual service requires the A family to survive in place. The C here denotes the joint sum, distinct from the mixer scalar on plate 03.');
}
function mixer(){
  const {k,b,x,y}=q, z=(n)=>(n%3+3)%3, idx=k+8*b,pt=(i,r)=>[238+r*Math.sin(tau*i/8),227-r*Math.cos(tau*i/8)];
  let a=x,d=b?-y:y,g='';
  range(k).forEach(()=>{[a,d]=[a-d,a+d]}); a=z(a);d=z(d);
  range(8).forEach(i=>{g+=line(...pt(i,113),...pt(i,185))});
  [0,1].forEach(h=>{
    let r=h?113:185;g+=dot(238,227,r,'none',fog,2);
    range(8).forEach(i=>{let [u,v]=pt(i,r), l=i+8*h;
      g+=dot(u,v,21,l===idx?ink:h?ice:'#ecf1f2',l===idx?ink:h?sea:'#8ea5a9',1.5,key('jump',l))+tx(u,v+5,i+(h?'Z':''),14,l===idx?'white':ink,'middle',true)
    })
  });
  g+=tx(238,222,'Rᵏ Zᵇ',25,ink,'middle',true)+tx(238,245,'R = HZ',13,dim)+line(466,50,466,405)+tx(600,71,'Signal plane  /  F₃²',17,ink,'middle',true);
  [0,1,2].forEach(i=>{g+=line(518,290-75*i,682,290-75*i)+line(525+i*75,131,525+i*75,299)+tx(525+i*75,319,i)+tx(500,295-75*i,i);
    range(3).forEach(j=>{g+=dot(525+75*i,290-75*j,6,fog)})});
  g+=dot(525+x*75,290-y*75,15,'none',gold,3)+dot(525+a*75,290-d*75,10,sea)+tx(598,360,'○  input',15,gold)+tx(598,383,'●  output',15,sea);
  panel('Two returned operations, sixteen words','Compose H and Z on the left. The outer ring holds the powers of R, the inner ring appends Z on the right. Click a word to jump there.','Exact action over F₃','Semidihedral action   /   each node is a distinct map',g,
    'On an additive carrier where the central flip acts as negation, C = R + R³ is central and C² = −2. The two returned trits alone do not say that histories can be added as amplitudes.',
    [['k',k],['b',b],['input','('+x+', '+y+')'],['output','('+a+', '+d+')']],
    '<h2>Compose at a clean cut</h2>'+eq('H(a,b) = (a + b, a − b)<br>Z(a,b) = (a, −b)')+buttons('act',['H','Z','R','Identity'],[0,1,2,3])+slider('jump','Select word '+idx,15).replace('undefined',idx)+'<label>First trit</label>'+buttons('x',[0,1,2])+'<label>Second trit</label>'+buttons('y',[0,1,2])+tip('H² = R⁴ = −I and ZRZ = R³. Try H twice, then twice more. The zero input cannot detect any of these steps.'),
    'In normal form the update is (i,d)(k,b) = (i + 3ᵈk mod 8, d ⊕ b). The two operations come from the clean boundaries of Observer 45. The permutation representation on configurations has both central characters. Restrict to odd differences for the rational signed action. A map preserving addition from the trits into a torsion-free group is zero.');
}
function spectator(){
  const r=q.keep, free=5-r, avail=free*(free-1)/2,ok=q.field===2 || free>=(q.field?2:3);
  const pts=range(5).map(i=>[354+188*Math.sin(tau*i/5),227-174*Math.cos(tau*i/5)]);
  let g='';
  pts.forEach(([x,y],i)=>{pts.slice(i+1).forEach(([u,v],j)=>{
    let l=i+j+1, kept=l>=free,used=i===0&&(l===1||(!q.field&&l===2))&&q.field!==2&&ok;
    g+=line(x,y,u,v,used?sea:kept?'#c6cecd':'#90b8b5',used?6:kept?1.2:2.4,kept?'4 4':'')
  })});
  pts.forEach(([x,y],i)=>{g+=dot(x,y,29,i<free?'#fffefa':ink,ink,2)+tx(x,y+6,db.roster.N[i],17,i<free?ink:'white','middle',true)});
  g+=tx(720,40,'Reference',14,dim,'end')+tx(720,66,['Rational','Real','Central K'][q.field],19,ink,'end',true)+tx(27,403,'Skew terms left',14,dim,'start')+tx(27,428,avail+' / 10',20,ink,'start',true);
  panel('What has to move with the mixer?','Hold selected signed spectator axes fixed while swapping two system axes and negating the other three. Each locked axis removes four incident pair terms.','Signed frame','● fixed   ○ free    /    dashed = forbidden    /    green = witness',g,
    'The last r spectators are locked. Every surviving edge stands for AᵢAⱼ. A separate central root, if supplied, needs none of these edges. The constraint concerns pointwise preservation of signed coordinates.',
    [['fixed',r+' / 5'],['edges',avail],['max fixed',[2,3,5][q.field]],['mixer',ok?'exists':'blocked']],
    '<h2>Where does C live?</h2>'+eq('U = C (Gᵢ + Gⱼ) / 2<br>C* = −C  ·  C² = −2')+slider('keep','Fixed spectator axes   '+r,5)+buttons('field',['Rational','Real','Central K'])+'Here K = ℚ(√−2). The skew residual words span the ten edges over the original field.'+tip(ok?['Take C = A₁A₂ + A₁A₃. The two unit skew words anticommute.','Take C = √2 A₁A₂. Its coefficient is irrational.','Take the new central scalar c with c² = −2. It commutes with all five spectators.'][q.field]:avail?'One remaining edge needs a rational coefficient of square two.':'No skew term survives. A mixer of this signed type is impossible.',!ok),
    'A signed use and its negative have the same adjoint action. Direct relative comparisons along a tree on the ten mixers can calibrate nine relative signs when the root is central and each sign is independent. This does not install the mixer or establish its reference custody.');
}
const world=[[1,0,0],[0,1,0],[0,0,1]],faces=[[0,1],[0,2],[1,2]],residual=[97,216,185],bases=[55,86,239];
function triangle(){
  let g='', cand=[0,1,2],n=0;
  const pr=([x,y,z])=>[294+146*x-96*y,228+48*x+80*y-151*z];
  world.forEach((v,i)=>{g+=line(...pr(v.map(x=>-x*1.15)),...pr(v.map(x=>x*1.15)),'#94a8aa',1,'4 4')});
  faces.forEach(([a,b],i)=>{
    const active=q.requests>>i&1,color=[sea,fire,'#5965ae'][i];
    if(active){n++;cand=cand.filter(x=>x===a||x===b)}
    let ps=range(121).map(j=>pr(world[a].map((x,l)=>x*Math.sin(tau*j/120)+world[b][l]*Math.cos(tau*j/120))));
    g+='<polyline fill="none" points="'+ps.map(x=>x.join(',')).join(' ')+'" stroke="'+(active?color:fog)+'" stroke-width="'+(active?3:1.6)+'"/>';
    let y=105+84*i; g+=line(510,y,546,y,active?color:fog,4)+tx(558,y+5,'z = '+residual[i],16,active?color:dim,'start',true)+tx(558,y+28,bases[a]+' ⊕ '+bases[b],14,dim,'start');
  });
  world.forEach((v,i)=>[-1,1].forEach(j=>{const [x,y]=pr(v.map(x=>j*x));let hit=cand.includes(i);
    g+=dot(x,y,hit?9:6,hit?ink:'#fffefa',ink,1.4)+tx(x+(i===2?0:(i===1?-34:36)*j),y+(i===2?-23*j:5),(j>0?'+':'−')+bases[i],15,ink,'middle',true)}));
  panel('Every pair works. The triple fails.','Demand a single signed endpoint family for the U8 additions. A requested edge restricts the common reference to one great circle. Remove any request to expose the surviving choices.','Actual U8 residues','Orthographic sketch   /   three coordinate circles   /   solid dots mark compatible axes',g,
    'The labels ±55, ±86 and ±239 denote signed words. Only marked shared axes are true intersections. Other projected crossings are incidental. Without requests the omitted two axes and isolated scalar choices also return.',
    [['requests',n],['pair tests','pass'],['odd test',n===3?'0 = 1':'clear'],['solution',['S⁴ ∪ ±1','circle','2 points','empty'][n]]],
    '<h2>One witness for all</h2>'+eq('q(v) = 0,   v ⟂ W<br>B(v,z) = 1 for every requested z')+row(residual.map((z,i)=>'<button '+key('toggle',i)+' aria-pressed="'+!!(q.requests>>i&1)+'" class="'+(q.requests>>i&1?'on':'')+'">'+z+'</button>').join(''))+buttons('requests',['Clear','Two','All'],[0,3,7])+tip(n===3?'97 ⊕ 216 ⊕ 185 = 0. Three required hits add to 1, contradicting bilinearity.':n===2?'The common coordinate is '+bases[cand[0]]+'. Either sign works.':n?'Choose any unit vector in this plane.':'The signed old actions alone leave the reference undetermined.',n===3)+'<p>With the projected grades fixed, a split nonsingular repair costs two dimensions and changes seven of the 28 full edges.</p>',
    'After fixing all old pair products, every old endpoint differs from its calibrated value by one common commuting involution. A cross edge requires anticommutation with that residual. Each allowed real self-adjoint expansion lies on the indicated coordinate circle. The volume contradiction for eight anticommuting endpoints survives unrestricted scalar extension.');
}
const vertices=[...range(4).flatMap(i=>[-1,1].map(z=>range(4).map(j=>i===j?z:0))),...range(16).map(i=>range(4).map(j=>(i>>j&1)-.5))];
const envelope=p=>Math.max(0,(4*p-1)/11,(3*p-1)/4,(8*p-3)/7,2*p-1);
function cell(){
  const a=q.angle*tau/360,p=q.p/100,h=envelope(p),X=x=>412+305*x,Y=x=>370-282*x;
  let g=tx(200,40,'24 preparations  ·  96 edges',16,ink,'middle',true)+tx(562,40,'Minimum hidden response',16,ink,'middle',true);
  const rot=(v,i,j,t)=>{let [x,y]=[v[i],v[j]]; v[i]=x*Math.cos(t)-y*Math.sin(t); v[j]=x*Math.sin(t)+y*Math.cos(t)};
  const coords=vertices.map(vec=>{let v=vec.slice();rot(v,0,3,a);rot(v,1,2,a*.9);rot(v,1,3,.68);rot(v,0,2,.38);let [x,y,z,w]=v;return [197+167*x,227+167*y,z+.26*w]});
  coords.forEach(([x,y,z],i)=>coords.slice(0,i).forEach(([u,v,w],j)=>{
    if(vertices[i].reduce((b,e,k)=>b+e*vertices[j][k],0)===.5)g+=line(x,y,u,v,(z+w)>0?'#a2c5bc':'#d5e3de',(z+w)>0?1.6:1)
  }));
  coords.map((v,i)=>[...v,i]).sort((u,v)=>u[2]-v[2]).forEach(([x,y,z,i])=>g+=dot(x,y,5+2.3*z,i<8?ink:sea,'white',1));
  g+=tx(198,423,'8 axial   /   16 half-sign vectors',14,dim)+box(X(0),Y(1),X(.5)-X(0),282,'#eef6f1');
  range(5).forEach(i=>{let v=i/4;g+=line(X(0),Y(v),X(1),Y(v))+tx(401,Y(v)+5,v,12,dim,'end')+tx(X(v),393,v,12,dim)});
  [1/4,1/2].forEach((v,i)=>{g+=line(X(v),Y(1),X(v),Y(0),dim,1.3,'3 4')+tx(X(v),79,i?'NC':'erase',13,dim)});
  let prev=0;
  for(let v of [.25,7/17,5/11,2/3,1]){
    g+=line(X(prev),Y(envelope(prev)),X(v),Y(envelope(v)),ink,3)+dot(X(v),Y(envelope(v)),3.6,ink);prev=v
  }
  g+=line(X(p),Y(h),X(p),Y(0),fire,2)+dot(X(p),Y(h),7,fire,'white',2)+tx(567,423,'visible retention   p',14,dim);
  panel('A classical table can still hide a cost','The four measured signs fix 24 preparation responses. What is the least response on the eleven higher words if the same device must also be a quantum channel?','Exact envelope','4D rotation → projection   /   shaded region admits a preparation model',g,
    'The dark graph is the optimal worst hidden transfer. Each segment has a matching distribution on sixteen signs. The p = 1/2 table has a noncontextual model even though any channel must retain a hidden response of at least 1/7.',
    [['retention',p.toFixed(2)],['minimum',h.toFixed(5)],['erase all',p<=.25?'yes':'no'],['prep. NC',p<=.5?'yes':'no']],
    '<h2>Same visible answers</h2>'+slider('p','Visible retention   p = '+p.toFixed(2))+buttons('p',['¼','½','¾','1'],[25,50,75,100])+slider('angle','4D rotation   '+q.angle+'°',360)+eq('h = max { 0, (4p − 1)/11, (3p − 1)/4,<br>(8p − 3)/7, 2p − 1 }')+tip((p<=.25?'A fully erasing channel works.':p<=.5?'Erasing all hidden words would sacrifice complete positivity.':'The preparation equivalences rule out a classical model.')+' Measurement noncontextuality alone is possible throughout.',p>.5),
    'The 24-cell edges join pairs at inner product 1/2. Rotation affects only the drawing. The left-hand points specify preparations scaled by p in the table (1 + p n·v)/2. The right-hand optimization uses diagonal word transfers in a complete trace-preserving channel. It is also optimal in induced Hilbert–Schmidt norm. The classical test supplies equal-mixture relations and normalized nonnegative responses.');
}
function bell(){
  const data=db.bell[q.scale],probs=data[q.mode],n=probs.length,p=q.label, term=a=>a.split('/').reduce((b,c)=>+b/c), value=i=>[15,14,4,8].reduce((s,y,j)=>s^((i>>j&1)*range(4).reduce((b,k)=>b^((y&i)>>k&1),0)),0);
  let g='',step=640/n;
  ['Same','Conjugate'].forEach((lab,j)=>{
    let y=185+j*201,c=q.mode===j?sea:dim;
    g+=tx(27,y-136,lab,16,c,'start',true)+tx(711,y-136,'P(0) = '+data[j][0],15,c,'end',true);
    [0,.25,.5].forEach(v=>{g+=line(82,y-v*228,724,y-v*228)+tx(71,y-v*228+4,v,12,dim,'end')});
    data[j].forEach((s,i)=>{
      let x=84+i*step,h=term(s)*228;
      if(i===p)g+=box(x+1,y-120,step-2,143,'#eceee9',2);
      g+=box(x+6,y-h,step-12,h,i===p?fire:c,1)+tx(x+step/2,y+20,q.scale?['I','X','Z','Y'][i]:i,14,ink,'middle',i===p)+box(x,y-120,step,142,'transparent',0,key('label',i));
    });
  });
  g+=tx(397,441,q.scale?'Bell coordinate':'Bell label q   /   interleaved x and z bits',14,dim);
  panel('Which second input was prepared?','Compare the two exact Bell distributions for the same first input. Conjugating the other copy changes the identity coordinate and the set of possible outcomes.','Source audit','Probability   /   shared vertical scale   /   select a column for exact fractions',g,
    'A homogeneous binary quadratic is zero at label 0. Positive identity weight rules out a constant-one law on the support of conjugated input. The verifier and manuscript test different preparations.',
    [['same',data[0][p]],['conjugate',data[1][p]],['support',probs.filter(x=>x!=='0').length+' / '+n],['P(0)',probs[0]]],
    '<h2>Test the convention</h2>'+buttons('scale',['Manuscript','One qubit'])+eq(q.scale?'ψ = (1, i) / √2':'ψ = (1, 2, 2, 3i) / √18')+buttons('mode',['Same','Conjugate'])+slider('label','Selected label   '+p,n-1)+table([['Weight',probs[p]],['On support',probs[p]==='0'?'no':'yes'],q.scale?['Basis','I X Z Y']:['qᵀMq mod 2',String(value(p))]])+tip(q.mode?'At identity the amplitude is the norm squared divided by √d. The probability is 1/d.':q.scale?'Only X and Z survive for this preparation.':'All nine supported outcomes have quadratic value one.',!!q.mode),
    'For the two-qubit case M has binary rows 15, 14, 4, 8. The script computes sums of squares of exact Gaussian integer overlaps with the two versions of the second input. A separate recipe to prepare the conjugate is allowed. Transposition of an arbitrary unknown input fails when a reference is retained.');
}
function calibration(){
  const n=q.edges,z=q.aux,l=q.lambda/50-1,full=n===7, forced=full&&z!==0, overlap=(5+4*l)/9,sector=-(1-l)/4;
  const pts=range(7).map(i=>[205+143*Math.sin(tau*i/7),222-148*Math.cos(tau*i/7)]);
  let g=tx(203,33,'Real pair tests',17,ink,'middle',true)+line(402,43,402,408);
  pts.forEach(([x,y],i)=>{
    const on=i<n;
    g+=line(205,222,x,y,on?sea:'#a7b8ba',on?3:1.4,on?'':'5 4');
    if(i===5&&z===1)g+='<path d="M205 222 Q145 335 '+x+' '+y+'" fill="none" stroke="'+fire+'" stroke-width="3"/>'+tx(121,316,'c',20,fire);
    g+=dot(x,y,25,on?ice:'#fffefa',on?sea:dim,1.5)+tx(x,y+5,(i+1).toString(2).padStart(3,'0'),14,ink,'middle',true);
  });
  g+=dot(205,222,28,ink)+tx(205,227,'000',15,'white','middle',true)+tx(205,426,'Input labels  ·  110 ↔ 111 at output',14,dim);
  const X=u=>445+134*(u+1),Y=u=>291-167*u;
  g+=tx(575,57,'What a transpose leaves behind',16,ink,'middle',true);
  [-.5,0,.5,1].forEach(u=>{g+=line(X(-1),Y(u),X(1),Y(u),u===0?'#adbdbe':fog)+tx(437,Y(u)+5,u,12,dim,'end')});
  g+=line(X(-1),Y(1/9),X(1),Y(1),sea,3)+line(X(-1),Y(-.5),X(1),Y(0),fire,3)+line(X(l),Y(1),X(l),Y(-.5),ink,1,'5 4');
  g+=dot(X(l),Y(overlap),6,sea,'white')+dot(X(l),Y(sector),6,fire,'white')+tx(445,105,'nonreal ray overlap',14,sea,'start')+tx(711,367,'joint expectation',14,fire,'end')+tx(X(-1),404,'−1',14)+tx(X(1),404,'+1',14)+tx(X(0),404,'λ',16,ink,'middle',true);
  panel('One nonreal comparison closes the tree','The reversible AND target is fixed on eight basis inputs. After seven real sum tests every positive competitor, in output coordinates, is a mixture of identity and transpose.','Promised basis action','Solid spokes = calibrated   /   c² = −2   /   transpose at λ = −1',g,
    'The plot tests the same candidate two ways. A nonreal projector must return with overlap one. The two-level test requires a nonnegative joint expectation. Each enforces λ = 1. Below seven spokes further competitors survive.',
    [['components',8-n],['overlap',overlap.toFixed(4)],['joint test',sector.toFixed(4)],['unique map',forced?'yes':'no']],
    '<h2>Calibrate a paid operation</h2>'+slider('edges','Real sums   '+n+' of 7',7)+buttons('aux',['No extra','Ratio c','Joint pair'])+slider('lambda','Try a candidate   λ = '+l.toFixed(2))+eq('Φ(A) = (1 + λ) A / 2 + (1 − λ) Aᵀ / 2')+tip(!full?'One untested output can still carry an independent sign or outside flag.':!z?'Every point on this line agrees on all the real probes.':l===1?'This candidate passes. The tested map is now unique.':'This candidate fails the selected extra comparison.',!!z&&l<1),
    'The optional nonreal ray joins 000 to 110. The joint test uses the 000 and 001 lines and an idle two-level reference. Each is a genuinely additional preparation and effect. The two-point identities are full projector requirements, or saturated overlaps in the trace-preserving case. If less than seven spokes are present a disconnected component can be pinched without disturbing the extra test in this menu.');
}

function draw(){
  document.querySelectorAll('nav button').forEach((e,i)=>{e.classList.toggle('on',tab===i);e.setAttribute('aria-pressed',tab===i)});
  [ladder,joint,mixer,spectator,triangle,cell,bell,calibration][tab]();
}
function update(f,i){
  if(f==='page'){tab=i; $('details').open=false}
  else if(f==='act'){
    if(i===3)q.k=q.b=0;
    else {q.k=((i!==1?1:0)+(i===2?1:3)*q.k)%8; q.b^=Number(i!==2)}
  }else if(f==='jump'){q.b=i>>3;q.k=i%8}
  else if(f==='toggle')q.requests^=1<<i;
  else {q[f]=i;if(f==='scale')q.label=0}
  draw()
}
$('nav').innerHTML=titles.map((n,i)=>'<button '+key('page',i)+'><i>0'+(i+1)+'</i>'+n+'</button>').join('');
document.addEventListener('click',e=>{let el=e.target.closest('[data-k]');if(el)update(el.dataset.k,+el.dataset.v)});
document.addEventListener('input',e=>{let el=e.target;if(el.dataset.range)update(el.dataset.range,+el.value)});
document.addEventListener('keydown',e=>{if(!e.ctrlKey&&!e.metaKey&&!e.altKey&&/^[1-8]$/.test(e.key))update('page',+e.key-1)});
$('#reset').onclick=()=>{q={...initial};draw()};
function download(text,type,ext){
  const a=document.createElement('a'),u=URL.createObjectURL(new Blob([text],{type}));
  a.href=u;a.download='Obelisk46-'+(tab+1)+'.'+ext;a.click();setTimeout(()=>URL.revokeObjectURL(u),3000)
}
$('#save').onclick=()=>download(JSON.stringify({panel:titles[tab],settings:q,values:$('.read').innerText,db},null,2),'application/json','json');
$('#vector').onclick=()=>download(new XMLSerializer().serializeToString($('svg')),'image/svg+xml','svg');
draw();
