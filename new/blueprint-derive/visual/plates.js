// All drawings share a 508 x 412 canvas, checked in Chromium.
const ink='#132f42',teal='#00645c',amber='#9d3c0d',gray='#445f70',
 green='#d4eee7',peach='#ffead8',light='#ecf1f3',border='#ccdadd',paper='#fff',blue='#144f7e'
const face='Arial,sans-serif',mono='monospace'
const esc=x=>String(x).replaceAll('&','&amp;').replaceAll('<','&lt;').replaceAll('>','&gt;')
const rect=(x,y,width,height,fill=light,rx=6)=>tag('rect',{x,y,width,height,fill,rx})
const tag=(name,attrs,t)=>'<'+name+' '+Object.entries(attrs).map(([k,v])=>k+'="'+v+'"').join(' ')+(t==null?'/>' : '>'+t+'</'+name+'>')
const text=(x,y,t,b=16,fill=ink,w=400,k='start',f=face)=>tag('text',{x,y,fill,'font-family':f,'font-size':b,'text-anchor':k,'font-weight':w},esc(t))
const center=(x,y,t,b=16,c=ink,w=400,f=face)=>text(x,y,t,b,c,w,'middle',f)
const label=(x,y,t)=>text(x,y,t,14,gray,700)
const line=(x1,y1,x2,y2,stroke=border,w=1)=>tag('line',{x1,y1,x2,y2,stroke,'stroke-width':w})
const map=(s,f)=>s.map(f).join('')
const inset=(t,u,c=teal,b=green)=>rect(18,337,472,60,b)+text(31,361,t,16,c,700)+text(31,383,u,15,ink)
const panel=(title,body)=>tag('svg',{xmlns:'http://www.w3.org/2000/svg',viewBox:'0 0 508 412',role:'img'},'<title>'+esc(title)+'</title>'+rect(0,0,508,412,paper)+text(19,34,title,21,ink,700)+line(18,49,490,49)+body)
const route=(h,x,y,n=36,chosen=511)=>map(nums(9),k=>rect(x+k*n,y,n-3,34,bit(chosen,k)?h[k]==='E'?peach:green:light,4)+center(x+k*n+(n-3)/2,y+23,h[k]||'·',19,bit(chosen,k)?h[k]==='E'?amber:teal:gray,700,mono))
const dist=(l,r)=>l!==r?peach:light
const lamp=(l,r)=>l!==r?amber:ink
const frame=(name,title,sub,first,second,cap,note)=>({name,title,sub,first,second,cap,note})
function collisions(o){
 const {left:a,right:b}=o,s=separate(a,b)
 const pair=[a,b]
 let left=label(20,74,'Prefix positions')+map(nums(9),k=>center(155+k*36,74,k,14,gray))
 for(const [n,i] of pair.entries()){
  const y=90+n*122
  left+=text(20,y+24,'Row '+i,17,ink,700)+route(R[i].h,139,y)+
     map([['Visible',view(i)],['Admits',labels(i)],['State q',R[i].q],['Rank c',R[i].c]],([nm,t],k)=>label(20+k*122,y+57,nm)+text(20+k*122,y+82,t,18,k===2?teal:ink,700,mono))
 }
 left+=inset('Grade alone hides '+pairs.length+' pairs.',s===null?'The chosen pair has the same forward responses.':'Here, the pair needs different forward responses.',s===null?teal:amber,s===null?green:peach)
 let right=map(['Read after','Row '+a,'Row '+b],(v,k)=>label(20+k*151,73,v))
 if(s!==null){
  let x=a,y=b
  for(let i=0;i<=s.length;i++){
   if(i){const k=alphabet.indexOf(s[i-1]);x=step(x,k);y=step(y,k)}
   const v=view(x),w=view(y),p=106+i*34
   right+=rect(18,p-22,472,31,dist(v,w),4)+text(27,p,s.slice(0,i)||'ε',17,ink,700,'start',mono)
      +text(171,p,v,16,lamp(v,w),700,'start',mono)+text(322,p,w,16,lamp(v,w),700,'start',mono)
  }
  right+=inset('Shortest separation   '+(s||'ε')+'   ·   horizon '+s.length,
   s.length?'Every shorter suffix gives the same observation.':'The two visible outputs already differ.',amber,peach)
 }else{
  let x=a,y=b,stop=0
  while(stop<9){
   const v=x<=0?'root':alphabet[R[x].last],w=y<=0?'root':alphabet[R[y].last],p=104+stop*27
   right+=rect(18,p-20,472,25,dist(v,w),4)+text(27,p,'Pop '+(stop+1),16,ink,700)+text(171,p,v,16,lamp(v,w),700)+text(322,p,w,16,lamp(v,w),700)
   if(v!==w)break
   x=R[x].parent;y=R[y].parent;stop++
  }
  right+=inset('No separating forward suffix','Rollback distinguishes these two histories at pop '+(stop+1)+'.')
 }
 return frame('collision','Which future exposes a hidden difference?',
  'Read two prefixes at the same grade. Seek a common sequence of offers that leaves different answers.',
  panel('What survives observation',left),panel(s===null?'The first different inverse label':'A shortest distinguishing suffix',right),
  s===null?'The forward controller may merge this pair. An inverse that emits the actual calls must separate it.':
    'Compare '+word(a)+' with '+word(b)+'. The first difference appears after '+s.length+' further offers.',
  'The visible record is grade plus a sign at completion. A dot is an empty position. A denial ends that probe. The empty suffix is ε.')
}
function repair(o){
 const m=o.probe,t=requirements[o.target],bad=t.all.filter(z=>!(z.m&m)),count=wt(m),n=bad.length
 const ex=n?bad[0]:t.all.find(z=>wt(z.m&m)===1)
 const i=ex.i,j=ex.j
 let left=label(20,74,'Position')+map(nums(9),k=>center(151+k*38,74,k,14,gray))
 left+=text(20,114,'Read',17,ink,700)+map(nums(9),k=>rect(134+k*38,91,34,34,bit(m,k)?teal:light,4)+center(151+k*38,114,bit(m,k)?'✓':'·',19,bit(m,k)?paper:ink,700))
 for(let [k,r] of [i,j].entries()){
  let y=142+54*k
  left+=text(20,y+24,'Row '+r,17,ink,700)+route(R[r].h,134,y,38,m)
 }
 left+=label(20,264,'Grade')+label(132,264,['Required q','Required prefix','Legal class'][o.target])+label(317,264,'Unresolved pairs')
    +text(20,296,R[i].g,22,ink,700)+text(132,296,[i,j].map(z=>[R[z].q,z,legalID[z]][o.target]).join(' ≠ '),21,ink,700)+text(317,296,n,22,n?amber:teal,700)
 left+=inset(n?'Collision survives the retained positions':'A necessary distinction',
  n?'Its history differences occur outside the retained reads.':'Removing position '+nums(9).find(k=>bit(m&ex.m,k))+' loses the indicated distinction.',n?amber:teal,n?peach:green)
 let right=label(21,76,'Positions aside from the forced E slot at 4')
 const edges=t.prime.filter(k=>wt(k)===2),hot=edges.filter(k=>!(m&k))
 for(const [a,k] of free.entries()){
  const x=70+29*a
  right+=center(x,102,k,15,bit(m,k)?teal:amber,700)+center(38,125+a*28,k,15,bit(m,k)?teal:amber,700)
  for(const [b,r] of free.entries()){
   if(b<=a)continue
   const z=(1<<r)|(1<<k),edge=edges.includes(z),fail=hot.includes(z)
   right+=rect(58+b*29,106+a*28,25,25,edge?fail?amber:teal:light,3)+center(70+b*29,124+a*28,edge?fail?'×':'✓':'·',16,edge?paper:gray,700)
  }
 }
 right+=rect(307,107,183,55,bit(m,4)?green:peach)+text(320,130,'E slot 4',16,ink,700)+text(320,151,bit(m,4)?'Retained':'Missing',15,bit(m,4)?teal:amber,700)
 for(const [k,[c,v]] of [[teal,edges.length-hot.length+' covered'],[amber,hot.length+' missed'],[light,(28-edges.length)+' nonedges']].entries()){
  right+=rect(308,179+k*32,19,19,c,3)+text(337,194+k*32,v,16,ink)
 }
 right+=text(307,304,'9 positions · 512 masks',16,gray,700)
 right+=inset('Minimum '+t.best+' probes   ·   '+t.opts.length+' optimal masks',o.target===2?'Keep slot 4 and cover the ten edges with four positions.':'Drop one nonedge pair. Every triple contains an edge.')
 return frame('repair','Which historical readings can be discarded?',
   'Retain the grade and any subset of the nine labelled positions. Each probe returns a letter or an empty reading.',
   panel(n?'A surviving collision':'A needed distinction',left),panel('The '+t.prime.length+' minimal collision masks',right),
   count+' probes selected. '+(n?n+' conflicting pairs remain.':count===t.best?'This selection attains the minimum.':'Every required distinction survives.'),
   'Each marked edge requires at least one endpoint. The singleton {4} is mandatory. The minimal difference sets agree for forward prediction and rollback. This tariff counts position probes.')
}
function closure(o){
 if(o.slots)return composition(o)
 const k=o.horizon, sizes=W.map(counts),s=W[k],chosen=splitAt(k)
 const peak=Math.max(...G.map(g=>counts(byG[g].map(i=>s[i]))))
 let left=label(22,78,'Distinct classes by suffix horizon')
 for(const [h,v] of sizes.entries()){
  const x=38+h*65,y=268-v*1.92
  left+=rect(x,y,41,268-y,k===h?teal:'#bedcd7',3)+center(x+20,y-8,v,16,k===h?teal:ink,700)+center(x+20,294,h,16,k===h?teal:gray,700)
 }
 left+=line(23,269,485,269)+center(256,319,'Further offers',15,gray)
 left+=inset('Horizon '+k+'   ·   '+twins(s)+' pairs still together',
    'Strip grade   '+counts(thin[k])+' classes    ·    legality alone   '+counts(legal[k]))
 let right=label(20,76,'Grade')+map(nums(W.length),h=>center(130+h*54,76,h,15,h===k?teal:ink,700))
 for(const [a,g] of G.entries()){
  const y=86+a*24
  right+=text(21,y+17,g,15,ink,700,'start',mono)
  for(const [h,v] of W.entries()){
   const size=counts(byG[g].map(i=>v[i]))
   right+=rect(105+h*54,y,50,22,k===h?teal:size===15?peach:size>=8?'#cce8e2':light,3)+center(130+h*54,y+16,size,15,k===h?paper:ink,700)
  }
 }
 right+=inset('Witness   '+chosen.map(word).join('  /  '),k?'This pair agrees through horizon '+(k-1)+' and splits at '+k+'.':'The terminal read separates this pair immediately.')
 return frame('closure','When does a repair survive composition?',
  'At each round, split rows that disagree on the previous round’s class after at least one common offer.',
  panel('Refine until the partition is stable',left),panel('Classes above each visible grade',right),
  'Horizon '+k+' has '+sizes[k]+' classes. '+(k===W.length-1?'One more refinement produces no split.':'The next round finds '+(sizes[k+1]-sizes[k])+' additional classes.'),
  'The grid counts classes per grade. The chart starts from grade and completion sign. Starting from completion sign alone gives the same final 85. Legality alone gives 60. The observable rejection sink is excluded.')
}


