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
  let read=['read','repair','start'].includes(s.kind)||s.i===s.j
  q+=txt(344,98,'Step '+at+' / '+r.steps.length,ink,15,700)+txt(344,128,s.label,navy,17,700)
    +txt(344,171,'Incoming pair',ink,15,700)+num(344,199,read?'—':role(s.i)+'  ·  '+role(s.j),navy,18,700,'start')
    +txt(344,234,'Live comparison',ink,15,700)+num(344,262,read?'—':s.hit,green,21,700,'start')
    +box(344,291,17,17,white,2,orange,2)+txt(371,306,'Changed',ink,15)+
    foot(at===2?"Silent pair   ·   3 ⊕ 64 = 67":"Every filled cell uses current grades.",at===2?"Actual mutation requires the supported write.":"Version counts grade writes in this display.")
  return [a,q,s.label+" · "+s.after.length+" occupied roles. All current comparisons have rank eight."]
}

const gradeText=n=>n.grade+' / '+n.code,
      field=(x,y,k,v,c=green)=>label(x,y,k)+num(x,y+30,v,c,19),
      card=(x,y,w,h,t,v,color=green,bg=mint)=>box(x,y,w,h,bg,6)+txt(x+14,y+24,t,color,15,700)+txt(x+14,y+52,v,navy,19,700)
