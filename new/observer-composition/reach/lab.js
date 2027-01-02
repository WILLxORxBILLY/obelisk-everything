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
function ui(key,k){if(S.page===4&&key==='ix')S.t=0;if(S.page===3&&key==='m')S.ix=0;S[key]=k;render()}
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

const I=A(8),F=db.forest,Z=db.route.reps,W=Z[db.route.index],U=W.events[0].g,names=['Suppression','One bit','Lost mark','Opening','Persistence','Forests','Live service','Return','One extra','Shortest']
const str=x=>x.toLocaleString('en-US'),ids=Z.map((z,i)=>'EEEUUUUUUUVVV'[i]+(i<3?i+1:i<10?i-2:i-9)),hops=w=>w.split(' '),write=(v,e)=>step(v,[+e[0],+e[1]]),mof=v=>v.map(x=>v.reduce((m,y,i)=>m+(B(x,y)<<i),0)),adj=(m,i,j)=>(m[i]>>j)&1,nb=(m,i)=>I.filter(j=>adj(m,i,j)),total=a=>a.reduce((x,y)=>x+y,0)
const btn=(a,c)=>'<button onclick="'+c+'">'+a+'</button>',band=q=>'<div class=row>'+q+'</div>',select=(key,opts)=>'<select aria-label="'+key+'" onchange="ui(\''+key+'\',+this.value)">'+opts.map((x,i)=>'<option value="'+i+'" '+(S[key]===i?'selected':'')+'>'+x+'</option>').join('')+'</select>'
function pathTo(m,a,b){
 let d=I.map(()=>-1),q=[a],p=[];d[a]=0
 for(let i of q)for(let j of nb(m,i))if(d[j]<0){p[j]=i;d[j]=d[i]+1;q.push(j)}
 let v=[b];while(v[0]!==a)v.unshift(p[v[0]])
 return [d,v]
}
function network(m,a,b,top,ht){
 const [d,path]=pathTo(m,a,b),r=Math.max(...d),L=A(r+1).map(k=>I.filter(j=>d[j]===k)),pos=I.map(j=>[60+d[j]*640/r,top+ht*(L[d[j]].indexOf(j)+.5)/L[d[j]].length])
 for(let i of I)for(let j of nb(m,i))if(i<j){
   let [x,y]=pos[i],[u,v]=pos[j]
   if(x===u&&L[d[i]].indexOf(j)>L[d[i]].indexOf(i)+1){
    let bend=x-(36+Math.min(92,(v-y)*.38))
    s+='<path d="M '+x+' '+y+' Q '+bend+' '+((y+v)*.5)+' '+x+' '+v+'" fill="none" stroke="#79a7a8" stroke-width="2"/>'
   }else line(x,y,u,v,'#9dbcbc',2)
 }
 path.slice(1).forEach((y,k)=>line(...pos[path[k]],...pos[y],teal,5))
 for(let i of I){let [x,y]=pos[i];dot(x,y,Math.min(19,ht/L[d[i]].length*.44),a===i||b===i?red:path.includes(i)?teal:ink);mid(x,y+5,i,'white',15)}
 return path.length-1
}
function grades(g,x,y,old=g){g.forEach((u,i)=>{box(x+i*78,y,73,32,old[i]===u?ink:teal);mid(x+i*78+36,y+22,u,'white')})}
function matrix(m,x,y,k,hot=[],fun=null){
 for(let i of I){
  mid(x+(i+.48)*k,y-9,i,hot.includes(i)?red:gray,13);mid(x-13,y+(i+.64)*k,i,hot.includes(i)?red:gray,13)
  for(let j of I){
   let [color,letter,meta]=fun?fun(i,j):[adj(m,i,j)?hot.includes(i)||hot.includes(j)?gold:teal:faint,'','']
   box(x+j*k,y+i*k,k-2,k-2,color,3,meta)
   if(letter)mid(x+(j+.48)*k,y+(i+.63)*k,letter,'white',14)
  }
 }
}
function reset(page=1){S={page,t:[8,7,0,4,6,250,0,0,5,7][page-1],ix:page===9?6:0,mode:0,m:page===1?11:12,profile:85,stack:[],last:'',total:0};render()}
function gate(g,i,j){
 let M=mof(g),d=I.map(()=>1)
 if(!adj(M,i,j))return 0
 for(let l=0;l<3;l++)d=I.map(x=>total(nb(M,x).map(a=>d[a])))
 let c=(nb(M,i).filter(a=>adj(M,j,a)).length>>1)&1
 return db.route.program.find(([x,y,z])=>d[i]%128===x&&d[j]%128===y&&z===c)?.[3]||0
}
function offer(e){
 let g=S.stack.reduce(write,U),z=gate(g,+e[0],+e[1])
 if(z===1)S.stack.push(e)
 if(z===2){if(S.stack.at(-1)!==e)throw Error('wrong inverse');S.stack.pop()}
 S.last=e+' · '+['hold','advance','undo'][z];S.total++;render()
}
function render(moving=false){
 s='';$('nav').innerHTML=names.map((t,i)=>'<button class="'+(S.page===i+1?'on':'')+'" onclick="reset('+(i+1)+')"><i>'+pad(i+1)+'</i>'+t+'</button>').join('')
 let t=S.t
 if(S.page===1){
  let z=Z[S.m],a=z.events[t],w=hops(z.word),x=+w[0][0],y=+w[0][1]
  lab(22,26,'CURRENT POSITIVE GRAPH   /   '+z.bank+'   /   OPENING '+w[0])
  let d=network(a.M,x,y,38,258)
  line(24,306,735,306,'#a5bcbd')
  lab(25,334,'EFFECTIVE HITS     /     NUMBER ABOVE EACH HIT IS THE NEW DISTANCE')
  z.events.forEach((u,i)=>{let x=52+82*i;box(x-35,393,70,34,t===i?red:i<=t?ink:faint,5,'data-k="'+i+'"')
    mid(x,416,i?w[i-1]:'Start',i<=t?'white':gray,16);mid(x,377,u.dist,t===i?red:teal,19)})
  show('How do two neighbours become six steps apart?','The first pair stays in rust. Trace the shortest remaining path between them as each encounter changes the graph.',ids[S.m]+'  /  '+t+' hits','Teal · shortest positive path  /  rust · the two opening residents','Each hit can shorten the distance by at most one. At distance six even an arbitrarily chosen next hit cannot make this pair effective for five intervening changes.',[['Distance',d],['Wait in hits',d-1],['Symmetries',a.aut],['Raw edges',total(I.map(i=>nb(a.M,i).length))/2]],select('m',Z.map((v,i)=>ids[i]+'   '+v.word))+slider('t','Effective hits',0,8)+band(btn('Start','ui(`t`,0)')+btn('Last','ui(`t`,8)'))+eq('Grades<br>'+a.g.join(' · '))+tip(z.undo.length?'At least one previous distinction disappears on this route. Inspect the lost mark in panel 3.':'V2 alone preserves the previous parity question across every hit. Compare all 13 classes in panel 2.'),'Positions identify continuing residents in the displayed witness. Edges are exact F18 incidences. Distances count positive edges. Nothing forces the next action to occur.')
 }
 if(S.page===2){
   let g=k=>(S.profile>>(k-1))&1,loss=z=>S.mode?z.degree.map(x=>x[0]):z.loss.filter(x=>x.vals.some(([a,b])=>g(a)!==g(b))).map(x=>x.cut)
   lab(25,27,'CLASS       COPIES           STEP AT WHICH A PRIOR ANSWER BECOMES UNREADABLE')
   A(8).forEach(i=>mid(231+60*i,55,i+1,gray,14))
   let alive=Z.filter(z=>!loss(z).length)
   Z.forEach((z,i)=>{let y=65+i*28,r=loss(z)
    mid(43,y+17,ids[i],r.length?ink:teal,14);mid(132,y+17,z.copies,gray,14)
    A(8).forEach(j=>box(203+j*60,y,56,24,r.includes(j+1)?red:faint,3,'data-c="'+i+'"'))
    mid(711,y+17,r.length?'loss':'kept',r.length?red:teal,14)})
   show('Which minimal distinction selects one route?','For every resident, ask about the smallest degree among its positive neighbours before a hit. Change the binary answers and watch which paths remain possible.',alive.length+' classes','Rust · unequal old answers merge  /  each row · one whole-word orbit','The parity assignment separates 2 from 3, 3 from 4, and 4 from 5. Exactly 16 of 128 assignments work. Full prior degree alone still permits E1.',[['Paths',1424],['Kept',total(alive.map(x=>x.copies))],['Classes',alive.length],['Bits per site',S.mode?'Degree':'1']],row('mode',[['Minimum bit',0],['Old degree',1]])+'<label>Minimum degree → bit</label>'+band(A(7).map(i=>btn((i+1)+' → '+g(i),'ui(`profile`,'+(S.profile^(1<<i))+')')).join(''))+band(btn('Parity','reset(2)')+btn('Constant','ui(`profile`,0)'))+tip('Select a row to inspect its graph. No bit is stored here. The question is whether it can be inferred after the update.'),'All thirteen families have the shortest possible length for maximum separation of their own opening pair. The parity question was chosen after examining which distinctions disappear.')
 }
 if(S.page===3){
    let z=Z[S.m],r=z.loss[S.ix%Math.max(1,z.loss.length)],h=r?r.cut:8,p=r?r.pair:[],pre=z.events[h-1],post=z.events[h]
    for(let k of [0,1]){
      let x=79+k*360;mid(x+116,36,k?'After '+hops(z.word)[h-1]:'Before hit '+h,ink,16)
      matrix((k?post:pre).M,x,81,29,p)
    }
    lab(35,351,'OLD MINIMUM DEGREE AT EACH RESIDENT')
    I.forEach(i=>{box(35+i*87,368,81,36,p.includes(i)?red:ink);mid(75+i*87,392,i+' / '+pre.val[i],'white',15)})
    mid(380,439,r?'A symmetry now exchanges '+p[0]+' and '+p[1]+'   ·   old minimum values '+p.map(i=>pre.val[i]).join(' and '):'The incoming pair is fixed by every symmetry.',r?red:teal,15)
    show('When does the graph erase an answer?','The highlighted residents have different answers before the hit. A symmetry of the resulting table can make them interchangeable.',ids[S.m],'Rows and columns · resident index    /    ochre · incidence at a marked site',r?'The displayed permutation preserves every new incidence. A relabelling-compatible decoder must return the same answer on the two marked residents.':'V2 admits exact recovery at every step. The inverse contact reconstructs the prior graph.',[['Step',h],['Offer',hops(z.word)[h-1]],['Before group',pre.aut],['After group',post.aut]],select('m',Z.map((v,i)=>ids[i]+'   '+v.word))+(z.loss.length>1?row('ix',[['First loss',0],['Second loss',1]]):'')+eq(r?'Symmetry, in image order<br>'+r.perm.join(' · '):'No conflicting marks')+tip('Test E1. Equal previous degrees can hide unequal minimum neighbour degrees. The parity question detects this collision.'),'Each assertion is checked by comparing all 64 entries under one permutation. The concrete negative controls are also proved in Lean.')
 }
 if(S.page===4){
  let f=F.forks[S.ix],M=mof(write(f.grades,f.word)),L=f.records,rr=L.filter(a=>a[3]),u=L[S.t%L.length]
  lab(23,30,'DIRECTED OFFERS AFTER '+f.word+'    /   SELECT ANY POSITIVE CELL')
  matrix(M,49,75,41,[],(i,j)=>{
   let k=L.findIndex(a=>a[0]===i+''+j)
   if(k<0)return [faint,'','']
   let [e,old,_,w]=L[k]
   return [w?teal:e===f.word?gold:e===f.word.split('').reverse().join('')?gray:red,w?old?'•':'+':e===f.word?'↶':'×','data-k="'+k+'"'+(e===u[0]?' stroke="#091d29" stroke-width="3"':'')]
  })
  lab(411,105,'PROPOSAL   /   '+u[0]);text(412,155,u[3]?'Compatible':u[0]===f.word?'Immediate undo':'Excluded',u[3]?teal:red,28)
  text(412,195,u[1]?'Already positive at launch':'Newly positive after opening',ink,18)
  lab(411,263,'POST-HIT SYMMETRY')
  text(412,300,u[4]?u[4].join('   '):'No swap of the opening pair',ink,17)
  mid(381,438,'Actor in row  ·  recipient in column  ·  + newly positive compatible contact',ink,14)
  show('What can follow the first hit?','Retain the opening pair using current comparisons. Inspect second hits on a different pair. Each excluded case has a symmetry witness.',rr.length+' compatible','Teal · possible extension   /   gold · undo   /   rust · opening lost','The grey opposite direction revisits the previous shape. It fails the full reduced-history test. The unordered opening question alone concerns a different pair.',[['Positive',L.length],['Other pairs',L.length-2],['Compatible',rr.length],['New',rr.filter(a=>!a[1]).length]],row('ix',[['E 01',0],['U 01',1],['U 07',2]])+select('t',L.map(a=>'Offer '+a[0]))+tip('E has four possible continuations on other pairs. All were silent before 01. U also admits surviving old hits.'),'These are individual possibilities in a recoverable service. Other histories may collide if several permissible extensions are put into one law.')
 }
 if(S.page===5){
   const cases=['E','U','E-DSI','E-DC','E-DXI','E-SCXI','V-DSC','V-DSCI','V-DSCXI'],key=cases[S.ix],full=S.ix<2,L=db.depth[key],H=A(13).map(()=>0),counts=[]
   for(let z of L){
    let n=0;for(let a of z)if(a!=='f'&&a!=='e'){let q=parseInt(a,16);H[q]++;if(!full||q<=t)n++}
    counts.push(n)
   }
   lab(22,29,'1,242 SHAPES   /   ONE CELL EACH    /    ORDERED BY EXPLORATION')
   counts.forEach((n,i)=>{let x=22+i%54*13.3,y=52+Math.floor(i/54)*12.6;box(x,y,11.4,10.9,n?'hsl(173,57%,'+(73-Math.min(50,n*1.2))+'%)':'#e1e6e2',1)})
   lab(23,376,'DIRECTED POSITIVE MARKS FORCED')
   box(23,394,714,30,faint);box(23,394,714*total(counts)/33486,30,teal)
   mid(380,445,str(total(counts))+' / 33,486',ink,15)
   show('How much freedom follows from one hit?','Begin with one possible hit. Close under relabelling, equality of current tables and the selected persistence implications. Depth counts proof rounds only.',key,'Darker · more implied directed hits   /   grey · none','Counts use one representative per shape. No opportunity or progress was assumed for the other positive marks. The matching U opening has two proper reversible exceptions.',[['Seed',key[0]],['Shapes',counts.filter(Boolean).length],['Marks',str(total(counts))],['All forced',total(counts)===33486?'yes':'no']],select('ix',['E · untouched operands','U ordinary · untouched','E · D S I','E · D C','E · D X I','E · S C X I','U match · D S C','U match · D S C I','U match · D S C X I'])+(full?slider('t','Proof round',0,12)+band(btn('Seed','ui(`t`,0)')+btn('Closure','ui(`t`,12)')):'')+tip('D preserves disjoint pairs. S preserves another hit by the same actor. C preserves a hit into the actor. X exchanges roles. I permits the exact inverse.'),'All implications concern grants present together at the same drawing. Histories with the same current comparisons must have the same possibilities for this inference.')
 }
 if(S.page===6){
   let a=25+48*t,u=17577+128*(500-t)
   lab(27,30,'500 RIGID SHAPES   /   ONE JOINT RECOVERABLE SERVICE')
   A(500).forEach(i=>box(30+i%25*18,52+Math.floor(i/25)*17,15,14,i<t?teal:ink,2,'data-k="'+(i+1)+'"'))
   for(let [i,n,k,c,h] of [[0,'E',a,teal,t],[1,'U',u,ink,500-t]]){
     let y=76+i*183;lab(510,y,n+'    /   '+h+' RIGID',c)
     text(510,y+49,str(k),c,34);text(510,y+79,'ordered histories',gray,16)
     text(510,y+107,i?'17,577 + 128 per shape':'25 + 48 per shape',ink,14)}
   mid(380,428,'One reassignment to E adds 48 E histories and costs 128 U histories.',ink,15)
   show('Which launch owns the shared shapes?','A current reader must identify the launch and the reduced path. The 500 asymmetric drawings can be allocated to either launch. Every integer split works.','501 splits','Teal · E    /    navy · U    /    verified nested order','The two private regions contain 2 E and 281 U shapes. The common reader cannot assign the same rigid shape both ways.',[['Shapes',783],['E ordered',str(a)],['U ordered',str(u)],['Total',str(a+u)]],slider('t','Rigid shapes assigned to E',0,500)+band(btn('All U','ui(`t`,0)')+btn('Half','ui(`t`,250)')+btn('All E','ui(`t`,500)'))+eq('Joint maximal laws<br>≈ 5.05702813 × 10<sup>917</sup>')+tip('This is a count of maximal services. Choosing any one of them for both launches needs a 3,049-bit fixed-length index in the worst case.'),'Every current child shape needs a uniquely reversible incoming mark. This gives a directed forest on shapes. Matrix-tree counting enumerates all such maximal forests.')
 }
 if(S.page===7){
  let g=S.stack.reduce(write,U),M=mof(g),f=[],r=[]
  lab(24,26,'CURRENT SERVICE    /    SELECT ANY OFF-DIAGONAL CELL')
  matrix(M,55,80,39,[],(i,j)=>{
   let a=i+''+j,n=gate(g,i,j);if(n===1)f.push(a);if(n===2)r.push(a)
   return [n===1?teal:n===2?gold:adj(M,i,j)?red:faint,n===1?'→':n===2?'↶':adj(M,i,j)?'×':'',i===j?'':'data-e="'+a+'"']
  })
  lab(410,96,'ADVANCE');A(Math.ceil(f.length/4)).forEach(i=>text(412,127+28*i,f.slice(4*i,4*i+4).join('   '),teal,20))
  if(!f.length)text(412,127,'At maximal separation',teal,18)
  lab(410,213,'EXACT UNDO');text(412,245,r[0]||'At launch',gold,20)
  lab(410,310,'LAST ATTEMPT');text(412,340,S.last||'None',ink,20)
  grades(g,71,411,U)
  show('Run the derived service on the eight','Try any ordered pair. The same comparison calculation decides each proposed update. Advance, retreat, or test a positive contact that this service excludes.','Live simulation','Teal · advance    /    gold · undo    /    rust · excluded    /    pale · silent','The proposal comes from the reader. This simulation explicitly applies the derived restriction. The eight have no demonstrated means to enforce it against an independent raw hit.',[['Attempts',S.total],['Depth',S.stack.length],['Forward',f.length],['Back',r.length]],band((f.length?btn('One forward','offer(`'+f[0]+'`)'):'')+(r.length?btn('Undo','offer(`'+r[0]+'`)'):'')+btn('Restart','reset(7)'))+eq('Reduced history<br>'+ (S.stack.join(' · ')||'Empty'))+tip('At launch try 07, then 16. The second pair is still positive. Its refusal is a requirement of the selected service.',true),'Third walk counts at both ends and the second binary digit of their common-neighbour count suffice on this support. The grade-valued source has a 3,004-expression cost per attempt.')
 }
 if(S.page===8){
  let w=hops('40 50 20 60 10'),v=w.slice(0,t).reduce(write,W.events[8].g),d=network(mof(v),0,7,38,256),v2=write(v,'07')
  lab(28,29,'RAW ALGEBRA   /   REOPEN THE ORIGINAL PAIR')
  lab(32,320,'INTERVENING WRITES')
  w.forEach((e,i)=>{box(228+i*79,301,71,31,i<t?ink:faint,4,'data-k="'+(i+1)+'"');mid(264+i*79,322,e,i<t?'white':gray)})
  line(28,358,732,358,'#a5bcbd')
  mid(380,404,'Offer 07     /     B('+v[0]+', '+v[7]+') = '+B(v[0],v[7])+'     /     '+v[7]+' → '+v2[7],d===1?teal:red,22)
  show('How soon can the opening pair hit again?','From the winning terminal roster, contract one shortest path at a time. Every mutual offer stays silent until the fifth intervening write.','Exact bound','Teal · shortest path    /    rust · opening pair    /    shown contacts are raw','The lower bound holds for every possible continuation made of live F18 turns. The five-hit upper witness uses algebraic candidates outside the restricted service.',[['Distance',d],['Writes',t],['Need at least',d-1],['Next 07',d===1?'hit':'miss']],slider('t','Intervening hits',0,5)+band(btn('Start','ui(`t`,0)')+btn('Fifth hit','ui(`t`,5)'))+eq('Grades<br>'+v.join(' · '))+tip('A hit toggles only edges from the recipient to neighbours of the actor. A shortest path can shrink by at most one edge.'),'No clock is needed. Arbitrarily many waits and silent attempts leave all graph distances unchanged. This is an obstruction to a change of grade, irrespective of whether contact is offered.')
 }
  if(S.page===9){
   const [u,v,h,k]=db.small[S.ix],edges=[[0,1,u],[1,0,v],[u,v,0]],pair=(x,y)=>sum(A(3).flatMap(i=>A(3).map(j=>edges[i][j]&(x>>i)&(y>>j))))
   const spell=m=>['','a','b','ab','c','ac','bc','abc'][m]
   let end=[]
   for(let i of [0,1]){
     let z=[1,2,4],w=hops(i?k:h),c=i?red:teal
     lab(18+i*380,28,i?'B   /   DIFFERENT FIRST PAIR':'A   /   INITIAL CONTACT 01',c)
     ;['In',...w].forEach((e,l)=>{
       let x=17+i*380,y=54+l*54
       if(l){
         let [a,b]=[+e[0],+e[1]];if(!pair(z[a],z[b]))throw Error('silent')
         z[b]^=z[a]
       }
       let g=true
       box(x,y,62,42,g?c:faint);mid(x+31,y+27,e,g?'white':gray)
       z.forEach((m,j)=>{box(x+66+95*j,y,90,42,l===w.length?ink:l&&j==+e[1]?'#f4e1bc':mist)
         mid(x+110+95*j,y+27,spell(m),l===w.length?'white':ink,17)})
     })
     end.push(String(z))
   }
   if(end[0]!==end[1])throw Error('unequal roster')
   line(18,393,740,393,'#bdc9c9');mid(380,431,'Exact equality in the original positions    /    identical future grade tests',teal,15)
   show('What can one extra hit conceal?','Read each row as the three current grades after a positive turn. Letters written together are binary sums. Both columns begin in the same ordered frame.','Case '+(S.ix+1)+' / 24','Ochre · recipient   /   navy · same endpoint   /   all hits positive','Each case is a local identity. It works unchanged inside a larger installation. A common continuation computes identical values from either endpoint.',[['B(a,b)',1],['B(a,c)',u],['B(b,c)',v],['Extra hits',hops(k).length-hops(h).length]],select('ix',db.small.map(([a,b,c,d],i)=>pad(i+1)+'   '+c+'  =  '+d))+band(btn('Previous','ui(`ix`,(S.ix+23)%24)')+btn('Next','ui(`ix`,(S.ix+1)%24)'))+eq('Live opening<br>A · '+h.slice(0,2)+'   /   B · '+k.slice(0,2))+tip('The 24 cases exhaust the first overlapping outside hit after one, two or three alternating hits. An outside hit on a disjoint pair simply commutes.'),'One extra hit can change the identity of the opening pair in any shortest mixed history. A pure one-pair endpoint needs two extra hits, provided another initial hit is possible. The alternatives are algebraic candidates, with no common permission premise.')
 }
 if(S.page===10){
   let d=db.short,y=d.layers[t],unique=d.unique.filter(k=>d.distance[k]===t),i=unique[S.ix%unique.length]??d.distance.indexOf(t)
   lab(24,25,'ALL 1,242 SHAPES    /    SHORTEST HISTORIES FROM E OR U')
   d.layers.forEach(([k,l,r,o])=>{
     let y=49+k*34
     box(24,y,48,29,k===t?ink:faint,3,'data-k="'+k+'"');mid(48,y+20,k,k===t?'white':ink,15)
     box(85,y+2,1.24*l,25,faint,2,'data-k="'+k+'"');box(85,y+2,1.24*r,25,teal,2,'data-k="'+k+'"')
     text(731,y+20,r+'  /  '+l,k===t?teal:ink,16,'end',600,'monospace')
   })
   line(22,371,729,371,'#a5bcbd')
   lab(26,404,'SHAPE '+i);mid(370,404,'Shortest   '+str(d.minimum[i]),ink,17);mid(613,404,'One more   '+str(d.oneMore[i]),red,17)
   mid(379,443,'Counts refer to directed histories in a fixed terminal drawing.',gray,14)
   show('How long does a unique reconstruction survive?','Each row groups terminal graphs by the minimum number of positive hits needed to reach them. Teal marks a unique shortest directed history.','67 / 1,242','Length    /    unique shapes in teal    /    rest of layer in grey','One additional effective hit defeats every nonempty unique shortest explanation. The eight-hit count for the tree is exact after removing adjacent repeats.',[['Minimum hits',t],['Unique shapes',y[2]],['Ordered paths',str(y[3])],['Ambiguous',y[1]-y[2]]],slider('t','Minimum hits',0,8)+(unique.length>1?band(btn('Next unique shape','ui(`ix`,S.ix+1)')):eq(unique.length?'One unique shape':'No unique shape'))+tip('At depth seven, tree 1225 has one shortest spelling and 150 reduced spellings at eight. No clock or rule identifies which budget applies.'),'Each history is read backward with its directed marks. The visible table alone certifies a lower bound on length. A uniquely shortest history only certifies actual order given a matching upper bound or equivalent evidence.')
 }
 if(!moving)$('aside').innerHTML=ctrl
 else{let tmp=document.createElement('aside');tmp.innerHTML=ctrl;[...tmp.children].forEach((el,i)=>{if(el.tagName!=='INPUT')$('aside').children[i].replaceWith(el)})}
}
$('#chart').onclick=e=>{let {k,c,e:a}=e.target.dataset
 if(a!==undefined)offer(a)
 if(k!==undefined)ui('t',+k)
 if(c!==undefined){reset(3);ui('m',+c)}}
function download(name,content,type){const el=document.createElement('a'),url=URL.createObjectURL(new Blob([content],{type}));el.href=url;el.download=name;el.click();setTimeout(()=>URL.revokeObjectURL(url),1500)}
$('#save').onclick=()=>download('observer53.json',JSON.stringify({S,db},null,2),'application/json')
$('#vector').onclick=()=>download('encounters-'+S.page+'.svg',$('svg').outerHTML,'image/svg+xml')
$('#reset').onclick=()=>reset()
document.addEventListener('keydown',e=>{if(['INPUT','SELECT'].includes(e.target.tagName))return;if(/^[0-9]$/.test(e.key))reset(+e.key||10);if(e.key.startsWith('Arrow')){let a=$('aside input');if(a){e.preventDefault();a.value=+a.value+(e.key==='ArrowRight'?1:-1);slide(a)}}})
reset()