const slices=nums(counts(legalID)).map(q=>ix.filter(i=>legalID[i]===q))
const both=slices.filter(s=>counts(s.map(parity))===2)
const toggles=(i,a)=>R[i].h.split('').filter(x=>x!=='E'&&alphabet.indexOf(x)>a).length%2
function phases(o){
 const i=o.sign,h=R[i].h,q=legalID[i],s=slices[q],u=parity(i)
 let left=label(21,79,'Selected history')+route(h,145,59,38)
 left+=text(21,129,'Legal class '+q+'   ·   grade '+R[i].g+'   ·   inversion bit '+u,18,ink,700)
 for(let t=0;t<2;t++){
  const group=s.filter(z=>parity(z)===t),v=group[0],y=153+t*88,color=t===u?teal:gray
  left+=rect(18,y,472,74,t===u?green:light)+text(32,y+29,'Parity '+t,17,color,700)+text(32,y+55,group.length+(group.length===1?' prefix':' prefixes'),15,gray)+
   text(209,y+29,v===undefined?'empty':'q = '+R[v].q,17,color,700)+text(209,y+55,v===undefined?'No attained case':'Example   '+word(v),15,ink,400,'start',mono)
 }
 left+=inset('Legal classes   '+slices.length+'    ·    split   '+both.length+'    ·    signed   '+states.length,'Each legal class contains one or two signed classes.')
 const next=R[i].next
 let right=map(['Offer','Admit','Flip','Bit after','Next q'],(t,k)=>label(27+95*k,77,t))
 for(let a of A){
  const z=next[a],ok=z>=0,y=90+a*46,t=toggles(i,a)
  right+=rect(18,y,472,40,ok?a===4?peach:green:light)+map([alphabet[a],ok?a===4?'miss':'hit':'no',ok?t:'·',ok?u^t:'·',ok?R[z].q:'·'],(v,k)=>text(28+95*k,y+26,v,17,ok?a===4?amber:teal:gray,700))
 }
 right+=inset(R[i].p===null?'Append one paid letter':'The terminal sign bit is '+R[i].p,
  R[i].p===null?'Toggle for each larger paid letter already seen. E adds zero.':'The inversion bit gives the terminal answer here.')
 return frame('phase','One parity bit refines the legal futures',
  'Group histories by future legality alone. Split a group only where both inversion parities occur.',
  panel('A possible split at the selected prefix',left),panel('Carry the bit across a request',right),
  'Exactly 25 of the 60 legal classes need both parities. The other 35 have one attainable parity.',
  'A, B, C and D are the paid letters. Every distinct pair anticommutes in the installed chart. Each occurs twice on completion. The parity formula is checked on every prefix and permitted edge.')
}
function inverse(o){
 if(o.circuit)return circuit(o)
 const [g,c]=o.live,{q,j,e}=decode(g,c),p=pop(g,c),i=rowid(g,c),items=byGrade(g)
 let left=label(22,77,'Grade')+label(128,77,'Code')+label(235,77,'Class q')+label(347,77,'Local index j')
 left+=map([g,c,q.q,j],(v,k)=>text([22,128,235,347][k],113,v,29,k===1?amber:teal,700,'start',mono))
 left+=label(22,150,'Each cell is a code at grade '+g+'   ·   grouped by class')
 const n=byG[g].length
 left+=map(nums(n),v=>{
   const cl=decode(g,v).q,color=c===v?amber:cl===q?teal:items.indexOf(cl)%2===0?light:'#d5e1e8'
   const x=22+31*(v%15),y=165+32*Math.floor(v/15)
   return rect(x,y,28,29,color,4)+center(x+14,y+20,v,14,cl===q?paper:ink,700)
 })
 left+=text(22,318,'Class starts at '+q.base+'   ·   '+c+' − '+q.base+' = '+j,17,ink,700)
 left+=inset('Decoded prefix   '+word(i),'Next offers   '+labels(i)+'     ·     current display   '+view(i))
 let right=map(['Call','Prior q','Width','Interval'],(t,k)=>label([30,130,240,350][k],77,t))
 if(e){
  right+=map(q.pred,(edge,n)=>{
   const y=94+n*43
   return rect(18,y,472,38,edge===e?green:light)+map([alphabet[edge.a],edge.src,edge.n,'['+edge.off+', '+(edge.off+edge.n)+')'],(v,k)=>text([30,130,240,350][k],y+25,v,17,edge===e?teal:ink,700,'start',mono))
  })
  right+=text(22,254,'Recovered '+alphabet[e.a]+'   ·   prior local index '+j+' − '+e.off+' = '+(j-e.off),17,teal,700)
  right+=text(22,288,'Previous grade '+p[0]+' and code '+p[1],19,ink,700)
  right+=text(22,316,'Before this call   '+word(rowid(...p)),16,gray)
 }else right+=text(22,156,'Root only',26,teal,700)+text(22,199,'No incoming edge exists. Pop must be denied.',17)
 right+=inset('Last request   '+o.event,'The service receives no reverse call label.')
 return frame('inverse','Which letter arrived last?',
  'Only current grade and code enter the inverse. Partition each class into incoming intervals with the widths of their source classes.',
  panel('Decode the stored integer',left),panel('Find the unique incoming interval',right),
  p?'Pop recovers '+alphabet[e.a]+' and returns grade '+p[0]+', code '+p[1]+'.':'At the root no previous actor exists.',
  'Try E from ABCD. The negative comparison leaves grade 228 unchanged while the code advances. Repeating E is denied. The displayed prefix is recovered for inspection and never supplied to pop.')
}
function agency(o){
 const i=o.open,m=menu(i),r=R[i],g=r.g
 let left=text(21,83,'Prefix   '+word(i)+'    ·    grade '+g,18,ink,700)
 left+=map(['Call','Actor','Guard','Admit','After'],(t,k)=>label(30+k*92,117,t))
 for(const a of A){
  const y=128+a*39,b=guard(g,a),z=r.next[a],ok=z>=0
  left+=rect(18,y,472,35,ok?b?green:peach:light)+map([alphabet[a],H[a],b,ok?b?'hit':'miss':'no',ok?R[z].g:'·'],(v,k)=>text(31+k*92,y+23,v,17,ok?b?teal:amber:gray,700,'start',mono))
 }
 left+=inset(m.length+(m.length===1?' permitted offer   ·   ':' permitted offers   ·   ')+labels(i),m.length>1?'Several different calls can continue this exact record.':m.length?'A next call, if made, must be '+labels(i)+'.':'No further forward call is admitted.')
 let right=label(21,78,'Same starting record in every world')
 for(const [k,a] of [-1,...m].entries()){
  const y=93+58*k,v=a<0?i:r.next[a]
  right+=rect(18,y,472,52,a<0?light:green)+text(31,y+32,a<0?'Stop':'Offer '+alphabet[a],17,a<0?gray:teal,700)
   +text(152,y+32,'→',20,gray)+text(207,y+32,word(v),17,ink,700,'start',mono)
   +text(360,y+32,'q = '+R[v].q,17,ink,700)
 }
 right+=inset('Continuation has to be requested.', 'The algebra gives no firing rule for an available edge.',amber,peach)
 return frame('choice','A legal continuation can remain unissued',
  'Compare a world with no further calls to worlds where a permitted call is offered. Every world starts at the selected prefix.',
  panel('Comparison and admission',left),panel('Alternative external histories',right),
  roles[1][0]+' prefixes have one permitted next letter, '+(roles[2][0]+roles[3][0])+' have several, and '+roles[0][0]+' are terminal.',
  'Stop here means that no further request arrives. It adds no letter to the admitted language. The guard is computed from the supplied pairing and the derived actor grades. Quotas and the E position constrain admission.')
}
function capacity(o){
 const i=o.fault,u=o.u,[x,w]=faults(i,u),p=R[i].p,c=pack(i,u)
 const numbers=prices[0]
 let left=map(['Grade','Forward','Undo','Late faults'],(v,k)=>label([21,106,223,340][k],75,v))
 for(const [k,g] of G.entries()){
  const y=86+k*24
  left+=text(21,y+17,g,15,ink,700,'start',mono)
  for(let a of [0,1,2]){
   const z=prices[k][a],v=105+117*a
   left+=rect(v,y,z,21,g===g0?peach:green,2)+text(v+5,y+16,z,15,g===g0?amber:ink,700)
  }
 }
 left+=inset('Peak states   '+numbers.join('   /   '),'Fixed bits   '+numbers.map(n=>Math.ceil(Math.log2(n))).join('   /   ')+'    ·    beyond the declared payload')
 let right=text(23,82,'Word   '+word(i)+'    ·    entry sign '+u,17,ink,700,'start',mono)
 right+=text(23,116,'Clean return parity   '+p,16,teal,700)
 right+=map(['Sign','Clean','Flip','Read'],(v,k)=>label(25+k*120,153,v))
 for(let a of [0,1]){
  const y=164+47*a,t=a?w:x
  right+=rect(18,y,472,42,a?light:green)+map([a?'WA⁻¹':'X',t,t,0],(v,k)=>text(26+120*k,y+27,v,18,ink,700))
 }
 right+=text(22,285,'Same two readings for all 88 terminal demands.',17,ink,700)
 right+=text(22,313,'Protected code   '+c+'    ·    base rank '+R[i].c,17,teal,700)
 right+=inset('15 unfinished + 44 × 2 terminal = 103','Different histories or entry signs require different returns.')
 return frame('capacity','When 103 alternatives share one signed bank',
  'Select a complete word and its initial target sign. Independent late flips can make every terminal demand look like the same unfinished bank.',
  panel('Required states by grade',left),panel('Two observations can both be zero',right),
  'At grade 128, six bits beyond the grade suffice for undo. Independent late errors with unknown orientation require seven protected bits beyond the signed bank.',
  'A and W are the retained partner and ordered child. Access to the intact baseline precedes both disturbances. Bit 6 carries the deferred sign on completion. The 103 values need not be consecutive. No external stage flag is available.')
}
const render=[collisions,repair,closure,phases,inverse,agency,capacity]
const tabs=['Collision','Repair','Closure','Parity','Inverse','Choice','Memory']
function chapters(){return render.map((f,i)=>f(defaults(i)))}


