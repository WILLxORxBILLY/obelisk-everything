'use strict'
const $=s=>document.querySelector(s),teal='#007e71',ink='#12313e',gray='#5f7278',gold='#bc721b',red='#be4e28',faint='#e7efeb',mist='#f6f3eb'
let S={},s='',g,b,ctrl
const A=n=>Array.from({length:n},(_,i)=>i),sum=a=>a.reduce((a,b)=>a^b,0),mask=(m,a)=>sum(a.filter((x,i)=>(m>>i)&1)),B=(a,b)=>sum(A(8).map(i=>((mask(a,db.rows)&b)>>i)&1)),turn=(a,b)=>b^(B(a,b)*a),step=(v,[i,j])=>v.map((z,k)=>k===j?turn(v[i],z):z)
const pad=i=>String(i).padStart(2,'0'),bin=(m,k=5)=>m.toString(2).padStart(k,'0'),path=(v,str)=>[...str].reduce((x,l)=>step(x,db.menu[l]),v)
function box(x,y,w,h,c=mist,r=5,attr=''){s+='<rect x="'+x+'" y="'+y+'" width="'+w+'" height="'+h+'" fill="'+c+'" rx="'+r+'" '+attr+'/>'}
function line(x,y,u,v,c=gray,w=1,style=''){s+='<line x1="'+x+'" y1="'+y+'" x2="'+u+'" y2="'+v+'" stroke="'+c+'" stroke-width="'+w+'" '+style+'/>'}
function dot(x,y,r,c){s+='<circle cx="'+x+'" cy="'+y+'" r="'+r+'" fill="'+c+'"/>'}
function text(x,y,t,c=ink,size=15,align='start',weight=500,font='Arial'){s+='<text x="'+x+'" y="'+y+'" fill="'+c+'" font-family="'+font+'" font-size="'+size+'" text-anchor="'+align+'" font-weight="'+weight+'">'+t+'</text>'}
function lab(x,y,t,c=teal){text(x,y,t,c,13,'start',600,'monospace')}
function mid(x,y,t,c=ink,size=16){text(x,y,t,c,size,'middle',600,'monospace')}
function grid(x,y,v,k,n,active=teal){A(n).forEach(i=>{let a=(v>>(n-1-i))&1;box(x+i*k,y,k-3,k-3,a?active:faint,3);mid(x+i*k+k/2-1,y+k*.65,a,a?'white':gray,k*.48)})}
function ui(key,k){if(key==='m'){S.t=1;S.del=-1;}if(key==='bank')return reset(S.page,k);S[key]=k;render()}
function row(k,opts){return '<div class="row">'+opts.map(([name,v])=>'<button class="'+(S[k]===v?'on':'')+'" onclick="ui(\''+k+'\','+v+')">'+name+'</button>').join('')+'</div>'}
function slider(k,l,m,n){return '<label for="'+k+'">'+l+' · '+S[k]+'</label><input type="range" min="'+m+'" max="'+n+'" value="'+S[k]+'" id="'+k+'" oninput="slide(this)">'}
function slide(el){let x=el.id;S[x]=+el.value;render(true)}
const eq=t=>'<div class="equation">'+t+'</div>',tip=(t,w=false)=>'<div class="tip '+(w?'warn':'')+'">'+t+'</div>'
function show(name,lead,tag,legend,cap,stats,extra,why){
 $('#cap').textContent='Experiment '+pad(S.page)+'  /  '+names[S.page-1]+'   •   Bank '+b
 $('h1').textContent=name;$('#lead').textContent=lead;$('#tag').textContent=tag;$('#legend').textContent=legend
 $('.caption').textContent=cap;$('#why').textContent=why
 $('.read').innerHTML=stats.map(([x,y])=>'<div><small>'+x+'</small><b>'+y+'</b></div>').join('')
 ctrl='<h2>'+names[S.page-1]+'</h2>'+(S.page===9?'':'<label>Installation</label>'+row('bank',S.page===3||S.page===6||S.page===7?[['E',0],['U',1],['U · V',2]]:[['E',0],['U',1]]))+extra
 $('#chart').innerHTML='<svg xmlns="http://www.w3.org/2000/svg" role="img" viewBox="0 0 760 456"><title>'+name+'</title><desc>'+cap+'</desc>'+s+'</svg>'
}

