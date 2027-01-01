// Type, colour and paired panels follow the Blueprint 21 reading edition.
const navy='#112e42', green='#00655c', orange='#9b3713', cobalt='#244fa6', ink='#435d6c', line='#c8d7d9',
      mist='#eff4f4', blue='#e3edff', mint='#d8f3e9', peach='#ffebdf', white='#fff',
      esc=t=>String(t).replaceAll('&','&amp;').replaceAll('<','&lt;').replaceAll('>','&gt;'),
      txt=(x,y,t,c=navy,size=17,w=500,a='start',font='Arial,sans-serif')=>
       `<text x="${x}" y="${y}" fill="${c}" font-size="${size}" font-family="${font}" font-weight="${w}" text-anchor="${a}">${esc(t)}</text>`,
      num=(x,y,t,c=navy,size=17,w=600,a='middle')=>txt(x,y,t,c,size,w,a,'DejaVu Sans Mono,monospace'),
      label=(x,y,t,c=ink,s=15)=>txt(x,y,t,c,s,700,'middle'),
      box=(x,y,w,h,c=mist,r=4,b='none',bw=1)=>`<rect x="${x}" y="${y}" width="${w}" height="${h}" fill="${c}" rx="${r}" stroke="${b}" stroke-width="${bw}"/>`,
      circle=(x,y,r,c,b='none',bw=1)=>`<circle cx="${x}" cy="${y}" r="${r}" fill="${c}" stroke="${b}" stroke-width="${bw}"/>`,
      lineTo=(x,y,xx,yy,c=line,w=2)=>`<line x1="${x}" y1="${y}" x2="${xx}" y2="${yy}" stroke="${c}" stroke-width="${w}"/>`,
      tile=(x,y,t,bg=mist,c=navy,w=48,h=32,s=17,b='none')=>box(x-w/2,y-h/2,w,h,bg,4,b,2)+num(x,y+s*.34,t,c,s),
      head=(t,k='')=>txt(20,33,t,navy,20,700)+txt(520,33,k,green,15,700,'end')+box(20,48,500,1,line,0),
      foot=(t,n,c=green)=>box(20,352,500,62,c===orange?peach:c===cobalt?blue:mint)+txt(35,377,t,c,17,700)+txt(35,399,n,navy,16),
      col=(x,y,t)=>txt(x,y,t,ink,15,700),
      plate=(t,s)=>`<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 540 432" role="img"><title>${esc(t)}</title>${box(0,0,540,432,white,0)}${s}</svg>`;