function installation(o){
 const {roster:t,timing:r,layout:n,mode:d}=o,seq=install(t),chosen=inst.layouts[n],adapt=access(n,true),tests=d?adapt:access(n)
 let left=label(20,72,'Slot')+map(nums(9),i=>center(84+45*i,72,i,15,gray,700))
 for(const [j,{v}] of seq.entries()){
  const y=84+30*j
  left+=text(22,y+19,j===0?t:j===1?'J':j===2?'+':'T'+(j-2),15,j===r?teal:gray,700)
  const prev=seq[j-1]?.v??v
  for(const [i,x] of v.entries()){
   const hit=prev[i]!==x
   left+=rect(63+i*45,y,42,26,hit?j===r?amber:peach:j===r?teal:light,3)+center(84+i*45,y+18,x,15,j===r?paper:hit?amber:ink,700)
  }
 }
 left+=inset(seq[r].f,'Final A–E addresses   '+inst.paths[t].slots.join('   ·   ')+'     /     X at 7')
 let right=label(21,80,'Actor')+map(A,a=>center(151+73*a,80,alphabet[a],16,gray,700))
 right+=text(22,116,'Layout '+n,16,ink,700)+map(chosen,(h,k)=>rect(118+k*73,92,67,35,n===layout?green:peach)+center(151+k*73,116,h,17,n===layout?teal:amber,700))
 right+=map(['Probe','Profile','Result','Survivors'],(x,k)=>label([22,132,230,335][k],155,x))
 right+=map(tests,({a,p,z,ids},k)=>{
  const y=168+k*32
  return rect(18,y,472,29,ids.length===1?green:light,4)+
    map([alphabet[a],p,z,ids.length],(x,j)=>text([32,137,235,341][j],y+20,x,16,ink,700))+
    map(nums(12),v=>rect(365+v*10,y+8,7,13,ids.includes(v)?teal:border,1))
 })
 right+=inset((n===layout?'Installed layout':'Counterfactual layout')+'   ·   '+tests.length+' comparisons',
    n===layout?'The declared calibration identifies this layout.':'This alternative leaves the installed trace at left intact.',n===layout?teal:amber,n===layout?green:peach)
 return frame('installation','From eight occupied roots to five actor grades',
  'The two rosters admit two common stocks and twelve ordered layouts under the installation contract. Calibration supplies the missing choice.',
  panel('Installed path   ·   roster '+t,left),panel(d?'Adaptive calibration':'Fixed calibration',right),
  'Five fixed probes suffice. Four fixed single-actor probes separate at most ten layouts. Four adaptive probes suffice in the worst case.',
  'Orange marks a write. The silent XOR write is authorized separately. The calibration panel can test an alternative layout. The rest of this atlas uses the supplied calibration and the derived installation.')
}
render.push(installation)
tabs.push('Install')
function orderedChapters(){return order.map(i=>render[i](defaults(i)))}