const names=['Two hits','First fault','Shortcuts','Orbit','Group','Synthesis','Interrupt','Repair','Two laws']
const fmt=n=>n.toLocaleString('en-US'),I=A(8),parse=s=>s?s.split(' '):[],pair=e=>[+e[0],+e[1]],write=(v,e)=>step(v,pair(e)),follow=(v,w)=>w.reduce(write,v)
const num=a=>a.reduce((p,q)=>p+q,0),dist=(v,w)=>num(v.map((x,i)=>+(w[i]!==x))),cmp=(v,w)=>v.join()===w.join(),gram=v=>v.map(x=>num(v.map((y,i)=>B(x,y)<<i)))
const allow=new Set(db.rule.map(([a,b])=>a+','+b))
function approved(v,e){
 let h=I.map(()=>1),M=gram(v)
 for(let k=0;k<4;k++)h=M.map(m=>num(h.filter((x,i)=>m>>i&1)))
 return Boolean(B(v[e[0]],v[e[1]])&&allow.has(h[e[0]]+','+h[e[1]]))
}
function ranks(v,x,y,base,k=65){
 v.forEach((z,i)=>{let c=!base||base[i]===z?ink:teal
 box(x+i*k,y,k-5,34,c,4);mid(x+i*k+(k-5)/2,y+23,z,'white',16)})
}
function tape(w,x,y,k,h){w.forEach((a,i)=>{box(x+i*k,y,k-3,31,i<h?ink:faint);mid(x+i*k+(k-3)/2,y+21,a,i<h?'white':gray,15)})}
function gridM(M,x,y,sq,hot=[]){
 I.forEach(i=>{mid(x+sq*(i+.45),y-9,i,gray,12);mid(x-13,y+sq*(i+.65),i,gray,12);I.forEach(j=>{
  let h=(M[i]>>j)&1;box(x+j*sq,y+i*sq,sq-2,sq-2,h?(hot.includes(i+''+j)?red:teal):faint,2)
 })})
}
const btn=(a,fn)=>'<button onclick="'+fn+'">'+a+'</button>',band=q=>'<div class=row>'+q+'</div>'
function reset(page=1,bank=1){if(page===9)bank=0;if(bank===2&&![3,6,7].includes(page))bank=1;S={page,bank,ix:0,t:page===4?(bank?590:0):1,m:0,del:-1,z:0};render()}
function render(moving=false){
 s='';b=['E','U','V'][S.bank];g=db.banks[b==='V'?'U':b]
 $('nav').innerHTML=names.map((t,i)=>'<button class="'+(S.page===i+1?'on':'')+'" onclick="reset('+(i+1)+',S.bank)"><i>'+pad(i+1)+'</i>'+t+'</button>').join('')
 const w=parse(db.words[b]),O=db.ordered,tag=S.page-1
 if(S.page===1){
  let z=O.data[S.bank],a=parse(z.left),q=parse(z.right),r=parse(z.raw),v=follow(g,a),u=follow(g,q),h=follow(v,r.slice(0,S.t)),L=r.length
  lab(26,31,'LEGAL SERVICE   /   24 EDGES BETWEEN THE TWO CUTS')
  for(let j=0;j<=24;j++){
   let x=44+j*28,y=75+Math.min(j,24-j)*8
   if(j<24)line(x,y,x+28,75+Math.min(j+1,23-j)*8,'#a7c1ba',2)
   dot(x,y,j===0||j===24||j===12?7:4,ink)
  }
  mid(44,58,'A');mid(716,58,'B');mid(380,195,'launch',ink,14)
  line(44,75,716,75,red,2)
  A(L+1).forEach(i=>{let x=44+672*i/L;dot(x,75,7,S.t===i?gold:red);if(i)mid(x-336/L,61,r[i-1],red,17)})
  lab(26,243,'RAW SHORTCUT   /   ORDERED GRADES      •      TEAL VALUES DIFFER FROM A')
  ;[[v,'A'],[h,'Cut '+S.t],[u,'B']].forEach(([arr,label],i)=>{let y=267+52*i;mid(78,y+23,label,i===1?gold:ink);ranks(arr,138,y,v,73)})
  mid(380,441,'24 ÷ '+L+' = '+z.jump+'   ·   unavoidable jump in decoded service steps',red,17)
  show('How far can one unguarded hit move?','The two calibrated rosters sit twelve steps down different branches. Follow the short red route between them and compare every grade.',z.jump+' steps forced','Navy · legal path through launch     /     red · raw F18 route     /     gold · current cut','The middle row is computed from A. At the last hit it equals B in all eight slots. At least one hit must cross the indicated number of service edges under any faithful readout.',[['Service',24],['Raw hits',L],['Jump',z.jump],['Equal to B',8-dist(h,u)]],slider('t','Raw prefix',0,L)+band(btn('A','ui(`t`,0)')+btn('B','ui(`t`,'+L+')'))+eq('A &nbsp; '+z.left+'<br>B &nbsp; '+z.right)+tip('Even a decoder free to reinterpret every offer must respect both calibrated endpoints. Switching banks changes the exact cost.'),'The bound is sharp. For each physical state take the deepest ancestor of any calibrated target after subtracting the allowed jump times its physical distance. Tree distances guarantee that the chosen vertex is unambiguous.')
 }
 if(S.page===2){
  let u=write(g,'01'),v=write(g,'02'),a=write(u,'02'),q=write(v,'01')
  lab(32,32,'SAME OFFER 02    /    BEFORE AND AFTER 01')
  ;[g,u].forEach((r,k)=>{let x=80+362*k
   gridM(gram(r),x,92,28,['02','20']);mid(x+112,62,k?'After 01':'Opening')
   mid(x+112,349,'B('+r[0]+', '+r[2]+') = '+B(r[0],r[2]),ink)
   mid(x+112,378,approved(r,'02')?'ALLOWED':'REFUSED',approved(r,'02')?teal:red)
  })
  lab(32,424,'01 02  =  02 01',red);ranks(a,223,400,g,61)
  show('The same pair needs opposite decisions','At both cuts the operands of 02 are identical. Only resident 1 has changed. The two participants alone cannot decide this permission.','Two contacts','Teal · positive comparison     /     rust · the two symmetric entries of 02','Offer 02 and then 01, or 01 and then 02. Both raw paths have the displayed endpoint. The first hit was legal and the second forbidden in either order.',[['Actor',u[0]],['Recipient',u[2]],['Raw hit',B(u[0],u[2])],['Match',8-dist(a,q)]],eq('T(0→2) T(0→1) = T(0→1) T(0→2)')+tip('The receiver must apply different corrections to the same final grades. Extra computation on the endpoint cannot decide which correction is needed.',true)+tip('The two-hit recovery theorem allows '+(S.bank?4:2)+' directed openings in a labelled menu. No anonymous nonempty menu survives one stray hit.'),'This assumes a first positive opening and at most one more turn. An exact immediate undo clears the opener. The largest recoverable menu is the clique number of the opening graph.')
 }
 if(S.page===3){
  let k=S.m?1:0,y=w.slice(0,w.length-1+k),r=parse(O.shortcuts[b][k]),v=follow(g,y),u=follow(g,r)
  lab(26,31,'LAWFUL PATH    /    '+y.length+' HITS');tape(y,30,56,54,y.length)
  ranks(v,30,105,g,88)
  lab(26,198,'SHORTEST RAW PATH    /    '+r.length+' HITS',red);tape(r,30,221,54,r.length);ranks(u,30,271,g,88)
  line(30,336,730,336,'#aecac4')
  let [x,z]=pair(w.at(-1))
  mid(380,380,'B('+v[x]+', '+v[z]+') = '+B(v[x],v[z]),teal,22)
  mid(380,419,'The same '+w.at(-1)+' proposal takes '+v[z]+' to '+turn(v[x],v[z])+' on either path.',ink,16)
  show('Can the endpoint certify the exchange?','The two words reach identical ordered grades. Even a later encounter that changes a grade cannot tell which path delivered it.','Exact distance','Actor then recipient     /     changed grades in teal     /     same initial basis','The short path uses unrestricted encounters. Distances were checked by intersecting exhaustive radius-three searches from both ends.',[['Lawful',y.length],['Raw',r.length],['Difference',y.length-r.length],['Match',8-dist(v,u)]],row('m',[['Activation',0],['After use',1]])+eq('Start<br>'+g.join(' · '))+tip('In E the five-hit path to activation has no contact between 0 and 1 at all. Compare the installation types and the endpoints before and after use.'),'The word realizing the minimum is one witness. Only ordered grade equality is claimed. Timing, recipient path transports and the legality of individual proposals can differ.')
 }

 if(S.page===4){
  let d=db.metric,H=d[b],i=S.t,adj=d.edges[i],M=d.grams[i],D=Math.max(...H)
  lab(22,31,'DISTANCE FROM '+b+'    /    ALL 1,242 SHAPES');lab(493,31,'SHAPE '+i)
  let columns=A(D+1).map((_,j)=>I.slice(0,0)),loc=[]
  H.forEach((v,u)=>columns[v].push(u))
  columns.forEach((col,j)=>{let x=32+j*43;col.forEach((a,k)=>{loc[a]=[x+(k%7)*4.85,379-Math.floor(k/7)*4.75]})
   mid(x+14,405,j,ink,14);mid(x+14,429,col.length,teal,13)})
  for(let u of adj)line(...loc[i],...loc[u],'#cb8e5e',.95)
  loc.forEach(([x,y],u)=>{let c=u===i?red:adj.includes(u)?gold:teal;box(x-2,y-2,4,4,c,1,'data-k="'+u+'"')})
  dot(...loc[i],5,red);gridM(M,504,94,27)
  lab(484,363,'ADJACENT SHAPES   '+adj.length);lab(484,391,'DISTANCE E   '+d.E[i]+'      U   '+d.U[i]);lab(484,420,'ORDERINGS    '+fmt(db.group.multiplicities[i]))
  show('The entire anonymous orbit','Inspect every reachable shape. Each tiny square is one comparison graph up to relabelling. Neighbours differ by one real contact.','Diameter nine','Red · selected shape    /    lines · neighbours    /    axis · hit distance, then count','Even a completely different anonymous coding starts at distance zero. A depth variable that increases by at most one per hit cannot reach eleven from E or twelve from U.',[['Shapes','1,242'],['Distance',H[i]],['Farthest',D],['Required',b==='E'?11:12]],slider('t','Shape ID',0,H.length-1)+band(btn('Launch','ui(`t`,'+H.indexOf(0)+')')+btn('Farthest','ui(`t`,'+H.indexOf(D)+')'))+tip('Click a square or select a neighbour. The matrix displays one representative. Counts of walks alone merge seven extra shapes.')+'<label>One hit away</label><div class="row seq">'+adj.map(j=>btn(j,'ui(`t`,'+j+')')).join('')+'</div>','Shape numbers are discovery indices. Breadth first search uses exact graph isomorphism after a walk-count filter. Every path lifts from any representative by transporting its next offer.')
 }
 if(S.page===5){
  let H=db.group
  lab(26,32,'ONE DIRECTED OFFER    /    ALL ORDERED COMPARISON TABLES')
  let list=[['Miss',H.charts-H.active,gray],['Exchange',H.active-H.fixed,teal],['Fixed hit',H.fixed,gold]]
  list.forEach(([t,n,c],k)=>{let y=72+48*k;text(30,y+16,t,ink,16);box(153,y,409,20,faint);box(153,y,409*n/list[0][1],20,c);text(720,y+17,fmt(n),ink,17,'end',600,'monospace')})
  lab(26,238,'TWO TABLES AND THEIR GRADE FRAMES     /     SCHEMATIC')
  ;[0,1].forEach(i=>{let x=92+i*391;box(x,259,190,125,mist);mid(x+95,283,'Table '+(i?'Y':'X'),ink,16)
   A(9).forEach(j=>dot(x+46+j%3*49,306+26*Math.floor(j/3),6,i?teal:ink))})
  line(274,309,491,309,teal,2);line(274,337,491,337,teal,2);mid(381,329,'paired swap',ink,14)
  mid(380,425,fmt(H.fibre)+' grade frames per ordered table',ink,19)
  show('Which transformations can a word realize?','Every even permutation of the reached comparison tables is programmable. Over each table the grade frame can be changed independently.','Group theorem','Gray · miss    /    green · moving table    /    gold · real write with fixed table','A fixed hit acts through a degree-one actor. Its odd count removes the remaining restriction on local frame transformations. The moving tables form an even number of swaps.',[['Table swaps','7,140,036'],['Fixed hits','355,665'],['Charts','31.67 M'],['Parity','even']],eq('H = O⁺(8, 2)<br>G = Hˣ ⋊ Alt(X)')+tip('Every small deterministic quotient collapses. Two different tables sharing any decoded value would force all tables to share it.')+tip('The counts describe the common orbit. The selected bank only chooses an entrance.'),'The triples used in the construction generate a pure alternating action after a consistent choice of fibre representatives. Localize pairs of inverse changes and then use the odd fixed-hit count. The group proof is written and the finite premises are replayed.')
 }
 if(S.page===6){
  let z=db.seeds[b],pos=[0,1,2,0],mc=z.mats
  lab(25,32,'THREE-TABLE CYCLE    /    CHRONOLOGICAL COMMUTATOR')
  ;['A','B','A⁻¹','B⁻¹'].forEach((t,j)=>{box(25+178*j,54,166,50,j%2?teal:ink);mid(108+178*j,85,t+'  '+fmt(z.sizes[j%2]),'white',17)})
  ;['Launch','Y','X'].forEach((t,k)=>{let x=54+238*k
   mid(x+91,155,t,pos[S.ix]===k?red:ink)
   gridM(mc[k],x,191,23)
   mid(x+91,407,k===0?'hit':'miss',k===0?teal:gray,16)
   if(pos[S.ix]===k)line(x,426,x+183,426,red,3)})
  show('Isolate a change with live turns','Each word changes one resident while its seven actors stay fixed. The commutator cycles just three table fibres. Follow the successive returns.','Exact synthesis','A and B · single-recipient words     /     underline · current table     /     hit or miss at opening pair','The combined tests cover 27 comparisons. The last entry is determined by full rank. Three passes restore every grade of the seed.',[['A offers',z.sizes[0]],['B offers',z.sizes[1]],['Per pass',fmt(z.sizes[2])],['Current',['M','Y','X'][pos[S.ix]]]],slider('ix','Passes',0,3)+eq('A B A⁻¹ B⁻¹')+tip('Two conjugated cycles shift a chosen pair of tables onto silent alternatives. The word a r a r⁻¹ then isolates a single desired swap.')+tip('The choice and order of offers are part of the program.',true),'Subwords test selected incidences by products of two transvections. Nested commutators vanish on a failed test. This panel shows the three actual comparison matrices. The packed schedule contains 23,985 swaps of service tables.')
 }
 if(S.page===7){
  const kind=['Refuse','Live','Undo','Hold'][S.m],z=db.prefixes[b+kind],cmd=parse(z.word),n=cmd.length
  let a=z.initial,h=0,points=[],vals=[],changes=[],t=S.t
  for(let i=0;i<=n;i++){
   vals.push(a)
   if(i===n)break
   let u=write(a,cmd[i]);changes.push(+(u[cmd[i][1]]!==a[cmd[i][1]]))
   if(i!==S.del)a=u
   if(i<t&&i!==S.del)h+=changes.at(-1)
  }
  let last=vals.at(-1),x0=45,dx=664/n
  lab(30,33,'CHANGED SLOTS RELATIVE TO INPUT   /   INTERVAL MAXIMA')
  ;[0,4,8].forEach(i=>{line(x0,181-i*14,715,181-i*14,'#c4d4d1');mid(24,186-i*14,i,gray,13)})
  A(332).forEach(i=>{let l=Math.floor(n*i/332),r=Math.floor(n*(i+1)/332),y=0
    for(let j=l;j<r;j++)y=Math.max(y,dist(vals[j],z.initial))
    box(x0+2*i,181-14*y,1.9,Math.max(y*14,1),teal,0)})
  line(x0+t*dx,50,x0+t*dx,190,red,3);lab(44,209,'0');text(711,209,fmt(n),gray,14,'end')
  ;[[z.initial,'Start'],[vals[t],'Now'],[z.output,'Target']].forEach(([a,title],k)=>{let y=238+53*k;mid(68,y+23,title,k===1?red:ink);ranks(a,128,y,z.initial,75)})
  mid(380,433,(S.del>=0?'Delete #'+(S.del+1):'Intact')+'    /    '+(cmp(last,z.output)?'endpoint correct':'endpoint changed')+'    /    next '+(cmd[t]||'end'),cmp(last,z.output)?teal:red,16)
  let first=changes.findIndex(x=>x)
  show('Interrupt a native word','Inspect a literal final-use block at any prefix. On the refused positive input the very first offer changes a grade. Completing the word restores it.','Native block','Upper plot · maximum displacement per column    /    red · current prefix','These are single-table-pair blocks from the full program. The program starts from the displayed grades. Intermediate writes are visible and use eight mutable slots.',[['Prefix',fmt(t)],['Hits',fmt(h)],['Changed',dist(vals[t],z.initial)],['End error',dist(last,z.output)]],row('m',[['Refuse',0],['Grant',1],['Undo',2],['Miss',3]])+slider('t','Offers',0,n)+band(btn('First','ui(`t`,1)')+btn('End','ui(`t`,'+n+')'))+band(btn('Drop first hit','ui(`del`,'+first+')')+btn('Restore','ui(`del`,-1)'))+tip('Each suffix is bijective. Omitting even one effective offer changes the final result. Misses still consume attempts.',true),'The browser simulates these sequences directly and the Rust interpreter independently evaluated the intact inputs. The complete proposed-contact word costs 357,180,390 offers. It was run by the separate eight-slot simulator.')
 }
 if(S.page===8){
  let r=db.repairs[b],key=['ordered','graph','anonymous'][S.ix],d=r[key],all=num(d)
  lab(32,36,'EVERY FORBIDDEN POSITIVE CONTACT AFTER A LAWFUL PREFIX')
  ;['ordered','graph','anonymous'].forEach((k,i)=>{
    let x=35,y=105+111*i
    text(x,y-16,['Ordered grades','Ordered comparisons','Anonymous comparisons'][i],S.ix===i?teal:ink,18,'start',600)
    r[k].forEach((n,j)=>{let dx=690*n/all;box(x,y,dx,30,[teal,gold,red][j],1);x+=dx})
    mid(380,y+58,r[k].map(fmt).join('       /       '),gray,16)
  })
  show('Can a later encounter repair the breach?','Classify one unapproved positive hit after a lawful cut. An observation can determine an inverse, expose ambiguity, or also be a clean endpoint.','One stray hit','Teal · unique repair     /     ochre · ambiguous repair     /     rust · also clean','Counts are incidences of an actual source cut and forbidden hit. No probability distribution is assumed. The anonymous decoder must work jointly across both installations.',[['Cases',fmt(all)],['Unique',fmt(d[0])],['Ambiguous',fmt(d[1])],['Also clean',fmt(d[2])]],row('ix',[['Grades',0],['Table',1],['Anonymous',2]])+tip('At U the forbidden final 34 in 34 01 34 restores the full grade endpoint of lawful 01. The history cannot be recovered from that endpoint.',true)+tip('Allowing one stray hit already destroys guaranteed first-pair recovery for every nonempty anonymous opening menu.'),'For each observation take the possible last corrections and include the clean possibility. A unique correction gives a valid inverse. Distinct corrections cannot both restore the same ordered roster.')
 }
 if(S.page===9){
  let p=w.slice(0,8),h=follow(g,p),a=write(h,'01'),d=write(h,'57'),u=write(a,'57'),v=write(d,'01'),t=S.t
  let x=[h,a,u][t],y=[h,d,v][t]
  lab(24,29,'COMMON STEM   /   ALL E OPENINGS UP TO RELABELLING')
  tape(p,26,44,56,8)
  ;[a,d].forEach((r,i)=>{
    let c=i?gold:teal,z=i?251:115
    line(97,183,380,z,c,2);line(380,z,663,183,c,2)
    mid(226,i?246:136,i?'57':'01',c,18);mid(534,i?246:136,i?'01':'57',c,18)
    mid(380,i?278:98,i?'Alternative':'Report 51',c,14)
    dot(380,z,t===1?10:6,c)
  })
  ;[97,663].forEach((k,i)=>{dot(k,183,t===2*i?10:6,ink);mid(k,158,i?'Join':'Fork',ink,15)})
  ;[x,y].forEach((r,i)=>{mid(66,324+i*47,i?'Alt.':'51',i?gold:teal);ranks(r,118,301+i*47,h,77)})
  mid(380,432,['Same grades   /   conflicting permission','Two different intermediate rosters','Same grades   /   conflicting inverse'][t],red,17)
  show('Does success select the rule?','Two rules pass every first-activation and reversal test. They disagree at the same eight grades about which hit to admit.','Two laws','E installation    /    teal · original    /    ochre · second rule','Both branches lead to the same ordered grades. From the join both continue with 10 and then 07. The entire U service is unchanged.',[['Cut',8+t],['Equal slots',8-dist(x,y)],['Laws',2],['Shared leaves',304]],slider('t','Steps from fork',0,2)+row('t',[['Fork',0],['Middle',1],['Join',2]])+eq('Forward at fork &nbsp; 01 or 57<br>Reverse at join &nbsp; 57 or 01')+tip('Merging the rules loses unique reversal. A bit retaining the chosen rule is necessary and sufficient for these two alternatives.',true),'Swap contacts nine and ten in the defining E word and rebuild the sets of fourth walk counts. Each rule has 36 forward pairs and 37 reverse pairs. The eight grades cannot say which convention was imposed.')
 }
 if(!moving)$('aside').innerHTML=ctrl
 else{
  let tmp=document.createElement('aside');tmp.innerHTML=ctrl
  ;[...tmp.children].forEach((el,i)=>{if(el.tagName!=='INPUT')$('aside').children[i].replaceWith(el)})
 }
}
$('#chart').onclick=e=>{let h=e.target.dataset.k;if(h!==undefined)ui('t',+h)}
function download(name,content,type){const el=document.createElement('a'),url=URL.createObjectURL(new Blob([content],{type}));el.href=url;el.download=name;el.click();setTimeout(()=>URL.revokeObjectURL(url),1500)}
$('#save').onclick=()=>download('observer52.json',JSON.stringify({S,db},null,2),'application/json')
$('#vector').onclick=()=>download('enforcement-'+S.page+'.svg',$('svg').outerHTML,'image/svg+xml')
$('#reset').onclick=()=>reset()
document.addEventListener('keydown',e=>{if(['INPUT','SELECT'].includes(e.target.tagName))return;if(/^[1-9]$/.test(e.key))reset(+e.key,S.bank);if(e.key.startsWith('Arrow')){let a=$('aside input');if(a){e.preventDefault();a.value=+a.value+(e.key==='ArrowRight'?1:-1);slide(a)}}})
reset()
