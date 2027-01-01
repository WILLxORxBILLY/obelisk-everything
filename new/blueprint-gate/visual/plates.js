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
      plate=(t,s)=>`<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 540 432" role="img"><title>${esc(t)}</title>${box(0,0,540,432,white,0)}${s}</svg>`,
      tagline=r=>`${r.tag} bank · seed ${r.seed}`, coord=n=>'P'+n,
      version=(j,n)=>'P'+j+'·'+n, fmtstep=s=>s.kind+(s.l>=0?' '+names[s.l]:'')
function stateView({r,s,at}){
  const q=s.q,stale=at&&q!==s.staticBit
  let a=head('Nine occupied roles',tagline(r))+
    ['Port','Input','Before','After','Writes','Use'].map((t,k)=>label([47,119,206,290,376,466][k],75,t)).join('')
  for(let j=0;j<9;j++){
    const y=96+29*j,isA=j===s.i,isT=j===s.j,changed=isT&&q,role=isA?'Actor':isT?'Target':'·',color=isA?green:isT?cobalt:ink
    a+=box(21,y-13,497,26,isA?mint:isT?blue:j%2?mist:white)+
        num(47,y+5,coord(j),color,16)+num(119,y+5,r.init[j],ink,16,400)+num(206,y+5,(s.before||s.after)[j],navy,16)+
        num(290,y+5,s.after[j],changed?cobalt:navy,16,changed?800:500)+num(376,y+5,s.version[j],ink,16)+label(466,y+5,role,color)
  }
  a+=at?foot(fmtstep(s)+'   ·   '+version(s.i,s.oldver[s.i])+'  →  '+version(s.j,s.oldver[s.j]),
    q?`${s.before[s.j]} ⊕ ${s.before[s.i]} = ${s.after[s.j]}    ·    write ${version(s.j,s.version[s.j])}`:
    'The live comparison is zero. The target stays at '+s.after[s.j]+'.',q?green:orange):
    foot('Before installation','Eight original residents plus the admitted seed.')
  let b=head('Graph before this step','Rank '+s.rank+' after'),
    g=s.graph||gram(r.init),orig=gram(r.init)
  for(let j=0;j<9;j++){
    const xy=93+j*29
    b+=num(xy,72,j,s.j===j?cobalt:ink,15)+num(62,xy+5,j,s.i===j?green:ink,15)
    for(let k=0;k<9;k++){
      const x=93+k*29,live=g[j][k],chg=live!==orig[j][k],focus=j===s.i&&k===s.j
      b+=box(x-13,xy-13,26,26,focus?orange:j===k?white:live?navy:mist,3)+
        (j===k?'':num(x,xy+5,live,focus||live?white:ink,15,500))+
        (chg?circle(x+9,xy-9,3.5,live||focus?'#ffbf55':orange):'')
    }
  }
  b+=txt(361,101,'Current pair',ink,16,700)+num(360,127,at?coord(s.i)+' → '+coord(s.j):'—',navy,18,600,'start')+
     txt(361,166,'Live bit',green,16,700)+num(491,167,at?q:'—',green,20)+txt(361,202,'Static bit',ink,16,700)+num(491,203,at?s.staticBit:'—',ink,20)+
     circle(366,252,4,orange)+txt(379,258,'Dot means',ink,16)+txt(361,280,'changed since',ink,16)+txt(361,302,'the input table.',ink,16)+
     foot(!at?'Both tables start equal':stale?'The original port lookup is stale':'The two bits agree at this step',
       'Row = actor   ·   column = target   ·   diagonal omitted',stale?orange:green)
  return [a,b,at?`Step ${at} of ${r.steps.length}. ${fmtstep(s)} ${q?'updates':'leaves unchanged'} the resident at P${s.j}. ${s.version.reduce((a,b)=>a+b)} successful writes so far.`:
         'Start at the nine original addresses. The input table has rank eight.']
}
function chartView({r,at}){
  const idx=Math.max(0,Math.min(8,at-r.start-1)),s=r.test[idx], x=s.before[r.target],h=mask(x,r.order),
        points=range(5).map(j=>[169+118*Math.sin(j*2*Math.PI/5),206-114*Math.cos(j*2*Math.PI/5)])
  let a=head('Five installed axes',tagline(r))
  for(let j=0;j<5;j++)for(let k=j+1;k<5;k++)a+=lineTo(...points[j],...points[k],line,2.4)
  for(let j=0;j<5;j++)if(h[j])a+=lineTo(169,206,...points[j],green,4)
  a+=circle(169,206,28,navy)+num(169,212,x,white)
  points.forEach(([xx,yy],j)=>{
    const selected=s.l===j
    a+=circle(xx,yy,26,selected?orange:h[j]?mint:mist,selected?orange:h[j]?green:line,2)+
      num(xx,yy+6,names[j],selected?white:h[j]?green:ink,19)
  })
  a+=label(351,83,'Axis')+label(418,83,'Grade')+label(485,83,'Port')+
     times(5,j=>{let y=113+36*j;return num(351,y,names[j],j===s.l?orange:ink)+num(418,y,r.order[j])+num(485,y,coord(r.slots[j]))})+
     circle(342,282,5,green)+txt(357,288,'Hits target',ink,16)+circle(342,315,5,orange)+txt(357,321,'Requested',ink,16)+
     foot('Target P'+r.target+' before '+names[s.l]+'   ·   '+compareWord(h),'All ten axis pairs hit. The center is the current target.',s.q?green:orange)
  let b=head('Every live comparison','Gate only')+
    ['Try','Axis','ABCDE','Live','Initial¹','After'].map((t,j)=>label([44,104,188,280,363,468][j],75,t)).join('')
  r.test.forEach((v,j)=>{
    const y=96+29*j, bits=mask(v.before[v.j],r.order)
    b+=box(21,y-13,497,26,idx===j?blue:!v.q?peach:j%2?mist:white)+
       num(44,y+5,j+1,ink,16)+num(104,y+5,names[v.l],idx===j?cobalt:navy,16)+
       times(5,l=>num(164+l*12,y+5,bits[l],v.l===l?orange:ink,16,v.l===l?800:400))+
       num(280,y+5,v.q,v.q?green:orange,16)+num(363,y+5,v.staticBit,v.q===v.staticBit?ink:orange,16)+num(468,y+5,v.after[v.j],navy,16)
  })
  b+=foot('¹ Original port pair at the same addresses',
          'After four hits, the row is 01010. Axis E refuses.',orange)
  return [a,b,'Request '+(idx+1)+' of 9. The live actor '+r.order[s.l]+(s.q?' hits ':' misses ')+x+'. The original ports disagree on '+r.test.filter(s=>s.q!==s.staticBit).length+' of the nine comparisons.']
}
function pairView({neg,pos,at,r}){
  const idx=Math.min(9,Math.max(0,at-r.start))
  let a=head('Two histories at P'+r.target,tagline(r))
  let b=head('Count exchanges','Relative to paired squares')
  for(let side of [0,1]){
    let t=side?pos:neg,x=side?392:160
    a+=label(x,73,side?'CBA return':'ABC return',side?green:cobalt)+label(x-55,96,'Axis')+label(x+34,96,'Grade')
    b+=label(x,73,side?'CBA return':'ABC return',side?green:cobalt)+label(x-57,96,'Axis')+label(x+14,96,'New')+label(x+82,96,'Sum')
    a+=num(x-55,118,'in',ink,15)+num(x+34,118,r.base,ink,15)
    b+=num(x-57,118,'in',ink,15)+num(x+82,118,0,ink,15)
    t.test.forEach((s,j)=>{
      const y=135+j*24, diff=neg.path[j+1]!==pos.path[j+1],bg=!s.q?peach:diff?blue:j%2?mist:white,
            focus=j+1===idx,mark=s.q?names[s.l]:'E ×'
      a+=box(x-92,y-11,187,22,bg)+num(x-55,y+5,mark,s.q?ink:orange,15)+num(x+34,y+5,s.after[s.j],diff?cobalt:navy,16)
      b+=box(x-92,y-11,208,22,bg)+num(x-57,y+5,mark,s.q?ink:orange,15)+num(x+14,y+5,s.q?s.delta:'—',s.delta%2?cobalt:ink,16)+num(x+82,y+5,s.inversions,navy,16)
      if(focus&&t===r){a+=box(x-96,y-11,4,22,cobalt);b+=box(x-96,y-11,4,22,cobalt)}
    })
  }
  a+=times(10,j=>num(34,118+j*24,j,ink,15,500))+foot('Same endpoint and successful counts','(2, 2, 2, 2, 0) for both. Two intermediate grades differ.')
  b+=times(10,j=>num(34,118+j*24,j,ink,15,500))+foot('ABC gives '+neg.inversions+' exchanges (−)   ·   CBA gives '+pos.inversions+' (+)',
        'Each earlier larger letter contributes one exchange.',cobalt)
  return [a,b,'Three exchanges of the A, B, C triangle reverse the sign. The refused E is absent from both words.']
}
function restoreView({r,at,s}){
  const n=r.start, selected=at>0&&(at<=n||at>n+9)?Math.min(at,r.steps.length+1-at):0
  let a=head('Installation and inverse',tagline(r))+
    ['Step','Operation','Before','After','Undo','Returns'].map((t,k)=>label([49,141,236,322,407,477][k],76,t)).join('')
  for(let i=0;i<n;i++){
    const y=96+i*25,f=r.steps[i],b=r.steps.at(-1-i)
    a+=box(20,y-12,499,24,i+1===selected?blue:f.kind==='Prepare'?peach:i%2?mist:white)+
       num(49,y+5,i+1,ink,15)+num(141,y+5,coord(f.i)+' → '+coord(f.j),navy,15)+num(236,y+5,f.before[f.j],ink,15)+
       num(322,y+5,f.after[f.j],navy,15)+num(407,y+5,b.step,ink,15)+num(477,y+5,b.after[b.j],green,15)
  }
  a+=foot('Read left down and right up',r.prep?'The last forward row prepares the target for the gate.':'Each inverse uses the same two occupied positions.')
  let b=head('Writes by address','Step '+at+' of '+r.steps.length)
  const full=r.steps.at(-1).version, scale=272/Math.max(...full)
  b+=label(49,77,'Port')+label(132,77,'To this step')+label(400,77,'Total')+label(484,77,'End')
  for(let i=0;i<9;i++){
    const y=98+i*28
    b+=num(49,y+6,coord(i),ink,16)+box(91,y-8,full[i]*scale,16,line,1)+
       box(91,y-8,s.version[i]*scale,16,i===r.target?cobalt:green,1)+
       num(401,y+6,s.version[i]+'/'+full[i],ink,16)+num(482,y+6,r.steps.at(-1).after[i],green,16)
  }
  b+=foot(2*n+' setup and inverse writes + 8 gate writes','One further request tests E. All nine grades return.')
  return [a,b,'Every role returns to its original grade. A successful inverse is another write. The formal sign correction is separate.']
}
function censusView({r}){
  let a=head('Successful writes per route','270 layouts')
  for(let k=0;k<=4;k++)a+=lineTo(102+k*80,87,102+k*80,330,line,1)+num(102+k*80,77,k*10,ink,15)
  a+=col(22,77,'Writes')+label(481,77,'E / U')
  for(let j=0;j<6;j++){
    const w=18+j*2,y=106+j*41,sel=r.writes===w
    a+=num(47,y+8,w,sel?orange:ink,18)+box(102,y-12,stats.classes[0][w]*8,13,green,2)+
       box(102,y+4,stats.classes[1][w]*8,13,cobalt,2)+
       num(483,y+7,stats.classes[0][w]+'/'+stats.classes[1][w],sel?orange:ink,15)
  }
  a+=foot('E above, U below   ·   one count per installation','Each installation has two routes with equal write cost.')
  let b=head('Available targets',tagline(r))+
       ['Port','Grade','Five bits','Weight','Pick'].map((t,i)=>label([55,143,258,375,474][i],78,t)).join('')
  r.outside.forEach((j,i)=>{
    let v=r.held[j], y=107+38*i,here=j===r.target
    b+=box(22,y-17,494,34,here?blue:i%2?mist:white)+num(55,y+5,coord(j),ink)+num(143,y+5,v,navy)+
       num(258,y+5,compareWord(mask(v,r.order)),ink)+num(375,y+5,wt(v),wt(v)===2?green:ink)+num(474,y+5,here?'→':'·',here?cobalt:ink)
  })
  b+=txt(24,265,'Column order',ink,16,700)+num(495,265,r.order.join(' '),ink,16,600,'end')+
    tile(111,307,r.held[r.target],mist,ink,91,44,22)+num(222,313,r.prep?'⊕ 36 →':'→',orange,19)+
    tile(322,307,r.base,mint,green,86,44,22)+num(438,313,'10100',green,18)+
    foot(r.prep?'Preparation required   ·   +2 round trip':'Direct target   ·   no additional address',
         r.prep?'All four outside grades have weight four.':'The selected grade already hits exactly two axes.',r.prep?orange:green)
  return [a,b,'267 direct layouts. Three recorded E layouts need one preparation and its inverse, for seeds 191, 248 and 255.']
}
function shiftView({z}){
  const chosen=shift(z), m=chosen.bits.length===5
  let a=head('Sixteen common shifts','Fixed P7 target')+
     col(25,88,'Which shifts leave the prefix unchanged?')
  for(let i=0;i<16;i++){
    const p=shifted[i],x=80+i%4*126,y=127+58*Math.floor(i/4)
    a+=box(x-55,y-26,112,52,p.read?peach:mint,5,z===p.z?navy:'none',2)+
       num(x,y-3,'z='+p.z,p.read?orange:green,16)+num(x,y+17,p.read?'0····':'11110',ink,15,500)
  }
  a+=foot('Exactly one linear constraint   ·   B(128, z) = 0','Eight shifts pass, including z = 0. A dot means no test.')
  let b=head('Selected shift','z = '+z)+
     ['Axis','True','Shifted','Before','Hit','After'].map((t,k)=>label([48,127,218,314,396,480][k],82,t)).join('')
  chosen.axes.forEach((h,j)=>{
    const y=109+j*39,active=j<chosen.bits.length
    b+=box(20,y-17,499,34,!active?white:chosen.bits[j]?mint:peach)+num(48,y+5,names[j])+
       num(127,y+5,standard[j],ink)+num(218,y+5,h,navy)+num(314,y+5,active?chosen.path[j]:'·',ink)+
       num(396,y+5,active?chosen.bits[j]:'·',!active?ink:chosen.bits[j]?green:orange)+num(480,y+5,active?chosen.path[j+1]:'·')
  })
  b+=num(270,322,'B(128, '+z+') = '+chosen.read,navy,22)+
     foot(z===0?'Original positive control':m?'Changed chart, same hit pattern':'The first hit fails',
       m?'The same prefix does not authenticate the axes.':'The prefix stops here. Later rows were never issued.',z===0?green:orange)
  return [a,b,'For the five requested comparison bits alone, seven distinct nonzero shifts mimic the reference. Other readouts may distinguish them.']
}
function wordView({r,at}){
  const {e,ex,repair,before,after}=signedTrace(r)
  let a=head('Formal word at P'+r.target,tagline(r))+
      ['Axis','Actor','Incoming','Outgoing','Sign'].map((t,i)=>label([48,134,253,377,485][i],77,t)).join('')
  r.test.forEach((s,j)=>{
    let y=100+28*j
    a+=box(20,y-12,500,25,s.step===at?blue:!s.q?peach:j%2?mist:white)+
       num(48,y+5,names[s.l],s.q?ink:orange,16)+num(134,y+5,site(s.before[s.i],s.actorsign),ink,16)+
       num(253,y+5,site(s.before[s.j],s.inSign),navy,16)+num(377,y+5,site(s.after[s.j],s.outSign),navy,16)+
       num(485,y+5,s.outSign,ink,16)
  })
  a+=foot('On a hit, multiply the target by the actor','E selects the identity. J denotes XZ in a single cell.')
  let b=head('Repair before teardown',r.reverse?'CBA return':'ABC return')
  const labels=['Entry','Exit','Corrected'],tt=[before,after,before]
  for(let i=0;i<3;i++){
    const x=103+i*167,y=118
    b+=label(x,81,labels[i])+tile(x,y,tt[i],i===1&&repair?peach:mint,i===1&&repair?orange:green,128,51,23)
    if(i<2)b+=num(x+83,y+6,'→',ink,19)
  }
  b+=num(270,185,'observed = '+e+' ⊕ '+ex+' = '+repair,navy,20)+
     num(270,221,'exchanges = '+r.inversions+' mod 2 = '+r.sign,navy,20)+
     box(20,246,499,91,mist)+txt(36,273,'Signed repair',ink,17,700)+
     num(35,309,after+' × '+(repair?'−':'+')+'IIII = '+before,navy,21,600,'start')+
     foot('All nine initial words return after inverse setup','A physical comparison still needs a bound reference.',orange)
  return [a,b,'The sign comparison drives repair. Exchange parity independently checks the native one-bit predictor.']
}
function proofView({flow}){
  const steps=[
    ['Input','Eight roles plus one admitted seed','Seed provenance','A label can be copied to another source.'],
    ['Program','Fixed address pairs and suffix order','Occurrence','An unissued request has no effect.'],
    ['State','Graph and current profiles evolve together','Version binding','A frozen port lookup can give the wrong bit.'],
    ['Receipt','Successful word, tally and refusal','Order','The tally alone forgets the three swaps.'],
    ['Sign','Compare the two formal word signs','Physical sign','A numerical copy can carry the same sign.'],
    ['Undo','Repair the sign and reverse setup','History','Resetting grades does not erase a saved receipt.']]
  let a=head('Execution dependencies','Scheduled inputs'),b=head('Remaining distinctions','Boundary')
  steps.forEach(([t,d,q,n],j)=>{
    const y=79+46*j
    if(j<5)a+=lineTo(42,y,42,y+46,green)
    a+=box(62,y-19,459,39,j===flow?blue:mist)+circle(42,y,14,j===flow?cobalt:green)+num(42,y+5,j+1,white,15)+
       txt(74,y+5,t,j===flow?cobalt:navy,16,700)+txt(158,y+5,d,ink,15)
    b+=box(20,y-19,500,39,j===flow?peach:mist)+txt(32,y+5,q,orange,15,700)+txt(169,y+5,n,ink,15)
  })
  a+=foot('The native program fixes the order of operations.','A returned distinction alone does not issue the next turn.')
  b+=foot('A formal read does not authenticate its source.','Equal visible data leave an identical substitution possible.',orange)
  return [a,b,steps[flow][2]+' · '+steps[flow][3]]
}
const panels=[
  ['roles','Bank','Nine roles, two comparison tables','Read the active edge of the evolving Graph and compare it with the immutable input pair.',stateView,
   'A label Pj·n means n successful writes at address j. The native program separately binds an output at every attempt, even the E alias. The live bit uses current profiles. The Graph independently applies the same operation to its rows.'],
  ['chart','Axes','Why the fifth axis refuses','Ten gray edges join the five axes. Green spokes show which axes hit the center before the selected request.',chartView,
   'The initial hit pattern is 10100. On each live hit all four other bits flip. After ABCD only B and D still hit. The request to E executes with no grade write, so the next D really can act.'],
  ['pair','Histories','Where the sign enters','Read each return top to bottom. A blue row marks one of the two different intermediate grades.',pairView,
   'The independent check counts inversions of successful actors ordered A through E. The signed words are compared relative to grouped squares under stable representatives. The runs are separately issued. There is no joint physical phase measurement.'],
  ['restore','Undo','Restoration uses the same roles','Pair each setup step with its inverse in reverse order. The middle nine requests return the target grade.',restoreView,
   'The bars count successful grade writes only. Their lengths share a linear scale within the chosen route. Blue marks the gate target, green the other roles, and gray the remaining writes. Comparisons, storage and repair cost extra.'],
  ['census','Seeds','When the target needs preparation','The histogram counts labeled installations by round-trip write cost. The right panel lists all four non-axis slots.',censusView,
   'These costs concern the published paths. In the exceptional layouts grade 1 in slot 0 becomes 37 under 36 and returns by the same turn. A different installation could change the target requirement.'],
  ['shift','Boundary','A refusal does not identify the source','Run the fixed five-request prefix on 128 with the same shift z added to all five axes. Stop at the first miss.',shiftView,
   'This control uses the fixed order 36, 96, 67, 99, 100. It tests only the binary prefix against the chosen target. The grade record, if separately available, can differ. Even full comparisons cannot exclude an identical replacement.'],
  ['signed','Words','Check the formal sign before undo','Compare the entry and exit signs of the target word with the inversion parity of successful letters.',wordView,
   'The native program executes SignedWord multiplication, sign extraction and correction. Its separate predictor uses three probes on current grades. The browser checks both against exchange parity. These operations do not certify the physical origin of a word.'],
  ['map','Map','Which distinction survives each step?','Follow the inputs down the left column. The matching row on the right describes one limit at that step.',proofView,
   'The diagrams are computed from pinned schedules. A successful execution is evidence about the program and its declared model. The installation, occurrence of further acts and access to physical signs require their own justification.']
]
const order=[0,1,2,6,3,4,5,7]
function draw(o){
  const [key,label,title,sub,f,note]=panels[o.key],v=current(o),
        [left,right,summary]=f(v), joined=plate(title+' · left',left)+plate(title+' · right',right)
  return {key,label,title,sub,note,summary,joined,svg:plate(title,left+box(541,0,1,432,line,0)+'<g transform="translate(542 0)">'+right+'</g>').replace('0 0 540 432','0 0 1082 432')}
}
function plates(){return order.map(i=>draw(defaults(i)))}
