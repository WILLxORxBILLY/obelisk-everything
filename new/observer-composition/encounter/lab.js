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
function ui(key,k){if(key==='m')S.t=k?6:10;if(key==='bank')return reset(S.page,k);S[key]=k;render()}
function row(k,opts){return '<div class="row">'+opts.map(([name,v])=>'<button class="'+(S[k]===v?'on':'')+'" onclick="ui(\''+k+'\','+v+')">'+name+'</button>').join('')+'</div>'}
function slider(k,l,m,n){return '<label for="'+k+'">'+l+' · '+S[k]+'</label><input type="range" min="'+m+'" max="'+n+'" value="'+S[k]+'" id="'+k+'" oninput="slide(this)">'}
function slide(el){let x=el.id;S[x]=+el.value;render(true)}
const eq=t=>'<div class="equation">'+t+'</div>',tip=(t,w=false)=>'<div class="tip '+(w?'warn':'')+'">'+t+'</div>'
function show(name,lead,tag,legend,cap,stats,extra,why){
 $('#cap').textContent='Experiment '+pad(S.page)+'  /  '+names[S.page-1]+'   •   Bank '+b
 $('h1').textContent=name;$('#lead').textContent=lead;$('#tag').textContent=tag;$('#legend').textContent=legend
 $('.caption').textContent=cap;$('#why').textContent=why
 $('.read').innerHTML=stats.map(([x,y])=>'<div><small>'+x+'</small><b>'+y+'</b></div>').join('')
 ctrl='<h2>'+names[S.page-1]+'</h2><label>Installation</label>'+row('bank',[['E',0],['U',1],['U · V',2]])+extra
 $('#chart').innerHTML='<svg xmlns="http://www.w3.org/2000/svg" role="img" viewBox="0 0 760 456"><title>'+name+'</title><desc>'+cap+'</desc>'+s+'</svg>'
}