function composition(o){
 const f=alphabet[o.f],g=alphabet[o.g],l=R[o.context].h,r=alphabet[o.r]||''
 const a=slots(l,f,r),b=slots(l,g,r)
 let left=label(20,80,'Left input')+label(202,80,'Fragment')+label(355,80,'Right input')
 for(const [y,v] of [f,g].entries()){
   const p=92+49*y
   left+=map([l||'ε',v,r||'ε'],(z,k)=>rect(18+160*k,p,151,40,k===1?green:light)+center(93+160*k,p+26,z,17,ink,700,mono))
 }
 for(let k=0;k<3;k++){
   const p=198+43*k,x=view(a[k]),y=view(b[k])
   left+=rect(19,p,471,37,dist(x,y))+text(26,p+24,['After left','After factor','After right'][k],16,gray,700)+
     text(183,p+24,x,16,lamp(x,y),700,'start',mono)+text(343,p+24,y,16,lamp(x,y),700,'start',mono)
 }
 const end=a[2]===-1||b[2]===-1
 left+=inset('After the right input   ·   '+(view(a[2])===view(b[2])?'same display':'distinct displays'),
  end?'A denied factor leads to the absorbing denial result.':'Both continuations reach real prefixes.',view(a[2])===view(b[2])?teal:amber,view(a[2])===view(b[2])?green:peach)
 let right=label(21,80,'Record')+label(194,80,'Right only')+label(327,80,'Both slots')
 for(const [j,d] of laws.entries()){
   const y=97+51*j
   right+=rect(19,y,471,43,j===1?green:light)+text(30,y+28,['Legal futures','Signed futures','Exact history'][j],16,ink,700)+
     text(210,y+28,d.starts,19,ink,700)+text(338,y+28,counts(d.cols),19,teal,700)
 }
 right+=text(22,278,'Start each fragment at the empty prefix',16,gray,700)
 right+=text(22,311,f+' → '+view(readPrefix(f))+'      /      '+g+' → '+view(readPrefix(g)),17,ink,700,'start',mono)
 right+=inset('820 distinct factors plus an impossible factor','Each count in this table includes the denial outcome.')
 return frame('composition','Why a factor needs both contexts',
  'Reusing a fragment inside arbitrary legal continuations requires its action on every reachable starting class. Try B and D between A and B.',
  panel('Compose the same outer inputs',left),panel('Classes for interchangeable factors',right),
  'B and D both fail at the root. Prefixing A and appending B admits ABB and denies ADB. A record of the result from the root cannot support this substitution.',
  'This factor service observes the resulting state or denial. It carries no rejection timing. Two factors are interchangeable precisely when their induced transformations agree on all reachable classes.')
}