const titleRow=(labels,xs,y=76)=>each(labels.split(' '),(x,k)=>label(xs[k],y,x))
function bankView({r,s,at,mode}){
  let xs=[46,117,191,269,359,461],b=s.before,
      a=head('Live register',r.tag+' bank · '+s.after.length+' occupied')+titleRow('Role In Out Version Word Use',xs,72),
      before=b.after,add=s.kind==='open',drop=s.kind==='close',end=Math.max(s.after.length,b.after.length)
  for(let j=0;j<10;j++){
    const y=96+26*j, birth=(add||drop)&&j===end-1, focus=j===s.i||j===s.j,
      bg=birth?blue:focus?mint:j%2?mist:white,
      t=birth?(add?'Bound':'Closed'):j===s.i?(add||drop?'Left':s.i===s.j||s.kind==='read'?'Target':'Actor'):j===s.j?(add||drop?'Right':'Target'):j===8?'Junction':j===9?'Witness':j===7?'Target':'·'
    a+=box(20,y-17,500,25,bg)+num(46,y,'R'+j,ink,15)+num(117,y,ix(before,j),ink,15,400)+
       num(191,y,ix(s.after,j),birth?cobalt:focus?green:navy,16)+num(269,y,ix(s.versions,j),ink,15)+
       num(359,y,j>=s.after.length?'·':site(s.after[j],s.ph[j]),navy,15)+label(461,y,j>=end?'·':t,focus?green:ink)
  }
  a+=foot('Structural actions  '+s.cost+'    ·    repair  '+s.repairs+'    ·    sign reads  '+s.read,
       s.kind==='silent'?'Authorized update despite a zero live bit.':'Grades and formal words appear separately.')
  let q=head('Comparison after this step','Rank '+rank(s.after))
  for(let i=0;i<10;i++){
    const y=88+i*26
    q+=num(36,y+5,i,ink,14)+num(66+26*i,67,i,ink,14)
    for(let j=0;j<10;j++){
      const v=s.graph[i]?.[j],x=66+26*j,on=v!==undefined,changed=v!==b.graph[i]?.[j]
      q+=box(x-12,y-12,24,24,!on||i===j?white:v?navy:mist,3,changed?orange:line,changed?2:.5)
      if(i!==j&&on)q+=num(x,y+5,v,v?white:ink,15,500)
    }
  }
  let read=s.kind==='read'||s.i===s.j
  q+=txt(344,98,'Step '+at+' / '+r.steps.length,ink,15,700)+txt(344,128,s.label,navy,17,700)
    +txt(344,171,'Incoming pair',ink,15,700)+num(344,199,read?'—':role(s.i)+'  ·  '+role(s.j),navy,18,700,'start')
    +txt(344,234,'Live comparison',ink,15,700)+num(344,262,read?'—':s.hit,green,21,700,'start')
    +box(344,291,17,17,white,2,orange,2)+txt(371,306,'Changed',ink,15)+
    foot(at===2?'Silent pair   ·   3 ⊕ 64 = 67':'Every filled cell uses current grades.',
      at===2?'An ordinary turn would leave 3 unchanged.':'New and closed roles change entire rows.',at===2?orange:green)
  return [a,q,'Step '+at+' / '+r.steps.length+'    ·    '+s.label+'    ·    '+s.after.length+' occupied roles, rank '+rank(s.after)+'. '+(at===r.start+5?scenarios[mode]+'.':'')]
}
function opening({r,at}){
  let a=head('One positive opening',r.tag+' bank'),b=head('The active relation','First seven actions')
  const init=r.entry.after
  const nodes=[[110,112,init[0],'R0'],[260,112,init[1],'R1'],[184,208,3,'R8'],[425,208,64,'R6'],[302,304,67,'R8']]
  a+=lineTo(110,112,260,112,green,4)+lineTo(110,112,184,208)+lineTo(260,112,184,208)+
    lineTo(184,208,425,208,orange,4)+lineTo(184,208,302,304)+lineTo(425,208,302,304)+
    tile(185,112,'1',green,white,34,30)+tile(305,208,'0',orange,white,34,30)
  for(let [x,y,v,t] of nodes)a+=circle(x,y,29,v===67?navy:v===3?mint:mist)+num(x,y+6,v,v===67?white:navy,20)+label(x+([110,184].includes(x)?-51:51),y+5,t)
  a+=foot('Keep R0 and R1. Update their child in place.','The role at R8 first holds 3, then holds 67.',green)
  let xs=[41,105,187,265,363,487]
  b+=titleRow('Step Actor Write Out Relation D',xs)
  r.steps.slice(0,7).forEach((s,j)=>{
    let {k,d}=dependency(s.after),y=106+34*j,m=s.kind==='open'?8:s.j
    b+=box(20,y-19,500,30,at===j+1?blue:j===1?peach:j%2?mist:white)+
      each([j+1,j===0?'0+1':role(s.i),role(m),s.after[m],range(9).filter(i=>k>>i&1).join(' '),d],
           (q,t)=>num(xs[t],y,q,t===5?orange:navy,16))
  })
  b+=foot('D changes once on the supported silent update.','Each relation lists the roles whose grades XOR to 0.',orange)
  return [a,b,'The fifth install turn completes H at rank eight. Positive turns alone would keep the initial dependence bit.']
}
function gateView({r,at,mode}){
  let idx=Math.max(0,Math.min(8,at-r.start-1)),s=r.gate[idx],x=s.before.after[7],row=mask(x,HN),points=range(5).map(i=>[162+114*Math.sin(i*Math.PI*.4),203-114*Math.cos(i*Math.PI*.4)])
  let a=head('Five held axes','Before request '+(idx+1)),b=head('Current target','R7 · '+wordOf(r.h))
  for(let i=0;i<5;i++)for(let j=0;j<i;j++)a+=lineTo(...points[i],...points[j])
  for(let i=0;i<5;i++)if(row[i])a+=lineTo(162,203,...points[i],green,5)
  a+=circle(162,203,30,navy)+num(162,209,x,white,19)
  points.forEach(([x,y],i)=>{
    a+=circle(x,y,25,i===s.l?orange:row[i]?mint:mist,i===s.l?orange:row[i]?green:line,2)+num(x,y+6,names[i],i===s.l?white:navy,19)
  })
  a+=titleRow('Axis Role Grade',[349,416,485],81)+times(5,i=>{let y=115+34*i;return num(349,y,names[i])+num(416,y,role(r.slots[i]))+num(485,y,HN[i])})+
    circle(335,285,5,green)+txt(348,291,'Hit',ink,16)+circle(335,316,5,orange)+txt(348,322,'Requested axis',ink,16)+
    foot('Incoming hit row   ·   '+row.join(''),'Each hit flips the other four bits.',s.hit?green:orange)
  const xs=[40,99,184,265,332,406,481]
  b+=titleRow('Try Axis ABCDE Live Frozen Rail Grade',xs)
  r.gate.forEach((v,j)=>{
    let y=103+29*j,t=mask(v.before.after[7],HN),f=r.bank.graph[v.i][7]
    b+=box(20,y-18,500,26,j===idx?blue:j===4?peach:j%2?mist:white)+num(40,y,j+1)+num(99,y,names[v.l],j===4?orange:navy)+
     times(5,l=>num(159+l*13,y,t[l],v.l===l?orange:ink,16,v.l===l?800:400))+
     num(265,y,v.hit,v.hit?green:orange)+num(332,y,f,f===v.hit?ink:orange)+num(406,y,v.rail,ink,15)+num(481,y,v.after[7],navy)
  })
  let bad=r.gate.filter(v=>v.hit!==r.bank.graph[v.i][7]).length
  b+=foot(bad+' stale read'+(bad===1?'':'s')+' with the pretest table.','Live uses the current version. Frozen uses the installed one.',orange)
  return [a,b,'Gate request '+(idx+1)+' · '+names[s.l]+' on '+x+' gives '+s.after[7]+'. '+(mode?'Shown for the nominal issued schedule.':'Rail '+s.railActor+' acts on '+s.raw+'. Shift '+r.packed.s+' uses dual '+r.packed.d+'.')]
}