const names=['Live use','Proposals','Return','Bypass','Symmetry','Evidence','Cost','First hit']
const ix=x=>db.R.labels.indexOf(x),ip=(x,y)=>db.R.gram[ix(x)][ix(y)],parse=x=>x.split(' ').filter(Boolean),pair=e=>[+e[0],+e[1]],write=(v,e)=>step(v,pair(e))
const I=A(8),offers=I.flatMap(i=>I.filter(j=>j!==i).map(j=>''+i+j)),sumN=a=>a.reduce((p,q)=>p+q,0)
const graph=v=>v.map(x=>v.map(y=>B(x,y))),walks=M=>A(6).reduce((u,k)=>[...u,M.map(row=>sumN(row.map((x,j)=>x*u[k][j])))],[I.map(()=>1)])
const sig=(M,W,[i,j])=>[W[4][i],W[4][j],sum(M[i].map((q,k)=>q&M[j][k]))],grants=new Set(db.guard.map(z=>z.join()))
const test=(M,W,e)=>M[e[0]][e[1]]&&grants.has(sig(M,W,e).join())
const key=W=>I.map(i=>W.map(v=>v[i]).join('.')).sort().join('/')
const atlas=new Map(db.states.map(r=>[key(walks(graph(r.roster))),r]))
const trace=(v,w)=>{
 let sign=0,T=[{v,sign}]
 for(let e of w){
  let j=+e[1],u=write(v,e)
  sign^=(ip(v[j],u[j])<0)<<j
  T.push({v:u,sign});v=u
 }
 return T
}
const act=(name,fn)=>'<button onclick="'+fn+'">'+name+'</button>',nfmt=x=>x.toLocaleString('en-US')
function advance(e){S.seq.push(e);render()}
function retreat(e){if(e!==S.seq.at(-1))throw Error('Wrong reverse');S.seq.pop();render()}
function loadEdge(k){S.seq=parse(db.edge.words[b]).slice(0,k);render()}
function reset(page=8,bank=0){S={seq:parse(db.edge.words[['E','U','V'][bank]]).slice(0,-2),page,bank,t:10,m:0,route:[],note:'Try any off-diagonal square.',ix:0,attempts:0,count:11,more:0};render()}
function offer(e){
 let v=S.route.reduce(write,g),G=graph(v),W=walks(G)
 S.attempts++
 S.note=e.split('').join(' → ')+' · '+(test(G,W,e)?'hit and written':G[e[0]][e[1]]?'positive, refused':'silent, unchanged')
 if(test(G,W,e))S.route.push(e)
 render()
}
function loadRoute(n){S.route=parse(db.words[b]).slice(0,n);S.note='Loaded a legal prefix.';S.attempts=n;render()}
function strip(w,x,y,k,t){
 w.forEach((a,i)=>{box(x+i*k,y,k-4,30,i<t?ink:mist,3);mid(x+i*k+(k-4)/2,y+21,a,i<t?'white':gray,16)})
}
function render(moving=false){
 s='';b=['E','U','V'][S.bank];g=db.banks[b==='V'?'U':b]
 $('nav').innerHTML=names.map((t,i)=>'<button class="'+(S.page===i+1?'on':'')+'" onclick="reset('+(i+1)+',S.bank)"><i>'+pad(i+1)+'</i>'+t+'</button>').join('')
 let w=parse(db.words[b]),t=S.t,full=trace(g,w),e=w[10],p=w[0],cut=full[t],v=cut.v,G=graph(v),W=walks(G),r=atlas.get(key(W)),sliderT=slider('t','Positive hits',0,11)
 if(S.page===1){
  let bare=Array(3).fill([p,p[1]+p[0]]).flat(),u=S.m?bare:w,idx=Math.min(t,u.length),D=trace(g,u),val=D[idx].v
  lab(25,30,'HIT     PAIR');lab(183,30,'RECIPIENT GRADES    /    PHYSICAL SLOTS IN THIS CHART');lab(646,30,'PROBE '+e)
  I.forEach(i=>mid(193+54*i,61,i,gray,14))
  D.forEach(({v},k)=>{
   let y=88+30*k
   if(k===idx)box(18,y-20,720,28,'#d4eee9')
   mid(48,y,k,k===idx?teal:gray,14);mid(112,y,k?u[k-1].split('').join('→'):'start',ink,15)
   I.forEach(j=>{
    let x=193+54*j,changed=k&&D[k-1].v[j]!==v[j]
    if(changed)box(x-24,y-20,48,27,p.includes(j)?ink:gold)
    mid(x,y,v[j],changed?'white':v[j]===g[j]?gray:gold,16)
   })
   let B0=B(v[e[0]],v[e[1]])
   mid(685,y,B0?'hit':'miss',B0?teal:gray,15)
   box(18,y-20,720,28,'transparent',3,'data-k="'+k+'"')
  })
  if(S.m){lab(42,340,'THE ENTIRE CUT RETURNS');text(42,377,'The two recipients traversed opposite-sheet loops. No grade retains the fact.',ink,17);text(42,410,'Any new decision would need information outside this restored cut.',red,17)}
  show('Can the return change the next hit?','Read each pair as actor then recipient. Step through the same six pair hits alone, or let the other residents interact between them.',S.m?'Isolated exchange':'Collective service','Navy · first pair     /     ochre · other write     /     right · raw test for next use',S.m?'The final ordered tuple equals the launch. Any common continuation receives the same input.':'At hit ten both initial partners have returned. A formerly silent proposal is now both incident and admitted. Its effect is visible at hit eleven.',[['Hits',idx],['Changed',val.filter((x,i)=>x!==g[i]).length],['Use',e],['Incidence',B(val[e[0]],val[e[1]])]],row('m',[['Coupled',0],['Isolated',1]])+slider('t','Cut after hit',0,u.length)+eq('T(x,y) = y + B(x,y)x')+tip('Select a table row to inspect that cut. U · V uses an opening with four common neighbours. The same rule handles all three types.'),'This is a path through the service. The next panel lets you replace the proposals. The isolated path uses bare F18 and can leave the service.')
 }
 if(S.page===2){
  let v=S.route.reduce(write,g),M=graph(v),W=walks(M),z=atlas.get(key(W)),ok=offers.filter(a=>test(M,W,a)),f=ok.filter(a=>atlas.get(key(walks(graph(write(v,a))))).level>z.level)
  lab(42,31,'ACTOR ↓     RECIPIENT →');lab(461,31,'AVAILABLE DIRECTED HITS')
  I.forEach(i=>{mid(86+44*i,62,i,gray);mid(39,97+44*i,i,gray)
   I.forEach(j=>{
    let a=''+i+j,c=i===j?'#fffcf6':f.includes(a)?teal:ok.includes(a)?ink:M[i][j]?'#ecd6c6':faint
    box(65+44*j,71+44*i,40,40,c,4,i===j?'':'data-e="'+a+'"')
    mid(85+44*j,97+44*i,i===j?'·':f.includes(a)?'+':ok.includes(a)?'−':M[i][j]?'×':'0',ok.includes(a)?'white':M[i][j]?red:gray,18)
   })
  })
  ok.forEach((a,i)=>{let x=462+i%5*52,y=56+Math.floor(i/5)*39;box(x,y,45,33,f.includes(a)?teal:ink,5,'data-e="'+a+'"');mid(x+22,y+22,a,'white',16)})
  lab(462,390,'SHAPE  '+z.lane+' / '+z.level+'    PAIR PROGRESS  '+z.principal)
  text(462,423,S.note,ink,15)
  show('Choose any proposal','Select a directed contact. The current eight grades determine whether it writes. Even a refused positive proposal counts as an attempt.','Live simulation','+ advance     /     − inverse     /     × refused hit     /     0 silent','Every positive edge can be undone. There is no obligation to make progress. The matrix is recomputed after each actual change.',[['Level',z.level],['Allowed',ok.length],['Attempts',S.attempts],['Writes',S.route.length]],'<div class=row>'+act('Launch','loadRoute(0)')+act('At ten','loadRoute(10)')+act('Undo last','if(S.route.length)offer(S.route.at(-1))')+'</div>'+eq('Accept a hit if its two fourth walk counts and common-neighbour parity occur in the 65 triples.')+tip('Any opening arrow is valid. Try an inverse, a repeated proposal or a different route. The + and − labels describe direction after the fact.')+'<label>Committed path</label><div class=seq>'+(S.route.join(' ')||'Empty')+'</div>','The first pair and level are audit outputs. The decision itself uses the triple and incidence only. Input slots are display coordinates. Nothing chooses a physical contact for you.')
 }
 if(S.page===3){
  let rec=W[6].map(x=>db.marks.includes(x)),audit=v.map((x,i)=>x===g[i]&&!!(cut.sign>>i&1))
  lab(28,33,'SLOT   GRADE');lab(192,33,'SIX-STEP WALKS FROM EACH RESIDENT');lab(570,33,'COUNT     RETURN')
  I.forEach(i=>{
   let y=73+i*43,c=rec[i]?teal:v[i]===g[i]?ink:gold
   mid(45,y,i);mid(113,y,v[i],c)
   box(173,y-16,358,19,faint);box(173,y-16,358*W[6][i]/Math.max(...W[6]),19,c)
   mid(588,y,nfmt(W[6][i]),c,16);mid(687,y,audit[i]?'odd':v[i]===g[i]?'even':'away',c,16)
  })
  strip(w,34,409,63,t)
  show('Read the return without a sign sensor','Count length-six walks from one resident on the current graph. Fifteen exact counts identify returns on the opposite sheet throughout this service.','Derived audit','Teal · odd return     /     navy · even return     /     ochre · away from launch','Bars are scaled to the current maximum. The right column is computed independently by transporting along the grade path. Both tests agree on every reachable graph.',[['Level',t],['Pair hits',r.principal],['Odd returns',rec.filter(Boolean).length],['Disputes',rec.filter((x,i)=>x!==audit[i]).length]],sliderT+eq('w₀ = 1 &nbsp; · &nbsp; wᵣ₊₁ = M wᵣ')+tip('At lengths 1 to 5 there are respectively 5, 11, 12, 6 and 1 ambiguous values. At length 6 there are none.')+'<label>Accepting counts</label><div class=seq>'+db.marks.join(' · ')+'</div>','The root table is used here solely to audit returned grades. Multiplying a root by −1 changes the signs of adjacent steps together on any closed walk. The reported return is gauge independent.')
 }

 if(S.page===4){
  let alt=parse(db.bypass[b]),T=trace(g,alt),U=T.at(-1),V=full[10],ids=I.filter(i=>(U.sign^V.sign)>>i&1)
  ;[w.slice(0,10),alt].forEach((a,k)=>{
   let y=39+125*k,D=k?T:full
   lab(31,y,k?'B   /   SHORTER RAW WORD':'A   /   ADMITTED RETURN',k?red:teal)
   a.forEach((o,i)=>{
    let M=graph(D[i].v),x=32+69*i,ok=test(M,walks(M),o)
    box(x,y+16,63,40,ok?ink:red);mid(x+31,y+42,o,'white',19)
   })
  })
  lab(34,264,'ENDPOINTS    /    GRADES MATCH IN ALL EIGHT SLOTS')
  ;[V,U].forEach((z,k)=>{mid(52,307+35*k,k?'B':'A');z.v.forEach((x,i)=>mid(141+i*78,307+35*k,x,ink,18))})
  line(23,361,736,361,'#bdd0c9')
  mid(53,407,'Δ',red,20)
  I.forEach(i=>{let x=141+i*78;box(x-31,376,62,47,ids.includes(i)?red:faint);mid(x,406,ids.includes(i)?'odd':'0',ids.includes(i)?'white':gray,17)})
  show('A perfect endpoint can hide a bypass','Remove enough service checks and a shorter positive word reproduces all eight final grades. The two routes disagree on both returned partners.','Adversarial control','Rust · outside the triple rule at this step     /     Δ · relative lift at the same grade','A red step still executes as a raw turn in the bypass. Once it leaves the admitted service, later steps are shown against the same mathematical predicate without a reachability promise.',[['A hits',10],['B hits',alt.length],['Equal grades',V.v.filter((x,i)=>x===U.v[i]).length],['Odd slots',ids.join(', ')]],eq('Equal ordered grades imply equal futures for every common grade-only continuation.')+tip('Even in U, adding just 20 after 01 reaches the same grades as 02 26 20 02 21 20 02 06. Their lifts differ at 0 and 2.',true)+tip('Change bank to compare three distinct bypasses.'),'Both words are evaluated at their actual grades. The two transports are compared at a common endpoint. Only the admitted history theorem can interpret the terminal statistic as a return.')
 }
 if(S.page===5){
  let ps=db.pairs[b],a=ps[S.ix],q=write(write(g,p),a),u=write(write(g,a),p)
  const node=(x,y,c,title,v)=>{box(x-160,y-36,320,72,c);mid(x,y-8,title,'white',15);mid(x,y+19,v.join('  '),'white',14)}
  ;[[380,72,192,210],[380,72,568,210],[192,210,380,360],[568,210,380,360]].forEach(([x,y,z,r],i)=>{
    line(x,y,z,r,i===0||i===3?teal:gold,3)
    let X=(x+z)/2,Y=(y+r)/2
    box(X-25,Y-15,50,30,mist);mid(X,Y+6,[p,a,a,p][i],i===0||i===3?teal:gold,18)
  })
  node(380,64,ink,'SAME LAUNCH',g)
  node(192,210,teal,'FIRST '+p,write(g,p))
  node(568,210,gold,'FIRST '+a,write(g,a))
  node(380,362,ink,'SAME ENDPOINT',q)
  mid(380,434,'Omitted resident '+a[1]+'    /    symmetry exchanges '+p[1]+' ↔ '+a[1],red,16)
  show('Why every resident matters','Suppose the opening witness could ignore one resident. A symmetry carries that witness to a second grant. Each survives the other write.','Lower bound','Two execution orders     /     equal grades and transports     /     different first pairs','A permission rule that preserves the first pair must break this square. The constructed rule admits either opening and prevents the ambiguous continuations.',[['Opening',p],['Opponent',a],['Omitted',a[1]],['Equal slots',q.filter((x,i)=>x===u[i]).length]],slider('ix','Opponent index',0,ps.length-1)+eq('Tₐ Tᵦ = Tᵦ Tₐ on these disjoint writes')+tip('The two actors may coincide. Each recipient is distinct from the other actor. Select an opponent to move the omitted resident.')+tip('This bound applies to services requiring first-pair recovery. A weaker demand can forget the order.',true),'Any actual positive witness insensitive to the specified write suffices for the contradiction. This is a counterfactual model of two grants. It makes no assumption that the constructed policy grants both orders.')
 }
 if(S.page===6){
  let z=db.witness[b],omit=z.ids[S.ix],rival=z.rivals[omit],key0=db.edges[omit].join('')
  ;[z.cut,rival].forEach((M,n)=>{
   let x=48+374*n
   lab(x,33,n?'REFUSED HIT':'OPENING GRANT',n?red:teal)
   I.forEach(i=>{
    mid(x-19,100+39*i,i,gray,13);mid(x+17+39*i,65,i,gray,13)
    I.forEach(j=>{
     let h=db.edges.findIndex(([a,c])=>i===a&&j===c||i===c&&j===a),k=z.ids.indexOf(h),bit=(M>>h)&1
     if(h<0)return
     box(x+39*j,75+39*i,35,35,h===omit?red:k>=0?teal:faint,4,k>=0?'data-k="'+k+'"':'')
     mid(x+17+39*j,99+39*i,bit,k>=0?'white':gray,15)
    })
   })
  })
  mid(380,426,'Selected '+key0+'    /    '+(z.ids.length-1)+' other readings match    /    pair 01 hits in both',ink,16)
  show('Delete one reading','Each highlighted entry has its own concrete rival. Remove that reading and the other selected answers admit a refused positive contact.','Exact certificate','Green · retained comparison     /     rust · deleted comparison     /     gray · unobserved','Positions 0 and 1 are the proposed endpoints. Both matrices come from the declared support. The lower bound separately searches all smaller sets of readings.',[['Minimum',z.ids.length],['Deleted',key0],['Rivals','451,935'],['Residents',8]],slider('ix','Deleted entry index',0,z.ids.length-1)+tip('Select a green cell to expose the refusal it excludes. The remaining unobserved cells may differ.')+eq('Chart order<br>'+z.order.join(' &nbsp; '))+tip('The pair is promised positive. Finding the certificate and installing the test are extra costs.',true),'The right-hand matrix was selected by enumerating all rooted refusals on the 35 shapes. Each answer is the incidence of one unordered pair. The exact search branches on an uncovered difference set.')
 }
 if(S.page===7){
  let q=S.count+S.more,tar=db.native[b+'FusedUse']
  lab(34,38,'A PROPOSAL    /    RECOMPUTE ON ACTUAL OPERANDS')
  ;[['8 live grades','current ordered proposal',ink],['28 pair incidences','grade-valued relay',teal],['2 walk counts + parity','14 selected bit positions',teal],['1 gated turn','write or hold recipient',ink]].forEach(([title,body,c],i)=>{
   let y=71+i*81
   if(i)line(190,y-29,190,y,c,2)
   box(33,y,315,61,c);mid(190,y+24,title,'white',16);mid(190,y+46,body,'white',14)
  })
  lab(396,92,'EXPRESSION RESULTS')
  ;[['turn',2412,teal],['other',4618,gold]].forEach(([title,k,c],i)=>{
   let y=145+i*86
   text(397,y,title,c,17);text(716,y,nfmt(k*q),c,21,'end',600,'monospace');box(396,y+14,320,14,faint);box(396,y+14,320*k/4618,14,c)
  })
  lab(396,312,'NAMED-VALUE PEAK    /    ONE OUTPUT')
  text(394,362,tar.peak,ink,46,'start',600,'Georgia');text(490,359,'live grade values',gray,18)
  line(33,398,719,398,'#bdd0c9')
  lab(34,430,'NO SIGN INPUT   /   NO PERSISTENT ROLE ADDED   /   SCRATCH CHARGED',red)
  show('Price the controller separately','Count a fresh compiled expression for every proposed contact. Retries and refusals cost the same here. The finite access rule supplies no bound on retries.','Source accounting','Straight-line implementation     /     7,030 grade operations per attempt','The named-value peak is measured for the actual one-output program. Keeping the other seven outputs may require up to seven additional values. Physical wiring and uncomputation remain open.',[['Hits',S.count],['Attempts',q],['Results',nfmt(q*7030)],['Peak',tar.peak]],row('count',[['Return',10],['Use',11],['Undo',22]])+slider('more','Additional refusals',0,100)+tip('The first rule has 27 native controls and 167 reversed judgments. The full circuit was separately checked on 1,960 proposals.')+tip('These costs belong to one construction. They are upper bounds on expression size.',true),'Each invocation uses a common grade term. The source program expresses live operand sharing. It does not entail physical installation, arbitrary routing after authorization or eventual invocation.')
 }
 if(S.page===8){
  let H=db.edge,word=parse(H.words[b]),n=word.length-1
  let tape=S.seq,D=trace(g,tape),current=D.at(-1).v,G=graph(current),W=walks(G),k=tape.length
  let sets=[H.forward,H.reverse].map(seq=>new Set(seq.map(x=>x.slice(0,2).join())))
  let [F,P]=sets.map(z=>offers.filter(a=>G[a[0]][a[1]]&&z.has([W[4][a[0]],W[4][a[1]]].join())))
  let leaf=[...tape],u=current
  for(let z=0;z<14;z++){
   let M=graph(u),q=walks(M),possible=offers.filter(a=>M[a[0]][a[1]]&&sets[0].has([q[4][a[0]],q[4][a[1]]].join()))
   if(!possible.length)break
   let o=possible.includes(word[leaf.length])?word[leaf.length]:possible[0]
   leaf.push(o);u=write(u,o)
  }
  let testE=leaf.at(-1),[x,y]=pair(testE),N=leaf.length-1,T=trace(g,leaf),last=leaf[N-1],witness=leaf.slice(0,-1).filter(a=>!leaf[0].includes(a[1])).reduce(write,g)
  lab(26,32,'FIRST RAW INCIDENCE   /   '+x+' → '+y);lab(543,32,'RETURN AT '+N)
  let sx=48,dx=655/(N+1)
  T.forEach(({v},i)=>{
   let X=sx+i*dx,h=B(v[x],v[y])
   if(i===k)box(X-21,51,42,176,'#dbebe5')
   if(i){let old=T[i-1].v;line(X-dx,159-70*B(old[x],old[y]),X,159-70*h,i===N?gold:teal,3)}
   dot(X,159-70*h,6,i===k?red:teal)
   mid(X,159-70*h-17,h,i===k?red:teal,16)
   mid(X,193,i?leaf[i-1]:'–',i<=k?ink:gray,15);mid(X,216,i,gray,13)
  })
  line(25,245,732,245,'#b7ccc7')
  lab(27,276,'CURRENT GRADE ROSTER     /     FOURTH WALK COUNTS BELOW')
  I.forEach(i=>{
   let X=68+89*i,c=i===x||i===y?teal:ink
   mid(X,308,i,gray,13);box(X-39,318,78,36,c)
   mid(X,342,current[i],'white',17);mid(X,379,W[4][i],c,16)
  })
  lab(29,425,'WITHOUT THE SIX   /   '+witness[x]+' → '+witness[y]+'   /   B = '+B(witness[x],witness[y]),red)
  lab(541,425,'USE   '+T[N].v[y]+' → '+T[N+1].v[y])
  let buttons=F.map(a=>act(a,'advance(`'+a+'`)')).join('')
  show('The sixth hit switches on a contact','Follow the green path or choose a different advance. All earlier cuts on the reduced path miss. The return itself makes the next ordinary turn effective.','First activation','Upper row · actual B on indicated pair     /     lower rows · actor and recipient, then depth','Green band marks the current cut. Future steps are one possible continuation. The backward offer is computed from current grades alone. The plot retains a path solely for inspection.',[['Depth',k],['Raw B',G[x][y]],['Advance',F.length],['Undo',P[0]||'none']],'<div class=row>'+act('Start','loadEdge(0)')+act('Before','loadEdge('+(n-1)+')')+act('Return','loadEdge('+n+')')+'</div><label>Forward offers</label><div class=row style="max-height:124px;overflow:auto">'+(buttons||'Leaf reached')+'</div><label>Reverse from live counts</label><div class=row>'+(P.length?act('Undo '+P[0],'retreat(`'+P[0]+'`)'):'At launch')+'</div>'+eq('B('+T[N-1].v[x]+', '+T[N-1].v[y]+') = 0<br>B('+T[N].v[x]+', '+T[N].v[y]+') = 1')+tip('Every noninitial cut has one parent. Choose Start to explore all openings. The launch and first choices determine the final probe.'),'This is the separate 73-pair rule. The display follows a single path, keeping a chart for the viewer. Forward and backward permissions are disjoint tables of paired four-step walk counts. Each direction still needs an actual proposal. The continuous programs at 7,151 expression results per proposal reach a peak of 168 named values.')
 }
 if(!moving)$('aside').innerHTML=ctrl
 else{
  let tmp=document.createElement('aside');tmp.innerHTML=ctrl
  ;[...tmp.children].forEach((el,i)=>{if(el.tagName!=='INPUT')$('aside').children[i].replaceWith(el)})
 }
}
$('#chart').onclick=e=>{let z=e.target.dataset;if(z.e!==undefined)offer(z.e);if(z.k!==undefined)ui(S.page===1?'t':'ix',+z.k)}
function download(name,content,type){const el=document.createElement('a'),url=URL.createObjectURL(new Blob([content],{type}));el.href=url;el.download=name;el.click();setTimeout(()=>URL.revokeObjectURL(url),1500)}
$('#save').onclick=()=>download('observer51.json',JSON.stringify({S,db},null,2),'application/json')
$('#vector').onclick=()=>download('encounter-'+S.page+'.svg',$('svg').outerHTML,'image/svg+xml')
$('#reset').onclick=()=>reset()
document.addEventListener('keydown',e=>{if(['INPUT','SELECT'].includes(e.target.tagName))return;if(/^[1-8]$/.test(e.key))reset(+e.key,S.bank);if(e.key.startsWith('Arrow')){let a=$('aside input');if(a){e.preventDefault();a.value=+a.value+(e.key==='ArrowRight'?1:-1);slide(a)}}})
reset()