function transfer({r,focus:f}){
  const x=f.before,n=findNode(f.after[7],f.code),p=findNode(x.after[7],x.code),rev=f.back,
        miss=!f.hit,mode=rev?'Pop':'Forward',c=miss?orange:green
  let a=head('One occupied pair',mode+'  ·  '+names[f.l]),
      b=head(rev?'Derive the prior actor':'Advance the record','Accepted event')
  a+=card(20,68,235,74,'Actor '+names[f.l]+'   /   '+role(f.i),x.after[f.i]+'   '+site(x.after[f.i],x.ph[f.i]))
    +card(270,68,250,74,'Recipient X   /   R7',x.after[7]+'   '+site(x.after[7],x.ph[7]),cobalt,blue)
    +lineTo(136,142,213,200,green,2)+lineTo(398,142,326,200,cobalt,2)
    +tile(270,200,'B = '+f.hit+'   '+(miss?'refuse':'apply'),miss?peach:mint,c,217,47)
    +lineTo(270,224,270,263,c,2)
    +card(89,263,362,70,'Returned X   /   R7',f.after[7]+'   '+site(f.after[7],f.ph[7]),cobalt,blue)
    +foot('Held W    '+site(f.after[9],f.ph[9])+'    ·    grade 164','Check the ordered fork against the same A and X.')
  b+=titleRow(['Input','Output'].join(' '),[291,449])
  let rows=[['Grade',p.grade,n.grade],['Packed code',p.code,n.code],['Residual q',p.q,n.q],['Index j',p.j,n.j],['Fibre size',p.size,n.size]]
  rows.forEach(([l,u,v],k)=>{
    let y=109+k*36
    b+=box(20,y-22,500,32,k===1?blue:(k%2?white:mist))+txt(32,y,l,ink,16,600)+num(291,y,u,ink)+num(449,y,v,k===1?cobalt:navy)
  })
  b+=box(22,273,496,57,navy)+txt(38,308,(rev?'Recovered':'Supplied')+' letter   '+names[f.l],white,17,600)+txt(504,308,'Guard   '+f.hit,white,17,600,'end')
    +foot(miss?'Grade fixed. The code must change.':'A positive comparison changes the grade.',rev?'The inverse uses the current grade and packed code.':'The accepted edge and payload use the same pair.',c)
  return [a,b,mode+' '+names[f.l]+'   ·   '+gradeText(p)+' → '+gradeText(n)+'   (grade / code). '+(miss?'A genuine refusal is a distinct event.':'The operator and code advance together.')]
}
function inverseView({n}){
  const q=Q[n.q],pred=incoming(n.grade,n.code),edges=Object.values(q.prev).sort((a,b)=>a.offset-b.offset)
  let a=head('Current grade and code','No incoming label'),
      b=head('Incoming intervals','q'+n.q+'   ·   '+n.size+' possible')
  a+=card(20,68,237,75,'Current grade',n.grade,cobalt,blue)+card(269,68,251,75,'Packed code',n.code)
  a+=field(81,184,'Class','q'+n.q)+field(253,184,'Local class',n.local)+field(438,184,'Index j',n.j)
  a+=lineTo(20,243,520,243)+col(30,279,'Recovered prefix')+num(30,317,path(n)||'∅',navy,23,600,'start')
  a+=foot('Choose any valid (grade, code) above.','Step back repeatedly to recover the actual letters.')
  let scale=474/n.size
  for(let [k,e] of edges.entries()){
    let selected=pred.edge===e,y=79+45*k,color=selected?green:ink
    b+=box(20,y-19,500,36,selected?mint:mist)+tile(45,y,names[e.a],selected?green:ink,white,34,26,15)+num(151,y+6,'from q'+e.src,color,16)
      +num(311,y+6,'['+e.offset+', '+(e.offset+e.len)+')',color,16)+num(462,y+6,e.len+' paths',color,15)
    b+=box(33+scale*e.offset,238,scale*e.len-2,31,selected?green:line,2)
  }
  if(pred){
    let u=pred.source,e=pred.edge
    b+=num(33,298,0,ink,15)+num(507,298,n.size,ink,15)
      +tile(33+scale*(n.j+.5),217,n.j,peach,orange,38,28)+lineTo(33+scale*(n.j+.5),230,33+scale*(n.j+.5),274,orange,3)
      +num(269,328,'j′ = '+n.j+' − '+e.offset+' = '+u.j,navy,18)
      +foot('Recover '+names[e.a]+'   ·   previous '+gradeText(u),'One interval contains j. Subtract its lower endpoint.')
  }else b+=txt(270,201,'Root reached',green,28,700,'middle')+foot('There is no earlier event.','No out-of-range code is treated as the root.')
  return [a,b,pred?'At '+gradeText(n)+', pop '+names[pred.edge.a]+' and recover '+gradeText(pred.source)+'.':'Initial state. There is no reverse label.']
}
function widthView({n,expanded}){
  if(expanded)return hiddenView()
  let a=head('Classes and prefixes','Across cuts'),b=head('All 231 live indices','By grade')
  a+=titleRow('Cut Classes Prefixes',[40,391,475])
  level.forEach((l,i)=>{
    let cnt=new Set(l.map(x=>x.q)).size,y=94+25*i
    a+=num(40,y+7,i,ink,15)+box(64,y-9,l.length*6.6,17,blue,0)+box(64,y-9,cnt*6.6,17,green,0)+num(391,y+7,cnt,green,16)+num(475,y+7,l.length,cobalt,16)
  })
  a+=foot('85 classes    ·    116 labelled edges','The full tree has 231 prefixes and 230 edges.')
  b+=titleRow('Grade Codes',[50,489])
  codes.forEach((l,i)=>{
    let y=94+25*i
    b+=num(50,y+7,l[0].grade,ink,15)+num(489,y+7,l.length,green,16)
    for(let j=0;j<59;j++){
      const p=l[j],focus=p&&p.id===n.id
      b+=box(86+j*6.2,y-10,5.5,18,p?p.q===n.q?green:blue:mist,0)
      if(focus)b+=box(86+j*6.2,y-12,5.5,22,orange,0)
    }
  })
  b+=foot('Selected '+gradeText(n)+'   ·   green is q'+n.q,'Six bits cover the peak of 59 above grade 128.')
  return [a,b,'Four local-class bits plus five index bits would overcharge by three bits. Grade and code together distinguish every prefix.']
}
function refusal({r,attack}){
  let h=r.gate[4],x=h.after[7],d=h.before.code,f=h.code,
      a=head('Same unsigned response','E on '+x),b=head('Which event commits?','Trusted service'),
      details=[['The bound pair compares silently.','One pending call becomes consumed.'],['No E delivery occurred.','The suffix has no authorization.'],['One commit already consumed E.','The repeated demand must be rejected.'],['A detached path supplies the zero.','The occupied pair did not serve it.'],['The offered word and grade match.','The commissioned owner differs.'],['Every exposed field matches.','This defeats the source premise.']]
  a+=titleRow('Offer Grade Sign Code Service',[84,204,276,355,460])
  trials.forEach((name,i)=>{
    let y=112+i*39,yes=i===0||i===2||i===5
    a+=box(20,y-23,500,34,i===attack?peach:i%2?white:mist)+txt(34,y,name,navy,15,600)+num(204,y,x)+num(276,y,signed(h.ph[7]))+num(355,y,yes?f:d)+label(460,y,['Commit','Wait','Reject 2nd','Reject','Reject','Fooled'][i],i===0?green:orange)
  })
  a+=foot('The grade and sign remain unchanged.','A duplicate leaves the first accepted code intact.',orange)
  b+=card(20,68,237,75,'Pending code',d,cobalt,blue)+card(270,68,250,75,'Committed code',f)
  b+=txt(26,190,trials[attack],navy,26,700)+txt(26,232,details[attack][0],ink,18)+txt(26,262,details[attack][1],ink,18)
    +num(270,318,'B(100, '+x+') = 0',orange,21)
    +foot('Require an exclusive handoff.','A zero answer alone cannot identify who returned it.')
  return [a,b,trials[attack]+'   ·   '+details[attack].join(' ')]
}

