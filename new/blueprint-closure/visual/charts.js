const navy='#112e42', teal='#006760', brick='#a13717', blue='#2654ac', ink='#415969', line='#c9d7da', cloud='#eef3f4', ice='#e5edfe', sea='#d8f3e9', rose='#ffebdf', white='#fff';
const esc=t=>String(t).replaceAll('&','&amp;').replaceAll('<','&lt;').replaceAll('>','&gt;');
const T=(x,y,t,c=navy,size=17,w=500,a='start',font='Arial,sans-serif')=>
`<text x="${x}" y="${y}" fill="${c}" font-size="${size}" font-family="${font}" font-weight="${w}" text-anchor="${a}">${esc(t)}</text>`,
M=(x,y,t,c=navy,s=17,w=600,a='middle')=>T(x,y,t,c,s,w,a,'DejaVu Sans Mono,monospace'),
R=(x,y,w,h,c=cloud,rad=5,stroke='none')=>`<rect x="${x}" y="${y}" width="${w}" height="${h}" rx="${rad}" fill="${c}" stroke="${stroke}"/>`,
path=(d,c=ink,w=1.7)=>`<path d="${d}" fill="none" stroke="${c}" stroke-width="${w}" stroke-linecap="round"/>`,
array=(n,f)=>Array.from({length:n},(_,i)=>f(i)).join(''),
tile=(x,y,t,bg=cloud,c=navy,w=44,h=36,s=17)=>R(x-w/2,y-h/2,w,h,bg)+M(x,y+s*.34,t,c,s),
heading=(t,n='')=>T(22,32,t,navy,20,700)+T(494,32,n,teal,15,700,'end')+R(22,48,472,1,line,0),
caption=(t,u,col=teal)=>R(20,319,476,64,col===teal?sea:col===brick?rose:ice)+T(34,345,t,col,17,700)+T(34,369,u,navy,16),
key=(x,y,t,c=ink)=>T(x,y,t,c,15,700,'middle');
function matrix(o){
  const {k,uv,vu}=classes(o), mixed=k==='Mixed', grade=k==='Graded';
  let a=heading('Cross comparisons','M ∈ {0,1}²ˣ²')+
  array(4,i=>{const r=i>>1,c=i&1,b=bit(o.m,i)
    return tile(100+83*c,141+76*r,b,b?navy:cloud,b?white:ink,76,69,29)})+
  array(2,i=>M(100+83*i,93,glyph(bit(o.signs,i+2))+names[i+2],ink,20)+M(40,147+76*i,glyph(bit(o.signs,i))+names[i],ink,20))+
  key(142,289,'M in row order')+M(375,86,digits(o.m),navy,20)+
  array(16,i=>{const x=266+56*(i%4),y=103+39*(i>>2),b=i===o.m
    return R(x-2,y-2,53,37,b?navy:white)+R(x,y,49,33,i===0?sea:i===15?ice:rose,3)+
     array(4,j=>R(x+10+16*(j%2),y+4+14*(j>>1),13,11,bit(i,j)?navy:white,2,line))})+key(375,289,'16 patterns')+
  caption(mixed?'Mixed · 14 patterns':grade?'Graded · all four entries are 1':'Silent · all four entries are 0',
  mixed?'Conjugation already sees the two orders.':grade?'The signs of all four terms reverse.':'The signs of all four terms agree.',mixed?brick:grade?blue:teal)
  const b=heading('Expansion in a common order','2 × coefficient')+
    key(75,84,'Grade')+key(202,84,'UV')+key(305,84,'VU')+key(429,84,'Factor')+
    array(4,i=>{let y=119+i*52,s=uv[i]!==vu[i]
      return M(76,y+6,basis[i],ink,19)+tile(202,y,glyph(uv[i])+'1',cloud,navy,84,40,19)+
      tile(305,y,glyph(vu[i])+'1',s?rose:sea,s?brick:teal,84,40,19)+
      M(429,y+7,glyph(+s)+'1',s?brick:teal,19)})+
    caption(mixed?'No common scalar':grade?'UV = −VU':'UV = VU',mixed?'Distinct grades keep the four terms separate.':'Full conjugation forgets a common scalar.',mixed?brick:grade?blue:teal)
  return [a,b,k+' case. '+(mixed?'An order test needs the public action. A single phase bit cannot repair this difference.':grade?'One full signed action has two literal lifts here. Reading their relative sign physically remains conditional.':'These words agree literally. Two distinct sides alone do not produce an order sign.')]
}
function words(o){
  const s=lease(o)
  const a=heading('Prefix calculation',o.c?'Graded':'Silent')+['A','B'].map((label,i)=>{
    let y=92+i*130,w=i?o.b:o.a;
    return T(24,y,label,ink,17,700)+T(24,y+39,'VU',ink,16)+T(24,y+78,'z',ink,17,700)+
    array(8,j=>{const h=walk(w,o.c)[j],x=86+54*j
      return h?tile(x,y-5,h.l,h.l==='U'?ice:sea,h.l==='U'?blue:teal)+
      M(x,y+34,h.cost,h.cost?brick:ink)+tile(x,y+70,h.z,h.z?rose:cloud,h.z?brick:navy,44,30):R(x-22,y-6,44,2,line)})
  }).join('')+caption('VU marks a sign change on appending U.','The row z accumulates its sign exponent mod 2.',blue)
  let b=heading('What survives?','Normal order U then V')+key(217,83,'A')+key(401,83,'B')
  const eq=s.eq, fail=s.eq&&s.d
  ;['Local bits','Joint effect','Literal lift','Phase bit'].forEach((name,i)=>{
    const y=115+54*i;
    b+=T(22,y+6,name,ink,17,600)+[s.a,s.b].map((h,j)=>
       tile(218+181*j,y,[pair(h.p),normal(h.p),literal(h),h.z][i],
          i===0?cloud:i>=2&&fail?rose:i>=1&&!eq?ice:sea,i===0?ink:i>=2&&fail?brick:i>=1&&!eq?blue:teal,142,41,19)).join('')
  })
  b+=caption(!eq?'Public actions differ':fail?'Equal action, opposite lifts':'Equal action and equal lifts',!eq?'The action separates this pair already.':fail?'Independent local records lose the order sign.':'No extra sign separates this pair.',!eq?blue:fail?brick:teal)
  return [a,b,(o.c?'Graded bank · 8 literal states above 4 full actions.':'Silent bank · 4 literal states and 4 full actions.')+' Separate banks supply only the two local parity bits. Neither output authenticates a physical contact.']
}
function epoch(o){
  const {eq,d,actual,possible,before,after,fixed}=lease(o)
  const a=heading('Parity by orientation epoch','U then V')+
    key(205,81,'First')+key(391,81,'Second')+
    ['Word A','Word B','Mismatch'].map((name,i)=>{
      const y=120+i*72,w=i?o.b:o.a
      return T(22,y,name,ink,17,600)+[pref(w,o),post(w,o)].map((val,j)=>{
        let p=i===2?[before,after][j]:val;
        return tile(204+189*j,y,pair(p),i===2?(p?rose:sea):cloud,i===2?(p?brick:teal):navy,155,40,20)+
          (i===2?'':M(204+189*j,y+40,(j?w.slice(o.cut):w.slice(0,o.cut))||'∅',ink,16,500))
      }).join('')
    }).join('')+path('M298 68 V296',line,2)+
    caption(eq?'Signed actions agree':'Signed actions differ',eq?'Stable sign exponent z(A) ⊕ z(B) = '+d:'The scalar comparison requires equal actions.',eq?teal:brick)
  let b=heading('Possible renewals','δ = two sign flips')+['δ','δ · Δ','Order sign','Admitted'].map((t,i)=>key(69+i*126,83,t)).join('')+
    possible.map(({h,z,valid},i)=>{let y=117+i*53,bg=!valid?cloud:h===o.flip?ice:white,c=!valid?ink:h===o.flip?blue:navy
       return R(21,y-21,474,44,bg)+[pair(i),pop(i&after)%2,eq?glyph(z)+'1':'—',valid?'yes':'no'].map((t,j)=>M(69+126*j,y+7,t,c,19)).join('')}).join('')+
    caption(!eq?'Outside the phase test':fixed?'Determinate · '+glyph(actual)+'1':'Refuse · two signs remain possible',
      eq?'Δ = '+pair(after)+' is the second-epoch mismatch.':'First distinguish the public actions.',fixed?teal:brick)
  return [a,b,!eq?'Change the words so that their U and V parities agree.':fixed?'The admitted renewals give one relative sign. This is an algebraic prediction. No anchor or physical interference is inferred.':'A stable action need not fix the new orientation. The blue row is the hidden choice. A correct sign service must withhold a single answer.']
}
function source(o){
  const h=history(o), left=heading('Five requests after capture',o.live?'Fresh check':'Sealed')+
    array(5,i=>M(177+73*i,82,i+1,ink,15))+
    ['Resident','New visit','Tap','Reply','Uses left'].map((t,i)=>{let y=115+43*i
      return T(22,y+5,t,ink,17,600)+h.map((r,j)=>{
        const bad=i===0?!r.original:i===2?r.tap===0:i===3?!r.ok:false;
        return tile(177+73*j,y,[r.source,+r.requested,r.tap===null?'—':r.tap,r.ans,r.k][i],
          bad?rose:i===3?sea:cloud,bad?brick:i===3?teal:navy,67,36,16)
      }).join('')
    }).join('')+caption('Reply records authorization and tap checks.','A halt persists even if the original returns.',blue)
  let h0=h.filter(r=>r.ok).length,n=h.filter(r=>r.requested).length,
    n0=h.filter(r=>r.ok&&!r.original).length,miss=h.findIndex(r=>!r.ok)
  let right=heading('What the observer can infer','A is original')+
   ['Permitted replies','New visit attempts','Replies with B or no actor','First refusal'].map((t,i)=>{let y=96+i*52
     return T(22,y,t,ink,17,600)+tile(427,y-6,[h0,n,n0,miss<0?'—':miss+1][i],i===2&&n0?rose:cloud,i===2&&n0?brick:ink,112,38)
   }).join('')+T(22,293,o.live?'Assumed grant with a mandatory tap.':'All answers derive from the original snapshot.',navy,16)+
   caption(!o.live?'No new source evidence':n0?'A moved tap can pass':'A local test has limited scope',
   !o.live?'A cached answer can outlast physical presence.':n0?'Moving both sides preserves the observed hit.':'No local test rules out joint replacement.',!o.live?blue:n0?brick:teal)
  return [left,right,'This is a countermodel with an explicit request stream. “B” is an indistinguishable replacement. A missed fixed tap ends a fresh lease. The static native programs still pay for every issued instruction.']
}
const fmt=n=>n.toLocaleString('en-US')
function cost(o){
  const {key:metric,rows,values}=prices(o),mx=Math.max(...values,1)
  const a=heading('Four calls per program','Rank '+o.r)+T(23,77,'Measured '+metric,ink,16,600)+
    values.map((n,i)=>{let y=100+i*38,c=i===2?teal:i===0?ink:blue
       return T(22,y+6,modeLabels[i],c,17,600)+R(112,y-10,266,18,cloud,3)+
          (n?R(112,y-10,266*n/mx,18,c,3):'')+M(492,y+6,fmt(n),c,17,600,'end')
    }).join('')+caption('Bar lengths share a zero baseline.','Counts refer to different observation contracts.',blue)
  const b=heading('Evidence ledger','One rank at a time')+
    ['Captures','Sites','Turns','Assign.'].map((k,i)=>key(160+92*i,83,k)).join('')+
    rows.map((r,i)=>{let y=110+i*37
       return R(19,y-17,477,34,i===2?sea:cloud)+T(27,y+5,modeLabels[i],i===2?teal:ink,16,600)+
        [r.captures,r.sites,r.turns,r.assignments].map((n,j)=>M(160+92*j,y+6,fmt(n),navy,16)).join('')
    }).join('')+caption('Site visits count forward capture only.','Turns include reversal. No phase reader is billed.')
  return [a,b,'These prices buy a native record. A physical relative-sign test is unavailable at every listed price. The separate program declines all joint sign claims.']
}
const chartNames=['Adjacent','Retained','Repaired','Silent','E8 roots']
function bridge(o){
 const {P,Q,l,k,r,b,loop,pairs}=origin(o),v=pairs[o.chart],
 a=heading(o.dimension===8?'Origin · rank eight':'Control · rank six','P = '+P+'   ·   Q = '+Q)+
 loop.map((x,i)=>tile(55+i*100,116,x,i===4?sea:ice,i===4?teal:blue,63,46,21)+
 (i<4?path('M'+(90+100*i)+' 116 h29 m-6 -5 l6 5 l-6 5',ink)+M(105+i*100,87,x^loop[i+1],ink,15):'')).join('')+
 T(27,183,'In either retained order',ink,16,700)+
 M(27,217,'T(P, 7) = '+l+'   ·   T(39, Q) = '+k,navy,18,600,'start')+
 M(27,250,'r = T('+l+', '+k+') = '+r,navy,18,600,'start')+
 M(27,283,'b = 39 ⊕ '+loop[2]+' = '+b+'   ·   T(b, r) = '+(r^b),navy,18,600,'start')+
 caption('A second choice keeps both actors.','r ⊕ 32 = '+(r^32)+' and T('+b+', '+(r^32)+') = '+(r^b^32)+'.',teal),
 right=heading('Cross comparisons','M in row order')+['Choice','Parents','Rank','M'].map((n,i)=>key([70,216,346,435][i],82,n)).join('')+
 pairs.map(({m,values,rank},i)=>{let y=115+43*i,active=i===o.chart
   return R(14,y-21,490,39,active?navy:cloud)+T(23,y+5,chartNames[i],active?white:ink,15,700)+
     M(211,y+6,values.slice(0,2).join(',')+' | '+values.slice(2).join(','),active?white:navy,15)+
     M(346,y+6,rank,active?white:ink)+tile(439,y,digits(m),m===15?ice:m?rose:sea,m===15?blue:m?brick:teal,88,31)
 }).join('')+caption('Actors '+v.actors.join(' and ')+' · '+(v.rank!==4?'dependent':v.m===15?'graded':v.m===0?'silent':'mixed'),
 v.rank!==4?'Repeated parents violate independence.':'The four independent grades pass both pair tests.',v.rank!==4||v.m&&v.m!==15?brick:teal)
 return [a,right,'The same 32 and '+b+' actors admit both 1111 and 0000. Generated profiles supply no new named ports.'+(o.dimension===8?' The E8 row tests separate silent roots.':'')]
}
const steps=[
 ['Installed originals','Local deltas and endpoint taps','Premise','A fixed tap cannot certify itself.'],
 ['Cross chart','Independence and all four cross comparisons','Check','Mixed matrices already change the public action.'],
 ['Word order','Local parities and graded inversion sign','Derive','Reordering is exact only on a constant chart.'],
 ['Renewal','Admitted changes annihilate the mismatch','Test','A mismatch can require new joint evidence.'],
 ['Physical reference','Common signed routes and recombination','Missing','Arithmetic does not enact the two routes.'],
 ['Occurrence','Actual subsequent contact and time','Missing','No comparison issues its own next encounter.']]
