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

function row(k,opts){return '<div class="row">'+opts.map(([name,v])=>'<button class="'+(S[k]===v?'on':'')+'" onclick="ui(\''+k+'\','+v+')">'+name+'</button>').join('')+'</div>'}
function slider(k,l,m,n){return '<label for="'+k+'">'+l+' · '+S[k]+'</label><input type="range" min="'+m+'" max="'+n+'" value="'+S[k]+'" id="'+k+'" oninput="slide(this)">'}
function slide(el){let x=el.id;S[x]=+el.value;render(true)}
const eq=t=>'<div class="equation">'+t+'</div>',tip=(t,w=false)=>'<div class="tip '+(w?'warn':'')+'">'+t+'</div>'
function show(name,lead,tag,legend,cap,stats,extra,why){
 $('#cap').textContent='Experiment '+pad(S.page)+'  /  '+names[S.page-1]+'   •   Original eight'
 $('h1').textContent=name;$('#lead').textContent=lead;$('#tag').textContent=tag;$('#legend').textContent=legend
 $('.caption').textContent=cap;$('#why').textContent=why
 $('.read').innerHTML=stats.map(([x,y])=>'<div><small>'+x+'</small><b>'+y+'</b></div>').join('')
 ctrl='<h2>'+names[S.page-1]+'</h2>'+extra
 $('#chart').innerHTML='<svg xmlns="http://www.w3.org/2000/svg" role="img" viewBox="0 0 760 456"><title>'+name+'</title><desc>'+cap+'</desc>'+s+'</svg>'
}

const str=x=>x.toLocaleString('en-US'),hops=w=>w.split(' '),write=(v,e)=>step(v,[+e[0],+e[1]]),mof=v=>v.map(x=>v.reduce((m,y,i)=>m+(B(x,y)<<i),0)),adj=(m,i,j)=>(m[i]>>j)&1,nb=(m,i)=>I.filter(j=>adj(m,i,j)),total=a=>a.reduce((x,y)=>x+y,0)
const btn=(a,c)=>'<button onclick="'+c+'">'+a+'</button>',band=q=>'<div class=row>'+q+'</div>',select=(key,opts)=>'<select aria-label="'+key+'" onchange="ui(\''+key+'\',+this.value)">'+opts.map((x,i)=>'<option value="'+i+'" '+(S[key]===i?'selected':'')+'>'+x+'</option>').join('')+'</select>'