function witness({r,fault}){
  const {X,A,W,Y,R,p,time,rel,tx,w}=r
  let a=head('One fork, two comparisons',r.tag+' bank'),b=head('Two independent errors','p = '+p)
  a+=lineTo(120,126,350,126,cobalt,2)+lineTo(120,126,232,230,green,2)+lineTo(120,310,232,230,green,2)+lineTo(232,230,397,230,green,2)
  const node=(x,y,title,word,color)=>box(x-65,y-35,130,68,color===orange?peach:color===green?mint:blue)
    +label(x,y-10,title,color,15)+num(x,y+16,site(...word),navy,18)
  a+=node(117,108,'X  ·  128',X,cobalt)+node(117,299,'A  ·  36',A,green)
    +node(230,214,'W  ·  164',W,green)+node(427,108,'Returned X',Y,tx?orange:cobalt)
    +node(427,214,'Held W',R,w?orange:green)
    +num(386,302,'W⁻¹ X′ A = '+signed(rel)+'1',navy,18)
    +foot('Calibrated X change   '+time+'    ·    relation   '+rel,'A reference must be held apart from the moving X.')
  b+=titleRow('X– W– Temporal Relative',[76,167,285,435])
  for(let i=0;i<4;i++){
    let t=i&1,s=i>>1,y=116+i*43
    b+=box(20,y-24,500,38,i===fault?mint:mist)+num(76,y,t,t?orange:ink)+num(167,y,s,s?orange:ink)
      +num(285,y,p^t)+num(435,y,p^t^s)
  }
  b+=num(270,284,'X– = p ⊕ temporal = '+tx,cobalt,18)+num(270,319,'W– = temporal ⊕ relative = '+w,green,18)
    +foot('Before rollback, correct '+(tx&&w?'both signs':tx?'X only':w?'W only':'neither sign')+'.','Restore the faithful terminal X, including its order sign.')
  return [a,b,'Formal minus bit '+p+'. '+faultNames[fault]+' gives temporal '+time+' and relative '+rel+'. A single relative test cannot locate the error.']
}
function ledger({r}){
  let a=head('Working chronology','Action counts'),b=head('Record and readout','Distinct units'),
      jobs=[['J open + silent + five turns',7],['W birth',1],['Forward hits',8],['Recovered inverse hits',8],['W close',1],['Return J and discharge',7]]
  jobs.forEach(([t,n],i)=>{
    const y=86+i*43
    a+=txt(27,y,t,navy,16,600)+box(255,y-15,212,17,mist,2)+box(255,y-15,26.5*n,17,i<3?green:cobalt,2)+num(499,y,n)
  })
  a+=foot('32 structural actions   +   '+(r.tx+r.w)+' sign corrections','Also handle the refusal once in each direction.')
  const items=[['Occupants','Eight roots, J and W'],['Code','Six bits above the live grade'],['Early X','One calibrated bit'],['Return','Late X and one relation sign'],['Inverse','Actor recovered from current code'],['Audit','Separate copies for replay only']]
  items.forEach(([t,n],i)=>{
    let y=83+i*44
    b+=box(20,y-21,500,35,i%2?white:mist)+txt(32,y,t,green,16,700)+txt(160,y,n,ink,16)
  })
  b+=foot('Keep outputs outside the restored bank.','Joint faults can require 103 classes above one bank.')
  return [a,b,'The eight original words and grades return exactly. A separately retained answer or transcript must still be accounted for.']
}
function proofView({r,at}){
  let steps=[
    ['Open J','produce and ordered enact','Attach','Retain the two actual parents.'],
    ['3 → 67','other with 64, signed product','Write','Ordinary turn would stutter.'],
    ['Install','Five positive turns, then XA','Fork','Hold the true child and early X.'],
    ['Transfer','compare, turn, enact, index','Commit','Act on this pair once, even on zero.'],
    ['Return','Read relation and X, repair','Reference','Use a stable sign convention.'],
    ['Undo','Decode actor, invert, discharge','Custody','Hand back the restored roles.']]
  let flow=at<=1?0:at===2?1:at<=9?2:at<=18?3:at<=21?4:5
  let a=head('Calculation','Dictionary path'),b=head('Operational obligations','Trusted host')
  steps.forEach(([t,d,q,n],j)=>{
    const y=79+46*j
    if(j<5)a+=lineTo(42,y,42,y+46,green)
    a+=box(62,y-19,459,39,j===flow?blue:mist)+circle(42,y,14,j===flow?cobalt:green)+num(42,y+5,j+1,white,15)+
       txt(74,y+5,t,j===flow?cobalt:navy,16,700)+txt(166,y+5,d,ink,15)
    b+=box(20,y-19,500,39,j===flow?peach:mist)+txt(32,y+5,q,orange,15,700)+txt(161,y+5,n,ink,15)
  })
  a+=foot('One declared caller supplies forward letters.','The inverse recovers every letter from the live state.')
  b+=foot('No physical activation follows from a grade.','These obligations are separate from the dictionary.',orange)
  return [a,b,steps[flow][2]+' · '+steps[flow][3]]
}
const panels=[
 ['transfer','Transfer','One event, two kinds of change','Compare the signed target and the continuation record at each transfer. The fifth request is a genuine miss.',transfer,
  'A positive pair writes its product. A refusal changes only the continuation. Rollback derives the actor from the packed state. This mathematical execution assumes the host owns the actual endpoints.'],
 ['bank','Bank','Eight original residents, restored','Inspect every ordered role, signed representative and live comparison from the opening through discharge.',bankView,
  'Version here counts grade writes and births. Sign repair is shown separately. The silent shear requires a bound write. Display frames include fault and measurement windows and supply no clock to the controller.'],
 ['index','Inverse','Recover a letter without a tape','Select a packed state and inspect the interval that identifies the predecessor and its actor.',inverseView,
  'Each incoming edge owns exactly as many positions as its source has prefixes. A half-open interval includes its left endpoint. No previous actor, cutoff or history is supplied to this decoder.'],
 ['width','Capacity','Where the six bits go','Green bars count continuation classes. Blue extents count actual prefixes, including the empty one. The right grid groups the same prefixes by grade.',widthView,
  'Each of the 44 complete words is recoverable. The 59-state peak includes intermediate routes through grade 128. Joint faults allows unknown initial X with independent late X and W flips, and requires restoring that sign. Counts use no weighting or free clock.'],
 ['refusal','Refusal','The receipt needs an owner','Compare alternative deliveries around E. Each can leave the same grade and sign. Service verdicts depend on exclusive endpoint custody.',refusal,
  'A duplicate here means resubmitting E after it has committed once. Full forgery represents a source outside the trusted interface with all visible evidence copied. A stable witness alone cannot detect the substitution.'],
 ['witness','Witness','Two reads locate two independent faults','Flip X or W after the last transfer. Their relative sign has only two outcomes. The earlier X sample and the returned X sign separate the four cases.',witness,
  'Minus flags mark an independently injected central sign change. The fault window is after the genuine fork. The early sample, actor A and calibrated late observation must remain trusted.'],
 ['ledger','Resources','What crosses the return boundary?','Count successful actions, refused transfers, sign correction, working memory and observed bits separately.',ledger,
  'The 32 structural actions are for a full forward and inverse traversal. This includes eight additional inverse hits compared with direct central repair after a closed word. The six-bit route code plus the calibrated sample cover the 103 cases in the joint fault example. Custody, control and audit remain separate.'],
 ['map','Map','From calculated values to occupied effects','The left path follows the declared calculation. The right identifies the host obligations at each connection.',proofView,
  'The viewer runs independent arithmetic on the compiler table. It does not establish the origin of a real contact. A profile cannot be silently converted into an occupied port.']
]
const order=range(8)
function draw(o){
  const [key,label,title,sub,f,note]=panels[o.key],v=current(o),
        [left,right,summary]=f(v), joined=plate(title+' · left',left)+plate(title+' · right',right)
  return {key,label,title,sub,note,summary,joined,svg:plate(title,left+box(541,0,1,432,line,0)+'<g transform="translate(542 0)">'+right+'</g>').replace('0 0 540 432','0 0 1082 432')}
}
function plates(){return order.map(i=>draw(defaults(i)))}