function boundary({r,mode}){
  const t=r.gate[4],x=t.before.after[7],e=t.i,alt=t.alternate
  let a=head('Same state after the request','R7 = '+x),b=head('What could distinguish it?','Conditional repair')
  const actions=['R'+e,'—','R'+alt,'copy','X old','R'+e+' × 2']
  a+=titleRow('Scenario Actor Grade Sign Bound',[89,207,298,379,464])
  scenarios.forEach((lab,i)=>{
    let y=106+i*42
    a+=box(20,y-22,500,36,i===mode?blue:i%2?mist:white)+txt(33,y+2,lab,i===mode?cobalt:ink,16,700)+
      num(207,y+2,actions[i],navy,16)+num(298,y+2,x,navy)+num(379,y+2,signed(t.ph[7]),navy)+
      label(464,y+2,i?'reject':'pass',i?orange:green)
  })
  a+=foot('A silent substitute also exists at '+role(alt)+'.','Its grade is '+t.before.after[alt]+'. It has the same zero comparison.',orange)
  const stages=[['Open','Bind this requested actor and target version.'],['Consume','Only their exact dispatch can respond.'],['Return','Record the zero hit in the protected state.'],['Seal','A valid close requires exactly one response.']]
  stages.forEach(([t,n],i)=>{
    let y=85+51*i
    if(i<3)b+=lineTo(43,y,43,y+51,green)
    b+=circle(43,y,14,green)+num(43,y+5,i+1,white,15)+txt(68,y-3,t,green,16,700)+txt(68,y+16,n,navy,16)
  })
  b+=box(21,274,499,57,mist)+txt(34,297,'Without exclusive version and request binding',navy,16,700)+txt(34,318,'any equal copy can also supply a zero.',ink,16)+
    foot('Bound verdict   ·   '+(r.committed?'would accept':'would reject'),
         'This column requires a protected service.',r.committed?green:orange)
  return [a,b,scenarios[mode]+' leaves the same grade and signed value. '+(mode?'Only the hypothetical bound column would refuse this trace.':'The zero response alone cannot verify an attempt.')]
}
function witness({r,fault,iface}){
  let a=head('Which relation sees X?','Terminal invariant test'),b=head('How the sign is read',r.terminal?'Ten roles':'Nine roles')
  const rowA=r.bank.after,rowB=rowA.concat(164),indices=[7,r.slots[0],9]
  let pts=[[98,116,'X',128],[431,116,'A',36],[265,211,'W',164]]
  for(let i=0;i<3;i++){
    let [x,y]=pts[i],[u,v]=pts[(i+1)%3]
    a+=lineTo(x,y,u,v,i===0?green:r.terminal?cobalt:line,3)
  }
  pts.forEach(([x,y,t,m],i)=>{
    let bg=i===2?(r.terminal?cobalt:mist):green
    a+=circle(x,y,34,bg)+num(x,y-4,t,bg===mist?ink:white,17)+num(x,y+17,m,bg===mist?ink:white,16)
  })
  a+=tile(265,116,'hit 1',mint,green,88)+num(265,76,'128 ⊕ 36 ⊕ 164 = 0')
  for(let [k,row] of [rowA,rowB].entries()){
    let y=275+42*k
    a+=box(20,y-20,500,33,iface===row.length?blue:mist)+
       txt(34,y+2,row.length+' roles',navy,16,700)+txt(124,y+2,'Rank '+rank(row),ink,16)+
       txt(214,y+2,'Remove X → '+rank(row.filter((_,i)=>i!==7)),ink,16)+
       txt(378,y+2,k?'X visible':'X invisible',k?green:orange,16,700)
  }
  a+=foot('The ninth role is the opened junction.','The tenth adds a relation containing the target.',cobalt)
  let details=r.terminal?[
    ['Ordered birth','W = XA',site(...r.W)],['Returned target','X′',site(...r.Y)],['Held actor','A',site(...r.A)],
    ['Invariant product','W⁻¹ X′ A',site(...r.rel)]
  ]:[['At entry','X',site(...r.X)],['After return','X′',site(...r.Y)],['Retain entry bit','s(X)',r.X[1]],['Compare','s(X) ⊕ s(X′)',r.rel[1]]]
  details.forEach(([l,t,n],i)=>{
    let y=82+i*48
    b+=box(20,y-21,500,38,i===3?mint:mist)+txt(33,y+3,l,ink,16,700)+num(288,y+3,t,navy,16)+num(458,y+3,n,i===3?green:navy,18)
  })
  b+=txt(31,286,'Order sign',ink,16,700)+txt(221,286,'Fault',ink,16,700)+txt(393,286,'Relative',ink,16,700)+
    num(74,322,signed(r.h.sig),navy,27)+num(160,321,'×',ink,24)+num(237,322,signed(+(fault>0)),fault?orange:green,27)+num(334,321,'=',ink,24)+num(421,322,signed(r.rel[1]),cobalt,27)+
    foot(fault?'One sign reversed at successful use '+fault+'.':'The order and formal read agree.',
         'Streaming check    ·    order '+r.packed.order+' ⊕ defect '+r.packed.defect+' = '+r.rel[1],fault?orange:green)
  return [a,b,(r.terminal?'One closed product read':'Two time-separated reads')+' gives '+(r.rel[1]?'minus':'plus')+'. '+(fault?'The change is visible only in the affected signed channel.':'The input sign section is declared.')]
}
function historyView({r,group}){
  let a=head('All legal histories','Counts only'),b=head('Two cuts at R4','Resident 16')
  let seq=histories.slice().sort((x,y)=>Number(y.unique)-Number(x.unique))
  for(let i=0;i<44;i++){
    let h=seq[i],x=45+44*(i%11),y=88+46*Math.floor(i/11),yes=h.w===r.h.w
    a+=tile(x,y,signed(h.sig),h.sig?peach:mint,h.sig?orange:green,37,35,19,yes?cobalt:h.unique?navy:'none')
  }
  a+=box(25,255,24,19,white,2,navy,2)+txt(59,270,'Distinct first four',ink,15)+box(295,255,24,19,white,2,cobalt,2)+txt(331,270,'Selected',cobalt,15)
  a+=txt(27,318,'16 distinct',navy,16,700)+txt(122,318,'8 +   8 −',ink,16)+txt(258,318,'44 broad',navy,16,700)+txt(358,318,'28 +   16 −',ink,16)
  a+=foot('Exact history   ·   '+(group===16?'4 bits for the 16':'6 bits for the 44'),'The 44 already include the 16. Each tile is one history.')
  b+=titleRow('Cut Grade B(16) B(A) B(B)',[57,164,272,374,469],82)
  r.h.cuts.forEach((x,i)=>{
    let y=118+i*47
    b+=box(20,y-25,500,41,mist)+num(57,y,2+i*4)+num(164,y,r.h.path[2+4*i])+
       num(272,y,x,green,20)+num(374,y,r.h.abcd[2*i],ink)+num(469,y,r.h.abcd[2*i+1],ink)
  })
  let [c,d]=r.h.cuts,n=histories.filter(h=>(h.cuts[0]^h.cuts[1])!==h.sig).length
  b+=num(270,222,c+' ⊕ '+d+' = '+(c^d)+'      order = '+r.h.sig,navy,21)+
    txt(24,266,'Reading 16 at cuts 2 and 6 predicts all 16 signs.',green,16,700)+
    txt(24,295,'Four A/B readings separate those 16 paths.',ink,16)+
    txt(24,324,'Across the 44, the two-read XOR fails '+n+' times.',orange,16,700)+
    foot(r.h.unique?'Distinct first four   ·   exact prediction':'Repeated prefix   ·   no two-read guarantee',
         'Neither grade method detects an unseen sign change.',r.h.unique?green:orange)
  return [a,b,'Successful letters '+r.h.w+' give the four A/B bits '+r.h.abcd.join('')+'. '+(r.h.unique?'The two-read sign theorem applies.':'This word is outside the 16-history promise.')]
}