function map(o){
  const half=right=>heading(right?'What a lease can certify':'From source to record',right?'Boundary':'Calculation')+
   array(3,i=>{
     const j=i+3*right, [h,l,k]=steps[j], y=65+i*86, active=o.proof===j, c=j>=4?brick:j===0?blue:teal
     return (i===0||right?'':path('M52 '+(y-15)+' v13 m-5 -6 l5 6 l5 -6',ink))+
     R(20,y,475,70,active?navy:j>=4?rose:j===0?ice:sea)+
     T(35,y+26,(j+1)+'   '+h,active?white:c,18,700)+T(479,y+26,k,active?white:c,15,700,'end')+
     T(35,y+53,l,active?white:navy,16)
   })+
   (right?caption('5 and 6 need independent justification.','A successful record does not entail either.',brick):
     caption('3 feeds the renewal test at 4.','The test is conditional on a stable signed action.',blue))
  return [half(0),half(1),steps[o.proof][0]+' · '+steps[o.proof][3]]
}
const draw=[bridge,matrix,words,epoch,source,cost,map],
keys=['bridge','matrix','words','renewal','source','price','proof'],
tabs=['Origin','Cross chart','Word bank','Renewal','Source','Prices','Proof map'],
titles=['Same actors, different contact laws','When does order change only a sign?', 'Which distinction survives two banks?', 'Can a signed record cross a renewal?', 'Can the same receipt name a different source?', 'What does reuse actually buy?', 'What remains outside the calculation?'],
subs=[
'Follow the original rank-eight cycle or the rank-six control. Reverse the retained pair and reconstruct the next one.',
'Each pair anticommutes internally. Compare the four terms after writing both products in the same order.',
'Compose the two words from left to right. Every U moves past the current V parity. Repeated equal letters cancel.',
'Cut both words after the same index. The two contact orientations can change independently across this cut.',
'The visible record omits the true identity. Compare a cached value with a new visit after an intervention.',
'The price ledger separates the cost of native capture, action and restoration from the missing physical interface.',
'Read 1 through 4 as a conditional calculation. Steps 5 and 6 describe independent demands on an installation.'],
notes=[
'The labels above each step are actor profiles. T(a, v) applies the turn by a to v. A pair produces its difference only after its comparison passes. All rows pass both internal comparisons. The adjacent row repeats 39. Rank is the binary span dimension.',
'The four grades are independent and the ambient center is scalar. Each normalized parent sum uses the factor 1/√2. Flipping parent signs changes coefficients in both products together. Nothing here establishes physical access to the four parents.',
'The joint effect denotes conjugation by its displayed representative. Only 0000 and 1111 admit this normal form. A shared physical order test would need controlled branches and recombination. For equal actions, one relative sector would cancel. Neither route is supplied here.',
'The second-epoch sign offset is δ · Δ over the binary field. Independent reorientations cancel exactly when Δ is 00. For Δ = 11, a single joint parity suffices. This illustration uses supplied epoch labels and hypothetical evidence. It cannot measure those signs.',
'An equal-valued replacement that carries the monitor along can preserve every reply. A copy misses a fixed tap when checked. An explicit check after a missed opportunity finds no hit. The true source row is external ground truth unavailable to the receiver.',
'Each UVUV program uses four additional tagged turns and inverses except Replay, which uses sealed copies. Silent changes the generated chart. Fresh and Renew expose unknown orientations. Authorization and naming still need an issuer.',
'The dependencies describe distinct proof obligations. The presence of an action or a sign label does not construct a reference, guarantee further progress or assign a probability to an outcome.']
function svg(body,t,w=516,h=400){
 return `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ${w} ${h}" width="${w}" height="${h}" role="img" aria-label="${esc(t)}"><title>${esc(t)}</title>${R(0,0,w,h,white,0)}${body}</svg>`
}
function all(){
  return draw.map((fn,i)=>{
    const [a,b,headline]=fn(state())
    return {key:keys[i], title:titles[i], sub:subs[i], note:notes[i], headline,
      svg:svg(a+R(523,12,1,380,line)+`<g transform="translate(532 0)">${b}</g>`,titles[i],1048)}
  })
}