const names=['Closure','Live word','Two laws','Delete','Split','Silence','Install','Past','Relay'],I=A(8),R=db.R,F=db.S
const colours=[ink,teal,'#a14d2b'],tree=[13,4,43,71,16,32,91,142]
const C=(g)=>{let r=new Set(g);for(let x of r)for(let y of g)if(B(x,y))r.add(x^y);return r}
const bank=()=>row('b',[['E',0],['U',1]]),type=()=>row('active',[['Mixed',0],['Positive',1]])
function reset(page=9){S={page,t:[8,8,35,30,30,5,12,2,24][page-1],b:0,active:page===2?0:1,mode:0,ix:page===9?1:0,sel:page===9?22:1};render()}
function ui(k,v){S[k]=v;if(S.page===9&&k==='ix')S.t=db.L[v].w.length;if(k==='active')S.t=Math.min(S.t,S.page===2?v?70:35:v?35:28);if(k==='mode'&&S.page===7)S.t=v?13:12;render()}
function roster(g,y,hi=[],lo=[]){g.forEach((x,k)=>{box(45+84*k,y,80,37,hi.includes(k)?teal:lo.includes(k)?red:ink);mid(85+84*k,y+24,x,'white',17)})}
const detail=(t,n)=>band(btn('Back','ui(`t`,'+Math.max(0,t-1)+')')+btn('Next','ui(`t`,'+Math.min(n,t+1)+')'))
function chart(g,x,y,w,hot=[]){
 let m=mof(g)
 for(let i of I){
    mid(x+(i+.46)*w,y-10,i,gray,13);mid(x-13,y+(.62+i)*w,i,gray,13)
    for(let j of I)box(x+j*w,y+i*w,w-2,w-2,adj(m,i,j)?hot.includes(i)||hot.includes(j)?gold:teal:faint,2)
 }
}
const pos=(j,r=165)=>[219+r*Math.sin(j*2*Math.PI/36),225-r*Math.cos(j*2*Math.PI/36)]
function render(moving=false){
 s='';$('nav').innerHTML=names.map((t,i)=>'<button class="'+(S.page===i+1?'on':'')+'" onclick="reset('+(i+1)+')"><i>'+pad(i+1)+'</i>'+t+'</button>').join('')
 let {page,t,b,ix,sel,mode,active}=S,p=R[b+2*active],z=R[b+2],n=p.events.length
 if(page===1){
   let w=hops('07 01 10 31 63 46 26 52'),v=w.slice(0,t).reduce(write,R[1].initial),orig=C(v),k=[1,2,3][sel],u=v.map((x,i)=>i===k?104:x),r=C(u)
   lab(37,23,'LIVE GRADES   /   U   +   '+t+' HITS');roster(v,37,[k])
   lab(40,116,'ALL 256 MASKS   /   LOW BYTE IN ROW ORDER')
   A(256).forEach(i=>box(40+i%16*18,128+Math.floor(i/16)*18,16,16,orig.has(i)?r.has(i)?teal:red:faint,2,i===104?'stroke="#101010" stroke-width="2"':''))
   lab(393,153,'UNCONDITIONAL INVARIANT');text(392,211,orig.size+' grades',ink,39)
   line(394,239,698,239,gray)
   lab(393,276,'SUBSTITUTE 104 AT SLOT '+k)
   text(393,334,r.size+' remain',r.size===120?teal:red,37)
   text(393,381,r.size===120?'Same closure':'This endpoint is impossible',ink,18)
   show('What survives without being chosen?','A live turn replaces one generator by a positive sum. The old generator is still expressible. Try replacing one resident while leaving the other seven as they are.','All 120 survive','Teal · still generated   /   rust · lost in proposed replacement   /   outline · target 104','At the eighth hit only slots 1, 2 and 3 can receive 104 without losing rank. Each would shrink the generated set. Every actual F18 word preserves it.',[['Live closure',orig.size],['Proposed',r.size],['Lost',orig.size-r.size],['Charged',F.Q[104]?'yes':'no']],slider('t','U history',0,8)+eq(w.slice(0,t).join(' · ')||'U launch')+row('sel',[['Slot 1',0],['Slot 2',1],['Slot 3',2]])+tip('Set history to 8. The replacements give 39, 20 and 36. Panel 7 shows how letting a second resident change enables the target.'),'The set is the least positive-sum closure, computed by a search using original actors. Across all eight-grade rosters here, equality with the full charge-one set is necessary and sufficient for some algebraic path from E. No such path is guaranteed to be offered.')
 }
 if(page===2){
   let a=p.events[t-1],g=t===1?p.initial:p.events[t-2].g,[i,j]=[...a.q].map(Number)
   lab(46,27,'BEFORE   /   ACTOR IN TEAL   •   RECIPIENT IN RUST');roster(g,40,[i],[j])
   chart(g,63,133,24,[i,j]);chart(a.g,508,133,24,[i,j])
   mid(382,146,'Turn '+a.q,teal,18)
   mid(382,196,'B('+a.a+', '+a.b+')',ink,17)
   mid(382,243,B(a.a,a.b),a.role==='silent'?red:teal,36)
   mid(382,286,a.b+' → '+a.c,ink,19);mid(382,317,a.role,gray,14)
   roster(a.g,362,[i],[j])
   A(n).forEach(k=>box(45+670*k/n,422,670/n-1,14,k===t-1?red:k>=t?faint:p.events[k].role==='silent'?gray:teal,1,'data-k="'+(k+1)+'"'))
   show('How do live equations accumulate?','Replay one word on the eight current grades. Select any step in the strip. The matrices show positive comparisons before and after this request.',p.bank+' / '+t+' of '+n,'Gold · incidences touching the pair   /   table row and column share a position','A return here is the second half of a two-hit exchange. Its output recurs at another resident. All restored outputs and all silent replies constrain one interpretation.',[['Hits',p.events.slice(0,t).filter(e=>e.c!==e.b).length],['Stationary',p.events.slice(0,t).filter(e=>e.c===e.b).length],['Form rank',a.rank+'/28'],['Grades used',new Set([...p.initial,...p.events.slice(0,t).map(e=>e.c)]).size]],bank()+type()+slider('t','Turn',1,n)+band(btn('Previous','ui(`t`,'+Math.max(t-1,1)+')')+btn('Next','ui(`t`,'+Math.min(n,t+1)+')'))+tip('All programs use eight resident slots. Issuance and binding are external. Reading rank on the true branch alone cannot exclude a different receiver that silently skipped a hit.'),'The rank is the number of independent pairing equations along the true trace. A different receiver can change which of its steps are positive. Panel 3 considers all of those branches.')
 }
 if(page===3){
   let l=p.levels,H=Math.max(...l),k=Math.min(l.length,t)
   lab(35,33,'LIVE SYSTEMS OF EQUATIONS    /    EACH BAR IS ONE MORE CONSTRAINT')
   l.forEach((u,i)=>{let ht=285*u/H,x=40+685*i/l.length
     box(x,363-ht,685/l.length-3,ht,i===k-1?red:i<k?teal:faint,2,'data-k="'+(i+1)+'"')
     if(i%5===0||i===l.length-1)mid(x+6,385,i+1,gray,13)})
   line(36,364,729,364,ink)
   text(40,66,'Peak  '+str(H),teal,19)
   text(715,66,'At '+k+'   /   '+str(l[k-1]),red,18,'end')
   mid(382,430,k===l.length?'Only zero and '+p.masks[1]+' remain':'Branch widths include unfinished linear systems.',ink,16)
   show('Can a different turn law fit?','Allow every target dimension and every alternating binary pairing. A positive source triple can be represented by a true triangle or by a single collapsed value.',p.bank+' / '+l.length+' tests','Vertical · surviving systems   /   horizontal · equations or grouped triples','The bar counts systems of partial equations, not matrices. At the end each surviving system fixes all 28 entries and the only possibilities are collapse and isometry.',[['Input entries',28],['Initial matrices','2²⁸'],['Systems now',str(l[k-1])],['Final laws',2]],bank()+type()+slider('t','Constraint',1,l.length)+band(btn('First','ui(`t`,1)')+btn('Finish','ui(`t`,'+l.length+')'))+tip('An alternating form may be degenerate. A different physical dimension, a different set of names and ignored hits are all included.'),'Whenever two expressions share a value their coefficient difference is in the radical of the pulled-back pairing. Conversely quotienting by the radical realizes every consistent branch. The independent chronological search gives the same two answers.')
 }
 if(page===4||page===5){
    let h=t-1,L=z.lines[h],shared=x=>z.lines.some((l,i)=>i!==h&&l.includes(x))
    if(page===5&&!shared(L[sel]))sel=S.sel=L.findIndex(shared)
    let col=z.rivals[h],id=x=>z.values.indexOf(x),a=col[id(L[sel])],c=(a+9-total(L.map(x=>col[id(x)])))%3,split=page===5
    for(let k of [...A(35).filter(i=>i!==h),h]){
      let p=z.lines[k].map(x=>pos(id(x)));for(let i=0;i<3;i++)line(...p[i],...p[(i+1)%3],k===h?red:'#d2dedc',k===h?3:.85)
    }
    z.values.forEach((x,i)=>{let p=pos(i);dot(...p,L.includes(x)?10:6,colours[col[i]]);if(L.includes(x))mid(p[0],p[1]+4,col[i],'white',11);let a=pos(i,190);mid(a[0],a[1]+4,x,L.includes(x)?red:gray,12)})
    lab(449,58,'TRIPLE   /   '+pad(t));text(449,98,L.join('   ·   '),ink,24)
    L.forEach((x,i)=>{let v=col[id(x)],y=159+55*i;mid(467,y,x,ink,16)
      dot(538,y-6,19,colours[v]);mid(538,y,v,'white',16)
      if(split&&i===sel){line(565,y-6,621,y-6,red,2);dot(646,y-6,19,colours[c]);mid(646,y,c,'white',16);mid(704,y,'copy',red,13)}})
    line(447,310,712,310,gray);lab(449,339,'SUM MODULO THREE')
    text(448,379,split?'0   ·   copied':((a-c+3)%3)+'   ·   fails',split?teal:red,26)
    text(448,411,split?'Shared value would fail':'Other 34 sums vanish',gray,17)
    show(split?'How much does one broken link cost?':'Remove any one of the 35 triples',split?'Use a second value at just one incidence. The three-colour competitor now satisfies all 35 local equations. It fails to identify the same grade consistently.':'A two-dimensional binary plane can then reproduce every remaining equation. The highlighted triple is precisely where its assignment fails.',split?'37 vertices':'36 vertices','Circle · 36 grades   /   selected triangle in rust   /   fills · three alternative values','Three colours denote the nonzero grades of a binary alternating plane. A turn returns the common colour on equal inputs and the third on different inputs.',[['Triples kept',split?35:34],['Model grades',3],['Label',L[sel]],['Copy',split?c:'none']],bank()+slider('t','Triple',1,35)+(split?row('sel',L.map((x,i)=>['Copy '+x,i]).filter((_,i)=>shared(L[i]))):band(btn('Split it','S.page=5;render()')))+tip(split?'The old and new copies disagree. Requiring their identity restores rigidity.':'Each selection loads its own checked rival. Turn the missing equation back on. It rejects exactly this rival.'),'The 35 × 36 incidence matrix has rank 35 over the field with three elements. Deleting any row or separating one shared occurrence leaves a nonconstant solution. No colours or ternary processor are installed on the eight.')
 }
 if(page===6){
    let d=ix+1,k=new Set([0,d]),growth=F.growth[ix]
    for(let a of growth.slice(0,t))for(let x of [...k])k.add(a^x)
    lab(40,44,'MERGED DIFFERENCES  /  K');lab(430,44,'STATIONARY EQUATIONS')
    A(256).forEach(i=>box(40+i%16*21,72+Math.floor(i/16)*21,19,19,k.has(i)?teal:F.Q[i]?gold:faint,3,i===d?'stroke="#101010" stroke-width="2"':''))
    F.panel.forEach(([x,y],i)=>{
      let h=71+i*42,now=growth.indexOf(x),on=k.has(x)
      box(430,h,272,36,on?teal:mist,3)
      text(443,h+24,'T('+x+', '+y+') = '+y,on?'white':ink,16)
      mid(669,h+24,on?now<0?'seed':'+'+(now+1):'·',on?'white':gray,13)
    })
    show('What can silence force?','Start with any merger of difference d. A silent equation can conflict with a positive one on the same symbols. To resolve the conflict the actor must merge into the zero class.','255 starts','Teal · in the kernel   /   gold · outside, charged   /   pale · outside, singular','Each step adds a forced actor and closes under addition. After seven steps every possible merger has spread to every difference. The only alternatives are complete separation or one symbol.',[['Difference',d],['Dimension',t+1],['In kernel',k.size],['Outside',256-k.size]],slider('ix','Seed index · d = index + 1',0,254)+slider('t','Forced actors',0,7)+eq('d = '+bin(d,8)+'<br>'+growth.slice(0,t).join(' → '))+tip('The receiver only needs a deterministic operation on two symbols at a time. With all positive pairs alone a single bit works. Seven stationary trials still allow a bit that vanishes on all their actors.'),'All 6,720 ordered positive equations force any merged difference to propagate between all charged pairs at that difference. These differences form a subspace K. The displayed silent tests force K to be zero or everything. A skipped silent trial has no signature at the endpoint.')
 }
 if(page===7){
   let w=hops(mode?'61 21 51 31 41 51 10 20 70 01 40 60 10':'25 54 64 41 31 15 05 75 51 14 24 45'),v=w.slice(0,t).reduce(write,tree)
   let used=[...new Set(w.slice(0,t).map(e=>+e[1]))],at=v.indexOf(104)
   lab(46,30,'TREE   /   LAUNCH');roster(tree,47,[],used)
   chart(tree,77,132,25,used);chart(v,502,132,25,used)
   mid(388,165,'WANTED',gray,15);mid(388,213,104,at<0?red:teal,39)
   mid(388,258,t?'Turn '+w[t-1]:'Initial',ink,18)
   mid(388,307,at<0?'absent':'slot '+at,at<0?red:teal,16)
   roster(v,361,[at],used)
   w.forEach((e,i)=>{let u=44+i*673/w.length;box(u,414,673/w.length-3,32,i===t-1?red:i<t?teal:faint,3,'data-k="'+(i+1)+'"');mid(u+335/w.length,435,e,i<t?'white':ink,15)})
   show('How many residents must change?','The requested grade is expressible. Installing it on this tree requires disturbing another resident. Follow the shortest words under two different limits on who may receive a write.',w.length+' hits','Rust · recipient slots used so far   /   green grade · target   /   gold · incident edges','Digits name actor then recipient. Either issued path preserves all 120 generated grades. With two recipient positions the shortest word costs 13 hits. A third permits the unrestricted optimum of 12.',[['Turns',t],['Written slots',used.length],['Target slot',at<0?'absent':at],['Closure',C(v).size]],row('mode',[['Three slots',0],['Two slots',1]])+slider('t','Hit',0,w.length)+detail(t,w.length)+tip('Panel 1 rules out a one-slot endpoint, even with arbitrary scratch work inside the eight. The cost here counts writes on already delivered operands.'),'Reverse breadth-first search checks every target on all 1,242 shapes, with separate searches for the different write budgets. The counts refer to the formal set of paths. A restricted service may have none.')
 }
 if(page===8){
   let labels=['None','Pair','Actor','Recipient','Directed'],counts=[1,1,2,2,1242],q=[['10','01'],['15','04'],['40','51']]
   lab(45,30,'ONE HIT   /   CLASSES OF RECOVERABLE PRIOR GRAPHS')
   labels.forEach((l,i)=>{let x=44+136*i;box(x,52,128,71,t===i?teal:mist);mid(x+64,79,l,t===i?'white':gray,14);mid(x+64,107,str(counts[i]),t===i?'white':ink,21)})
   lab(45,172,'TWO HITS   /   DIFFERENT STARTS, ONE FINISH')
   ;['PRIOR GRADES','BITS','MARKS','END'].forEach((l,i)=>lab([55,412,527,665][i],210,l,gray))
   let marks=q.map(w=>w.map(e=>['–',[...e].sort().join(''),e[0],e[1],e][t]).join('  '))
   q.forEach((w,i)=>{
     let v=w.slice().reverse().reduce(write,R[0].initial),y=225+58*i,clash=marks.filter(m=>m===marks[i]).length>1
     box(45,y,670,51,clash?'#f7e5db':mist)
     v.forEach((x,j)=>mid(68+43*j,y+32,x,ink,15))
     mid(430,y+32,i?'11':'00',i?red:ink,17);mid(551,y+32,marks[i],clash?red:ink,17);mid(675,y+32,'E',teal,21)
   })
   text(47,435,[ 'No evidence of direction.','A pair cannot recover a global past bit.','Both first rows have actors 1 then 0.','Rows one and three have recipients 0 then 1.','An ordered pair at each step supplies the inverse.'][t],ink,18)
   show('Which past facts survive?','Compute every recoverable fact about the prior comparison graph together. Then ask which ones still work after two hits if only the terminal drawing and the indicated marks remain.',labels[t],'Top · one hit over 1,242 shapes   /   bottom · exact collisions after two hits','Bits give the charges of the sum of the eight and the sum of their duals. Shading marks duplicate evidence in these examples. The one-hit counts above use the entire orbit.',[['One hit',str(counts[t])],['Two hits',t===4?'1,242':1],['Terminal','E'],['Examples',3]],row('t',labels.map((l,i)=>[l,i]))+tip('Choose Actor, then Recipient. Each role saves exactly one global bit after one hit. Each loses its bit at the next hit. Directed marks on both steps permit exact reversal.')+eq('Case 1  ·  10 01<br>Case 2  ·  15 04<br>Case 3  ·  40 51'),'The relation compares all possible cases across refinements. A function must agree on predecessors whenever their observable successors coincide. With unordered endpoints even the full ordered grade output leaves no nonconstant prior function on this orbit.')
 }
 if(page===9){
   let item=db.L[ix],{w}=item,d=sel,trace=[item.g],prev=255
   for(let e of w)trace.push(write(trace.at(-1),e))
   let replies=trace.map(g=>g.reduce((r,x,i)=>r+(B(d,x)<<i),0)),held=replies.slice(0,t+1).reduce((x,y)=>x&y,255)
   const [lost,girth]=t?item.record[t-1]:[0,0],pair=A(256).find(x=>F.Q[x]&&F.Q[x^d])
   lab(39,32,'RESIDENTS   /   PAIR '+pair+' AND '+(pair^d)+'   /   DIFFERENCE '+d)
   let n=w.length+1,dx=616/n
   replies.forEach((r,k)=>{let x=99+k*dx;prev&=r
      if(k%Math.ceil(n/17)===0||k===n-1&&n<32)mid(x+dx/2,61,k,k===t?red:gray,12)
      for(let i of I){
        let col=prev>>i&1?teal:r>>i&1?gold:faint
        box(x,73+30*i,dx-1,27,col,2,'data-k="'+k+'" opacity="'+(k>t?.27:1)+'"')
      }
   })
   for(let i of I)mid(65,91+30*i,i,ink,15)
   box(98+t*dx,70,dx+1,244,'none',2,'stroke="'+red+'" stroke-width="2.5"')
   lab(39,348,'ALL 255 DIFFERENCES    /    STILL HAVE A CONTINUOUS RESPONDER')
   ;[[0,0],...item.record].forEach(([l,k],i)=>{
      let x=99+dx*i
      box(x,365,dx-1,60,i>t?mist:'#f5ddd0',1,'data-k="'+i+'"')
      box(x,365+60*l/255,dx-1,60*(255-l)/255,i>t?'#c4d5d2':teal,1,'data-k="'+i+'"')
   })
   mid(57,373,255,gray,12);mid(57,425,0,gray,12)
   show('Can every resident lose the thread?','A teal resident still distinguishes the chosen pair at every cut so far. Gold means it can distinguish them now after an earlier gap. Select any cut to compare that pair with all 255 differences.',t?'Cut '+t+'  /  '+w[t-1]:'Initial','Columns · cuts from launch   /   rows · eight residents   /   pale · no separation','Every two neighbouring columns share a responder. At 24 hits all grades can be back at launch while every difference has lost its last continuous responder. The comparison values are calculated possibilities.',[['Answering now',total(I.map(i=>replies[t]>>i&1))],['Continuous',total(I.map(i=>held>>i&1))],['Lost overall',lost],['Min. weight',girth||'–']],select('ix',db.L.map(z=>z.name+' · '+z.w.length+' turns'))+slider('t','Cut',0,w.length)+detail(t,w.length)+slider('sel','Difference',1,255)+band(btn('First loss','ui(`t`,'+(item.record.findIndex(z=>z[0])+1)+')')+btn('End','ui(`t`,'+w.length+')'))+tip('Try Hidden, difference 22. Residents 0 and 1 take turns distinguishing grades 1 and 23. Undo restores every resident. The gap remains in the history.'),'A common responder for each possible pair persists through every cut exactly when effective arrows have no directed cycle. Min. weight is the smallest initial number of responders among lost differences. It is the shortest cycle length after expanding each incoming actor in the initial basis.')
 }
 if(!moving)$('aside').innerHTML=ctrl
 else {
   let tmp=document.createElement('aside');tmp.innerHTML=ctrl
   ;[...tmp.children].forEach((el,i)=>{if(el.tagName!=='INPUT')$('aside').children[i].replaceWith(el)})
 }
}
$('#chart').onclick=e=>{if(e.target.dataset.k!==undefined)ui('t',+e.target.dataset.k)}
function download(name,content,type){const el=document.createElement('a'),url=URL.createObjectURL(new Blob([content],{type}));el.href=url;el.download=name;el.click();setTimeout(()=>URL.revokeObjectURL(url),1500)}
$('#save').onclick=()=>download('observer54.json',JSON.stringify({S,db},null,2),'application/json')
$('#vector').onclick=()=>download('preservation-'+S.page+'.svg',$('svg').outerHTML,'image/svg+xml')
$('#reset').onclick=()=>reset()
document.addEventListener('keydown',e=>{if(['INPUT','SELECT'].includes(e.target.tagName))return;if(/^[1-9]$/.test(e.key))reset(+e.key);if(e.key.startsWith('Arrow')){let a=$('aside input');if(a){e.preventDefault();a.value=+a.value+(e.key==='ArrowRight'?1:-1);slide(a)}}})
reset()