function circuit(o){
 const [g,c]=o.live,z=evaluate(g,c),[ok,a,back]=z.back
 const bits=(vec,x,y,n=30)=>map(vec,(v,k)=>rect(x+n*k,y,n-3,n-3,v?teal:light,4)+center(x+n*k+(n-3)/2,y+n*.66,v,n*.52,v?paper:ink,700,mono))
 let left=label(22,78,'Four guard pins')+label(218,78,'Six bits of code '+c)
 left+=bits(z.pins,22,92,37)+bits(z.reg,218,92,37)
 left+=text(22,157,'Actors   '+net.probes.map(i=>alphabet[i]).join(' '),16,gray)+text(218,157,'Low bit first',16,gray)
 for(const [j,op] of ['other','change'].entries()){
  const w=net.nodes.map(([t],k)=>t===op?z.wires[2+net.k+k]:-1).filter(x=>x>=0),v=w.reduce((s,k)=>k+s,0),y=189+j*65
  left+=text(22,y+14,op,19,ink,700,'start',mono)+rect(128,y,346,17,light,3)+rect(128,y,346*v/w.length,17,teal,3)
    +text(128,y+41,v+' high outputs among '+w.length+' gates',15,gray)
 }
 left+=inset('Native formulas   ·   '+net.tree+' tree change nodes','Sharing identical operations leaves '+net.ands+' distinct change gates.')
 let right=label(20,77,'Call')+label(92,77,'Admit')+label(174,77,'Code bits')+label(407,77,'Value')
 for(const j of A){
  const y=89+34*j,[ad,d]=z.offers[j]
  right+=text(22,y+21,alphabet[j],18,ink,700)+bits([ad],101,y)+bits(z.out.slice(3+7*j,9+7*j),174,y)+text(420,y+21,d,18,ad?teal:gray,700)
 }
 right+=label(21,280,'Pop')+label(92,280,'Admit')+label(177,280,'Actor')+label(308,280,'Prior code')
 right+=text(22,313,ok?alphabet[a]:'·',18,ink,700)+bits([ok],101,292)+bits(z.out.slice(38,41),175,292)+bits(z.out.slice(41,47),303,292)
 right+=inset('Terminal   '+z.end+'     ·     sign bit   '+z.sign+'     ·     grade   '+g,
  ok?'Pop returns '+alphabet[a]+' and prior code '+back+'.':'At the root, the zero pop payload has no action meaning.')
 return frame('circuit','The derived circuit runs on ten input bits',
   'Four live actor comparisons identify the grade. Six more bits hold the local code. All forward answers and the inverse are computed together.',
   panel('Calculate with the shared gates',left),panel('Read the 47 output bits',right),
   'Last request   ·   '+o.event+'. An unadmitted proposal leaves the code unchanged. A committed E is an admitted negative comparison.',
   'The browser evaluates the compiler’s actual gate list at the selected grade and code. It reads the sign bit only on completion. The separate protected baseline bit serves terminal repair.')
}