function hiddenView(){
  let a=head('One identical signed bank','No cut supplied'),
      b=head('Supplementary states','Unknown initial X')
  for(let [i,[l,total]] of [['15 unfinished, including the empty prefix',15],['44 terminal words with initial sign +',44],['44 terminal words with initial sign −',44]].entries()){
    let y=88+i*90
    a+=txt(22,y,l,navy,17,600)
    for(let j=0;j<total;j++)a+=box(23+j%22*22,y+11+20*Math.floor(j/22),18,17,[orange,green,cobalt][i],2)
  }
  a+=foot('15 + 44 + 44 = 103   ·   seven bits required','Each rectangle has a different prefix or restoration.')
  b+=col(27,87,'At completion let u be the initial sign bit of X.')
  b+=num(270,136,'X flip = u ⊕ p',green,20)+num(270,174,'W flip = u',green,20)
  b+=txt(27,217,'Each terminal now looks like the positive start.',ink,17)+txt(27,247,'Neither final sign gives the initial orientation.',ink,17)
  b+=box(20,273,500,56,navy)+txt(270,307,'6 packed bits  +  1 calibrated sample',white,19,700,'middle')
  b+=foot('A flip of the baseline X also flips its child.','Require both actual prefix and correct initial signs.')
  return [a,b,'With no independent stage, revision or transcript, 103 obligations share an identical signed bank. Seven supplementary bits attain the bit bound.']
}