function priceView({r,fix}){
  let a=head('Structural actions','Same scale · 0 to 30'),b=head('Order of closure',r.tag+' bank')
  let counts=[['9 · central',22,r.rel[1]],['9 · H only',22,6*r.rel[1]],['10 · central',24,r.rel[1]],['10 · H only',24,6*r.rel[1]]]
  counts.forEach(([label,base,extra],i)=>{
    let y=92+48*i,active=base===r.cost&&i%2===fix
    a+=txt(24,y+5,label,active?cobalt:navy,16,active?800:500)+box(133,y-12,330,24,mist,0)+
       box(133,y-12,base*11,24,active?cobalt:green,0)+box(133+base*11,y-12,extra*11,24,orange,0)+num(494,y+5,base+extra)
  })
  a+=times(4,j=>num(133+110*j,274,10*j,ink,15,400))+
     box(26,300,17,17,green,2)+txt(51,315,'Base',ink,15)+box(162,300,17,17,cobalt,2)+txt(187,315,'Selected',ink,15)+box(346,300,17,17,orange,2)+txt(371,315,'Repair',ink,15)+
     foot('7 entry + 8 hits + 7 undo'+(r.terminal?' + 2 for W':''),'Plus one refusal and '+r.read+' signed read'+(r.read===1?'':'s')+' in a faithful run.')
  const desc=[
    ['Relative read',r.terminal?'One W⁻¹ X′ A':'Two sign samples'],
    ['Repair X',!r.repairs?'No sign change':fix===0?'One central change':'Six hits   A B C A B C'],
    ['Close W',r.terminal?'Compare with live XA':'No witness role'],
    ['Restore H','Undo five installation turns'],
    ['Silent inverse','R8 returns from 67 to 3'],
    ['Close R8','Check R0 and R1, then release']]
  desc.forEach(([t,n],i)=>{
    const y=83+45*i
    b+=box(20,y-19,500,36,i===1?peach:mist)+num(45,y+4,i+1,ink,15)+txt(68,y+4,t,i===1?orange:navy,16,700)+txt(229,y+4,n,ink,16)
  })
  b+=foot('Eight original roles and signed values restored.','Any retained reply still needs its own storage.')
  return [a,b,r.cost+' structural actions plus '+r.repairs+' repair action'+(r.repairs===1?'':'s')+' under the declared menu. Signed reads, dispatch, binding and evidence have separate costs.']
}
function proofView({flow}){
  const steps=[
    ['Open','Read both held parents and form 3','Junction','A profile alone has no new address.'],
    ['Shear','Use 64 on the relation support','Silent write','An ordinary turn preserves 3.'],
    ['Install','Five positive actions on bound roles','Custody','Values alone do not identify residents.'],
    ['Request','Include the attempted E miss','Commit','A missing attempt leaves no difference.'],
    ['Sign','Read the terminal or temporal relation','Access','A formal sign is no physical sensor.'],
    ['Return','Repair, close and undo the opening','Receipt','Do not erase a promised response.']]
  let a=head('Data and control path','Ordered program'),b=head('Unresolved obligations','Required interface')
  steps.forEach(([t,d,q,n],j)=>{
    const y=79+46*j
    if(j<5)a+=lineTo(42,y,42,y+46,green)
    a+=box(62,y-19,459,39,j===flow?blue:mist)+circle(42,y,14,j===flow?cobalt:green)+num(42,y+5,j+1,white,15)+
       txt(74,y+5,t,j===flow?cobalt:navy,16,700)+txt(158,y+5,d,ink,15)
    b+=box(20,y-19,500,39,j===flow?peach:mist)+txt(32,y+5,q,orange,15,700)+txt(169,y+5,n,ink,15)
  })
  a+=foot('The caller issues an explicit sequence.','A returned distinction alone does not issue the next turn.')
  b+=foot('A role here is a mathematical register.','No generated grade is silently cast to a named Port.',orange)
  return [a,b,steps[flow][2]+' · '+steps[flow][3]]
}
const panels=[
  ['roles','Bank','Eight live roles, no supplied seed','Follow each occupied register. The matrix is the comparison graph computed from the current grades.',bankView,
   'Role versions count grade writes, including births. The formal sign uses a four-cell chart. Rows R8 and R9 describe the required binding service. The archived language does not turn generated profiles into named ports.'],
  ['opening','Opening','How the silent pair changes the relation','The positive opening makes 3. A supported update with held 64 reaches 67 before the five installation turns.',opening,
   'D is the parity of the number of participating roles plus the number of positive pairs among them. It stays fixed on positive shears. The silent shear is separately authorized in this abstract register contract.'],
  ['gate','Gate','What the current target actually sees','Green spokes connect positive pairs. The table compares each current read with the fixed pretest matrix.',gateView,
   'Rail shows the packed eight-slot target after each request. Grade shows its decoded value. The installed table freezes the initial comparisons after setup. Letter E has grade 100.'],
  ['receipt','Refusal','Can the miss certify its own occurrence?','Compare a genuine E refusal with altered deliveries. The bank values after this stage agree across rows.',boundary,
   'X old uses grade 128 as the stale target, also giving zero. The bound verdict assumes a protected service. A reply bit only helps if it is tied to an exclusive source, the requested versions and exactly one dispatch. If those guarantees are absent, a substitute can imitate the response.'],
  ['words','Witness','Which sign survives the return?','Retain the ordered product of X and A, or pay for two independent signed samples of X.',witness,
   'The extra streaming check compares each actual output Y with its expected signed input product Xg. It accumulates the signs of Y⁻¹ Xg. This requires signed access at every use. A grade trace cannot supply this information.'],
  ['fibre','Histories','Sixteen paths inside a larger fibre','Each tile is one closed history. The blue border tracks the selection. The cuts count only paid hits.',historyView,
   'Four different actors among the first four hits give the 16-history subfamily. Without this promise, the same final grade, counts and refusal position admit 44 histories. Counts supply no probability law.'],
  ['price','Return','The price of returning to eight','Switch between a single local central change and a repair using only the five held axes.',priceView,
   'The totals apply to separated opening, test and reversal. The inverse of the signed silent update is explicitly required. Bars exclude the signed read interface, the attempted refusal, a trusted receipt and any physical routing.'],
  ['map','Map','What must the installation provide?','The left path is an explicitly issued calculation. The right column lists the boundary conditions at each step.',proofView,
   'This viewer is an independent mathematical replay. No diagram grants an extra native word, an autonomous scheduler, a measured physical phase, or source identity.']
]
const order=range(8)
function draw(o){
  const [key,label,title,sub,f,note]=panels[o.key],v=current(o),
        [left,right,summary]=f(v), joined=plate(title+' · left',left)+plate(title+' · right',right)
  return {key,label,title,sub,note,summary,joined,svg:plate(title,left+box(541,0,1,432,line,0)+'<g transform="translate(542 0)">'+right+'</g>').replace('0 0 540 432','0 0 1082 432')}
}
function plates(){return order.map(i=>draw(defaults(i)))}
