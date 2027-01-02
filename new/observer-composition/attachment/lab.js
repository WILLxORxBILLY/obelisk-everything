'use strict'
const $=s=>document.querySelector(s),teal='#007e71',ink='#12313e',gray='#5f7278',gold='#bc721b',red='#be4e28',faint='#e7efeb',mist='#f6f3eb'
let S={},s='',g,b,ctrl
const A=n=>Array.from({length:n},(_,i)=>i),sum=a=>a.reduce((a,b)=>a^b,0),mask=(m,a)=>sum(a.filter((x,i)=>(m>>i)&1)),B=(a,b)=>sum(A(8).map(i=>((mask(a,db.rows)&b)>>i)&1)),turn=(a,b)=>b^(B(a,b)*a),step=(v,[i,j])=>v.map((z,k)=>k===j?turn(v[i],z):z)
const L=(v,z)=>sum(v.filter(x=>B(z,x))),stamp=v=>{let x=L(v,sum(v)),y=L(v,x);return [x,y^L(v,y)]},tag=(v,k)=>k.reduce((t,x,i)=>t+(B(x,v)<<i),0)
const pad=i=>String(i).padStart(2,'0'),bin=(m,k=5)=>m.toString(2).padStart(k,'0'),path=(v,str)=>[...str].reduce((x,l)=>step(x,db.menu[l]),v)
const duo=[[1,3],[0,2]],offers=[[0,0],...A(8).flatMap(i=>A(8).filter(j=>j!==i).map(j=>[i,j]))]
const term=v=>{let d=v.map(a=>v.filter(x=>B(a,x)).length).sort(),t=0;for(let i=0;i<8;i++)for(let j=0;j<i;j++)for(let k=0;k<j;k++)t+=B(v[i],v[j])*B(v[i],v[k])*B(v[j],v[k]);return [d.join(''),t]}
function seed(v,i,j){
 let h=step(v,i),z=step(h,j),q=[sum(h),sum(z)]
 while(q.length<8)q.push(L(z,q[q.length-2]))
 let e=[B(q[2],q[7]),B(q[0]^q[4],q[1]^q[7])],ok=e[0]*e[1]
 return {h,z,q,e,ok,r:[3,33,105,201].map(m=>ok*mask(m,q)),k:[105,227,61,197,153].map(m=>ok*mask(m,q))}
}
function walk(v,omit){
 let {z,k,r}=seed(v,...duo),ok=1,h=0,l=0,raw=0
 let a=[{z,k,r,ok,h,l,raw}]
 for(let [i,c]of [...db.route].entries()){
  const [u,w]=db.menu[c]
  let auth=ok&&(i!==66||h&&!l)
  let o=z.map(x=>i+1===omit?x:turn(auth&&tag(x^z[w],k)===0?z[u]:0,x))
  let p=stamp(o),tests=db.pair.checks[i],fails=tests.filter(([t,m,e])=>B(k[t],p[m])!==e)
  ok*=+!fails.length
  if(i===26){
    h=B(o[3],mask(12,k));l=h*B(o[2]^o[3],mask(11,k));raw=h-2*l
  }
  a.push({z:o,k,r,ok,h,l,raw,p,tests,fails,c,u,w,old:z})
  z=o
 }
 return a
}
function exit(v){
 let d=sum(v)^L(v,sum(v)),even=v.filter(x=>!B(x,sum(v)))
 let a=v.find(x=>(x^L(v,L(v,x)))===d&&even.some(y=>B(x,y)))||0
 return {d,a,even,z:L(v,a)^d}
}
function box(x,y,w,h,c=mist,r=5,attr=''){s+='<rect x="'+x+'" y="'+y+'" width="'+w+'" height="'+h+'" fill="'+c+'" rx="'+r+'" '+attr+'/>'}
function line(x,y,u,v,c=gray,w=1,style=''){s+='<line x1="'+x+'" y1="'+y+'" x2="'+u+'" y2="'+v+'" stroke="'+c+'" stroke-width="'+w+'" '+style+'/>'}
function dot(x,y,r,c){s+='<circle cx="'+x+'" cy="'+y+'" r="'+r+'" fill="'+c+'"/>'}
function text(x,y,t,c=ink,size=15,align='start',weight=500,font='Arial'){s+='<text x="'+x+'" y="'+y+'" fill="'+c+'" font-family="'+font+'" font-size="'+size+'" text-anchor="'+align+'" font-weight="'+weight+'">'+t+'</text>'}
function lab(x,y,t,c=teal){text(x,y,t,c,13,'start',600,'monospace')}
function mid(x,y,t,c=ink,size=16){text(x,y,t,c,size,'middle',600,'monospace')}
function grid(x,y,v,k,n,active=teal){A(n).forEach(i=>{let a=(v>>(n-1-i))&1;box(x+i*k,y,k-3,k-3,a?active:faint,3);mid(x+i*k+k/2-1,y+k*.65,a,a?'white':gray,k*.48)})}
function wire(v,cx,cy,rad,ac=0,re=0,ev=[],spin=0){
 let p=A(8).map(j=>[cx+rad*Math.cos(Math.PI*(j*.25-.5+spin)),cy+rad*Math.sin(Math.PI*(j*.25-.5+spin))])
 v.forEach((x,i)=>v.slice(0,i).forEach((y,j)=>{if(B(x,y))line(...p[i],...p[j],x===ac||y===ac?teal:'#b2c2c2',x===ac||y===ac?2.8:1.8)}))
 v.forEach((x,i)=>{let [u,w]=p[i];if(ev.includes(x))dot(u,w,24,gold);dot(u,w,20,x===ac?teal:x===re?red:ink);mid(u,w+5,x,'white',14)})
}
function ui(key,k){S[key]=k;render()}
function row(k,opts){return '<div class="row">'+opts.map(([name,v])=>'<button class="'+(S[k]===v?'on':'')+'" onclick="ui(\''+k+'\','+v+')">'+name+'</button>').join('')+'</div>'}
function slider(k,l,m,n){return '<label for="'+k+'">'+l+' · '+S[k]+'</label><input type="range" min="'+m+'" max="'+n+'" value="'+S[k]+'" id="'+k+'" oninput="slide(this)">'}
function slide(el){let x=el.id;S[x]=+el.value;render(true)}
const eq=t=>'<div class="equation">'+t+'</div>',tip=(t,w=false)=>'<div class="tip '+(w?'warn':'')+'">'+t+'</div>'
function pick(k,title){return '<label for="'+k+'">'+title+'</label><select style="width:100%" id="'+k+'" onchange="ui(\''+k+'\',+this.value)">'+offers.map(([i,j],l)=>'<option value="'+l+'" '+(S[k]===l?'selected':'')+'>'+(l?i+' → '+j:'Idle')+'</option>').join('')+'</select>'}
const idx=(i,j)=>offers.findIndex(([u,v])=>i===u&&j===v)
const names=['Two contacts','Last cut','Inversion','Route','Return','Attachment','Proof map']
function reset(i=1,bank=0){S={page:i,bank,i:idx(1,3),j:idx(0,2),k:idx(2,3),angle:0,t:27,omit:0,scenario:0,mode:0};render()}
function show(name,lead,tag,legend,cap,stats,extra,why){
 $('#cap').textContent='Experiment '+pad(S.page)+'  /  '+names[S.page-1]+'   •   Bank '+b
 $('h1').textContent=name;$('#lead').textContent=lead;$('#tag').textContent=tag;$('#legend').textContent=legend
 $('.caption').textContent=cap;$('#why').textContent=why
 $('.read').innerHTML=stats.map(([x,y])=>'<div><small>'+x+'</small><b>'+y+'</b></div>').join('')
 ctrl='<h2>'+names[S.page-1]+'</h2><label>Installation</label>'+row('bank',[['E',0],['U',1]])+extra
 $('#chart').innerHTML='<svg xmlns="http://www.w3.org/2000/svg" role="img" viewBox="0 0 760 456"><title>'+name+'</title><desc>'+cap+'</desc>'+s+'</svg>'
}
function setPair(i,j){S.i=idx(...i);S.j=idx(...j);render()}
function render(moving=false){
 b=S.bank?'U':'E';g=db.banks[b];s=''
 $('nav').innerHTML=names.map((t,i)=>'<button class="'+(S.page===i+1?'on':'')+'" onclick="reset('+(i+1)+',S.bank)"><i>'+pad(i+1)+'</i>'+t+'</button>').join('')
 let {e,ok,r,q,z,k,h}=seed(g,offers[S.i],offers[S.j])
 const args='<div class="row"><button onclick="setPair(...duo)">DA</button><button onclick="setPair(duo[1],duo[0])">AD</button><button onclick="setPair(duo[0],duo[0])">DD</button></div>'+pick('i','First offer')+pick('j','Second offer')
 if(S.page===1){
  lab(24,32,'MOMENTS  /  GRADE IN BINARY');lab(457,32,'PAIRINGS   B(qᵢ, qⱼ)')
  q.forEach((v,i)=>{
   let y=61+i*42;mid(42,y+21,'q'+i);grid(72,y,v,32,8,i%2?ink:teal);mid(369,y+21,v)
   grid(450,y,parseInt(q.map(u=>B(v,u)).join(''),2),35,8,teal)
  })
  line(409,48,409,396,'#b2c2c2');lab(24,430,'EVEN ROWS  /  FIRST SUM');lab(272,430,'ODD ROWS  /  FINAL SUM',ink);lab(532,430,'DARK TILE  /  ONE')
  show('Two encounters assign the roles','Keep one sum after the first offer. Apply the final roster’s operator to both sums three times.','Ordered acquisition','No position labels enter the recognizer  /  most significant bit at left','Select DA and AD. Both pass and produce the same final stock, yet the first sum changes and the recovered roles exchange.',[['First sum',q[0]],['Last sum',q[1]],['Tests',e.join(' · ')],['Decision',ok?'Accept':'Refuse']],args+eq('B(q₂, q₇) = '+e[0]+'<br>B(q₀ + q₄, q₁ + q₇) = '+e[1])+tip(ok?'P₀, P₁, X₀, Y₀ = '+r.join(', ')+'. The order comes from the offers.':'All working grades are zero. The next turn is disabled.',!ok),'Slot numbers select a counterfactual history in this lab only. The decoder sees s₁ and the unordered second roster. Two tests are minimal among final pairings of linear combinations of these eight moments.')
 }else if(S.page===2){
  let [deg,t]=term(z),[d2,t2]=term(step(step(g,offers[S.j]),offers[S.i]))
  let rev=seed(g,offers[S.j],offers[S.i])
  for(let [i,v]of [z,rev.z].entries()){
   let c=191+i*378
   lab(c-137,32,i?'REVERSED OFFERS':'SELECTED OFFERS')
   wire(v,c,201,122)
   mid(c,371,i?d2:deg);mid(c,395,(i?t2:t)+' triangles',gray,14)
   mid(c,427,'Roles  '+(i?rev.r:r).join(' / '),i?red:teal,15)
  }
  line(380,25,380,432,'#b2c2c2')
  show('The final graph forgets order','Degrees and triangles identify valid openings within two offers. Their order can remain invisible.','Terminal test','Edges are positive pairings  /  nodes show current grades','DA and AD commute on the stock. The correct orientation is different even though all eight final grades agree.',[['Degrees',deg],['Triangles',t],['Same exit',z+''===rev.z+''?'Yes':'No'],['Order',r+''===rev.r+''?'Same code':'Different']],args+eq('E · 33444444 with 6 triangles<br>U · 44445566 with 16 triangles')+tip('These statistics recognize validity. To recover order, carry a grade across the cuts.'),'The alternative order need not be a valid launch for arbitrary offers. The two listed degree and triangle pairs exclude all 33 wrong classes in the exhaustive two-offer experiment.')
 }else if(S.page===3){
  let v=step(g,offers[S.k]),{a,d,even,z:y}=exit(v)
  wire(v,207,220,158,a,y,even,S.angle/100)
  lab(426,43,'v     v + L²v     HITS EVEN?')
  v.forEach((x,i)=>{
   let t=62+41*i
   box(414,t,321,37,x===a?'#c0e7dd':mist)
   mid(443,t+24,x);mid(530,t+24,x^L(v,L(v,x)),x===a?teal:ink)
   mid(646,t+24,even.some(w=>B(x,w))?'yes':'—',x===a?teal:gray)
  })
  lab(30,435,'TEAL  /  ACTOR');lab(222,435,'RUST  /  NEW RECIPIENT',red);lab(514,435,'GOLD RIM  /  EVEN',gold)
  show('One cut remembers a hit','No earlier copy enters this calculation. The change breaks a self-inverse relation of the opening graph.','One offer only','Find the row equal to the defect that also meets an even vertex','The actor is unique for a hit. Apply its turn again on the recovered new recipient to restore the opening.',[['Defect',d],['Actor',a||'—'],['Written',y||'—'],['Prior',a^y||'—']],pick('k','Offer')+slider('angle','Rotate graph',0,200)+eq('d = s + Ls<br>v + L²v = d<br>New recipient = Lv + d')+tip(a?'The reconstruction is equivariant. Vertex locations are for display only.':'No effective hit. Idle and a silent request agree.',!a),'The promised opening has G² = I and no isolated two-vertex component. An isolated edge, a second unobserved change or an arbitrary fabricated cut breaks this inference.')
 }else if(S.page===4||S.page===5){
  let route=walk(g,S.omit),t=S.t,cut=route[t],v=cut.z,pre=cut.old||v,R=cut.k
  const knobs=slider('t','After acquisition · call',0,67)+row('t',[['Undo',2],['Read',27],['Restore',66],['Use',67]])+slider('omit','Omit call · 0 for none',0,67)+row('omit',[['None',0],['Early',9],['Read',27]])
  if(S.page===4){
   lab(24,32,'GRADE');lab(157,32,'FIVE EARNED PAIRINGS');lab(447,32,'OFFER');lab(639,32,'RESULT')
   pre.forEach((x,i)=>{
    let y=54+46*i,on=x!==v[i],actor=i===cut.u
    box(18,y,721,43,on?'#efe3ce':actor?'#d4eee6':mist)
    mid(61,y+27,x);grid(155,y+3,tag(x,R),39,5,actor?teal:ink)
    mid(475,y+26,actor?'actor':i===cut.w?'target':'·',actor?teal:gray)
    line(536,y+21,609,y+21,on?gold:gray,on?3:1)
    mid(675,y+27,v[i],on?gold:ink,18)
   })
   lab(25,447,'K   /   '+R.join('   ·   '));lab(473,447,'MATCH ONLY ON FIVE BITS')
   show('Select the next live operand','Five grades carried from acquisition distinguish every active value from the spectators.','Roster may shuffle','Rows use a common display order  /  the circuit applies the selector to every grade','Only the matching grade receives a nonzero actor on an enabled step. The tracker updates by the change of roster sum.',[['Call',t+' / 67'],['Letter',cut.c||'—'],['Panel',cut.tests?.length||0],['Valid',cut.ok?'Yes':'No']],knobs+tip(cut.ok?'The five probes are formed by masks 105, 227, 61, 197 and 153.':'The verifier has gone dark. Further issues are blocked.',!cut.ok),'Roles are logical requests. Even choosing the correct pair never ensures a real operation occurs. An omission here is applied to a single actual post-cut. The last letter is gated by the verified positive reading.')
  }else{
   lab(27,32,'67 OPPORTUNITIES   /   ORDER AFTER THE TWO OPENING OFFERS')
   route.slice(1).forEach((x,i)=>{
    const u=26+(i%17)*42,y=52+Math.floor(i/17)*55
    box(u,y,37,49,x.ok?(i+1<=t?teal:'#e0ece7'):(i+1<=t?red:'#f4e3d8'),4,'data-k="'+(i+1)+'"')
    if(i+1===t)box(u,y-5,37,4,ink)
    mid(u+18,y+18,i+1,i+1<=t?'white':gray,11);mid(u+18,y+38,x.c,i+1<=t?'white':ink,17)
   })
   ;[[2,'Recover opening'],[27,'Read sign'],[66,'Restore'],[67,'Reuse']].forEach(([i,label],j)=>{
    let x=26+180*j,st=route[i],use=i<=t
    box(x,294,168,125,use?st.ok?ink:'#853b27':mist)
    text(x+11,322,label,use?'white':ink,16,'start',600)
    mid(x+84,363,use?st.ok?'PASS':'CLOSED':'···',use?'white':gray,21)
    mid(x+84,394,'call '+i,use?'white':gray,13)
   })
   let live=t<27?'Pending':cut.ok?(cut.raw>0?'+1':cut.raw):'Invalid'
   show('A sign that can act again','Select a call. An omitted transition kills the validity grade, even if a stale calculation appears positive.','First deviation','Select a letter to advance  /  teal verified  ·  rust refused  ·  pale future','After call 66 the opening is restored on success. The last turn needs both a positive reading and the unbroken verification record.',[['Call',t+' / 67'],['Raw sign',t<27?'—':cut.raw],['Certified',live],['At start',v+''===g+''?'Yes':'No']],knobs+tip('Validity is a separate grade. Returning two zeros on rejection must never be read as a valid dark answer.',!cut.ok),'The timeline uses the two-contact circuit. Each of 67 post-cuts is tested on a minimum subset of ten possible pairings. A raw sign during a fault has no evidential meaning. Only the returned, gated code is released.')
  }
 }else if(S.page===6){
  let mode=S.scenario,real=g,ghost=g,valid=true,first=0,H=[],trace=[]
  for(let t=0;t<64;t++){
   let p=db.menu[db.route[t+2]]
   if(mode<2&&!(mode===1&&t===24))real=step(real,p)
   ghost=step(ghost,p)
   let delivered=mode===3?ghost:real, sig=stamp(delivered)
   if(t<4)H.push(...sig)
   if(db.panels[t].some(([i,j,w])=>B(H[i],sig[j])!==w)){valid=false;first=first||t+1}
   trace.push([mode<2&&!(mode===1&&t===24),mode===3,valid])
  }
  ;['INTENDED STOCK','SECOND SUPPLY','ACCEPTANCE'].forEach((name,i)=>{
   let y=46+i*103
   lab(28,y,name,i===1?red:ink)
   trace.forEach((r,j)=>box(28+j*11,y+15,9,43,r[i]?[ink,red,teal][i]:faint,1))
   A(8).forEach(k=>text(28+k*88,y+76,k*8+1,gray,11))
  })
  let sub=mode===3,ok2=valid
  box(28,345,195,78,ink);mid(126,374,'Input to test','white',14);mid(126,400,sub?'Copy':'Stock','white',17)
  box(281,345,195,78,valid?teal:mist);mid(378,374,'Verified path',valid?'white':gray,14);mid(378,400,valid?'Yes':'No',valid?'white':red)
  box(536,345,195,78,sub?red:mist);mid(633,374,'Intended service',sub?'white':gray,14);mid(633,400,mode===0?'Yes':'No',sub?'white':ink)
  line(224,383,278,383);line(478,383,533,383)
  show('Who performed the work?','Here the 64-step verifier receives the actual stock or a separate supply. Count only the marks delivered to it.','Substitution test','Alternative verifier  /  full 64-call path  /  each bar is one opportunity','A genuine and a detached execution can supply identical tests. The detached trace still enables the last turn against an untouched opening.',[['Stock calls',trace.filter(x=>x[0]).length],['First fail',first||'—'],['Verifier',valid?'Pass':'Refuse'],['Release',ok2?'Yes':'No']],row('scenario',[['Live',0],['Skip 25',1],['Idle',2],['Copy',3]])+eq('At each cut return<br>u = Ls, v = L²s + L³s.<br>Compare only across cuts.')+tip(sub?'The copy runs all 64 steps. No visible premise says that this was the intended source.':'The 64 opportunities are externally delivered in this experiment. A refusal need not restore the stock.',sub),'This view models the separate Run and Split controls. A permitted copy is a competing implementation, not an operation inferred from the bare rules. A colored top bar marks an issued contact, which can be silent after a fault.')
 }else{
  const cells=[['Eight live grades','promised law',37,38,ink],['Actual delivery','explicit premise',291,38,red],['Contact order','two opportunities',545,38,ink],['Moment basis','two tests',37,178,teal],['Ordered roles','one retained sum',291,178,teal],['Live selector','five probes',545,178,teal],['Detached copy','same transcript',37,318,red],['Validity','271 path tests',291,318,teal],['Signed reuse','undo then act',545,318,teal]]
  ;[[0,3],[1,3],[2,4],[3,4],[4,5],[4,7],[5,8],[7,8],[6,7]].forEach(([i,j])=>{let a=cells[i],c=cells[j];line(a[2]+90,a[3]+48,c[2]+90,c[3]+48,i===6?red:gray,2,i===6?'stroke-dasharray="6 5"':'')})
  for(let [a,c,x,y,col]of cells){box(x,y,180,96,col);mid(x+90,y+39,a,'white',15);mid(x+90,y+66,c,'white',13)}
  show('Which implication survives?','Read top to bottom. The red branch produces a matching transcript outside the actual-delivery premise.','Proof dependencies','Ink given  /  teal constructed  /  rust premise or countermodel','Every downstream numerical answer may survive substitution. Identifying the actor as a physical individual needs a difference in accessible histories.',[['Native files',34],['Reversals',186],['Lean results',51],['Omissions',134]],eq('Two-contact run<br>11,297 turns<br>22,846 grade disagreements<br>28 live grade values at peak')+tip('All costs exclude audit taps. The interpreter can store every expression. No eight-register in-place implementation follows.'),'Lean verifies relay and historical separation lemmas. Finite classification is checked by exhaustion. Neither implies activation, protection of argument wires or an independently authenticated physical source.')
 }
 if(!moving)$('aside').innerHTML=ctrl
 else{
  let tmp=document.createElement('aside');tmp.innerHTML=ctrl
  ;[...tmp.children].forEach((el,i)=>{if(el.tagName!=='INPUT')$('aside').children[i].replaceWith(el)})
 }
 $('#chart').querySelectorAll('[data-k]').forEach(el=>el.onclick=()=>ui('t',+el.dataset.k))
}
function download(name,content,type){const el=document.createElement('a'),url=URL.createObjectURL(new Blob([content],{type}));el.href=url;el.download=name;el.click();setTimeout(()=>URL.revokeObjectURL(url),1500)}
$('#save').onclick=()=>download('observer48.json',JSON.stringify({S,db},null,2),'application/json')
$('#vector').onclick=()=>download('encounter-'+S.page+'.svg',$('svg').outerHTML,'image/svg+xml')
$('#reset').onclick=()=>reset()
document.addEventListener('keydown',e=>{if(['INPUT','SELECT'].includes(e.target.tagName))return;if(/^[1-7]$/.test(e.key))reset(+e.key,S.bank);if(e.key.startsWith('Arrow')){let a=$('aside input');if(a){e.preventDefault();a.value=+a.value+(e.key==='ArrowRight'?1:-1);slide(a)}}})
reset()
