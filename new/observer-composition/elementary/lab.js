'use strict'
const $=s=>document.querySelector(s),teal='#007e71',ink='#12313e',gray='#5f7278',gold='#bc721b',red='#be4e28',faint='#e7efeb',mist='#f6f3eb'
let S={},s='',g,b,ctrl
const A=n=>Array.from({length:n},(_,i)=>i),sum=a=>a.reduce((a,b)=>a^b,0),mask=(m,a)=>sum(a.filter((x,i)=>(m>>i)&1)),B=(a,b)=>sum(A(8).map(i=>((mask(a,db.rows)&b)>>i)&1)),turn=(a,b)=>b^(B(a,b)*a),step=(v,[i,j])=>v.map((z,k)=>k===j?turn(v[i],z):z)
const L=(v,z)=>sum(v.filter(x=>B(z,x))),stamp=v=>{let x=L(v,sum(v)),y=L(v,x);return [x,y^L(v,y)]},tag=(v,k)=>k.reduce((t,x,i)=>t+(B(x,v)<<i),0)
const pad=i=>String(i).padStart(2,'0'),bin=(m,k=5)=>m.toString(2).padStart(k,'0'),path=(v,str)=>[...str].reduce((x,l)=>step(x,db.menu[l]),v)
const duo=[[1,3],[0,2]],offers=[[0,0],...A(8).flatMap(i=>A(8).filter(j=>j!==i).map(j=>[i,j]))]
const term=v=>{let d=v.map(a=>v.filter(x=>B(a,x)).length).sort(),t=0;for(let i=0;i<8;i++)for(let j=0;j<i;j++)for(let k=0;k<j;k++)t+=B(v[i],v[j])*B(v[i],v[k])*B(v[j],v[k]);return [d.join(''),t]}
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
function show(name,lead,tag,legend,cap,stats,extra,why){
 $('#cap').textContent='Experiment '+pad(S.page)+'  /  '+names[S.page-1]+'   •   Bank '+b
 $('h1').textContent=name;$('#lead').textContent=lead;$('#tag').textContent=tag;$('#legend').textContent=legend
 $('.caption').textContent=cap;$('#why').textContent=why
 $('.read').innerHTML=stats.map(([x,y])=>'<div><small>'+x+'</small><b>'+y+'</b></div>').join('')
 ctrl='<h2>'+names[S.page-1]+'</h2><label>Installation</label>'+row('bank',[['E',0],['U',1]])+extra
 $('#chart').innerHTML='<svg xmlns="http://www.w3.org/2000/svg" role="img" viewBox="0 0 760 456"><title>'+name+'</title><desc>'+cap+'</desc>'+s+'</svg>'
}
const names=['Contact','Gate','Exit','Detour','Receivers']
const chain=[[0,1],[1,2]],detour=[[0,2],[1,2],[0,1]],echo=[...chain,[0,1]]
const seq=(v,w)=>w.reduce((r,p)=>step(r,p),v)
const triple=v=>4*B(v[0],v[1])+2*B(v[0],v[2])+B(v[1],v[2])
function decode(v){
 let q=[sum(v),sum(v.filter(x=>v.filter(y=>B(x,y)).length===2))]
 while(q.length<8)q.push(L(v,q[q.length-2]))
 const test=(a,b)=>B(mask(a,q),mask(b,q)),yes=test(40,65),e=test(4,162),u=test(34,65)
 let r=[201,164,134].map((m,i)=>e*mask(m,q)^u*mask([49,30,2][i],q))
 let back=v.map(x=>x===r[2]?turn(r[1],x):x===r[1]?turn(r[0],x):x)
 return {q,r,yes,back,e,u,deg:term(v)[0]}
}
function reset(i=1,bank=0){S={page:i,bank,val:6,omit:0,i:idx(0,1),j:idx(1,2),angle:0,m:1,t:3};render()}
function choose(i,j){S.i=idx(...i);S.j=idx(...j);render()}
function tri(v,cx,lab0){
 let p=[[cx,99],[cx-82,257],[cx+82,257]]
 mid(cx,34,lab0,teal,14)
 for(let [i,j]of [[0,1],[0,2],[1,2]]){
  let a=B(v[i],v[j]),x=(p[i][0]+p[j][0])/2,y=(p[i][1]+p[j][1])/2
  line(...p[i],...p[j],a?(i===1?gold:teal):'#b7bfbe',a?5:2,a?'':'stroke-dasharray="6 6"')
  dot(x,y,12,'white');mid(x,y+5,a,a?ink:gray,14)
 }
 p.forEach(([x,y],i)=>{dot(x,y,26,ink);mid(x,y+6,v[i],'white',17)})
 mid(cx,322,bin(triple(v),3),ink,22)
}
function render(moving=false){
 b=S.bank?'U':'E';g=db.banks[b];s=''
 $('nav').innerHTML=names.map((t,i)=>'<button class="'+(S.page===i+1?'on':'')+'" onclick="reset('+(i+1)+',S.bank)"><i>'+pad(i+1)+'</i>'+t+'</button>').join('')
 let w=db.audit[b].plan[S.val],v=seq(g,w),a=S.omit?v:step(v,[0,1]),t=step(a,[1,2]),z=seq(v,echo)
 const knobs=slider('val','Input row · binary c h t',0,7)+row('val',[['000',0],['110',6],['111',7]])
 if(S.page===1){
   tri(v,127,'BEGIN');tri(a,380,S.omit?'FIRST OMITTED':'FIRST TURN');tri(t,633,'NEXT OFFER')
   ;[250,510].forEach(x=>line(x,30,x,335,'#bbc9c7'))
   box(24,353,712,74,mist)
   mid(380,382,'B(y′, z) = t ⊕ ch',teal,20)
   mid(380,410,S.omit?'First turn absent · t is unchanged':(triple(a)&1)!==(S.val&1)?(triple(a)&1?'Previously silent contact is now enabled':'Previously live contact is now silent'):'No change in the next guard',ink,15)
   show('The comparison is the write','The next turn consumes the relationship created by the first. Try omitting the first encounter.','Two ordinary turns','Grades at vertices   /   active links solid   /   the receiving incidence is gold','The three bits are xy, xz and yz. The second offer uses only the current y and z. For input 110 its action is caused by the first hit.',[['First guard',S.val>>2],['Next guard',triple(a)&1],['Old z',v[2]],['Final z',t[2]]],knobs+row('omit',[['Execute',0],['Omit',1]])+eq('Prepared by '+(w.map(p=>p.join('→')).join(', ')||'the opening alone'))+tip('Choose 110, then switch between Execute and Omit. In 111 the first hit inhibits the second.'),'Positions select a trial in this laboratory. No role label is sent to the anonymous exit recognizer. The displayed coordinates are binary grades expressed as integers. Each non-opening input includes its shortest preparation on the indicated positions.')
 }else if(S.page===2){
   lab(28,32,'INPUT');lab(253,32,'ONE TURN');lab(490,32,'THREE TURNS')
   A(8).forEach(i=>{
    let cur=seq(g,db.audit[b].plan[i]),j=triple(step(cur,[0,1])),k=triple(seq(cur,echo)),y=48+49*i
    box(16,y,727,46,i===S.val?'#d3eae3':i%2?mist:'#fffefa',4,'data-k="'+i+'"')
    grid(34,y+4,i,39,3,ink);grid(261,y+4,j,39,3,i===j?ink:teal);grid(504,y+4,k,39,3,i===k?ink:gold)
    if(i!==j)mid(421,y+29,'flip',teal,14)
    if(i!==k)mid(675,y+29,'swap',gold,14)
   })
   show('A reversible gate on relationships','A single turn flips t exactly when c and h are one. Three turns exchange h and t when c is one.','Exact 8-row table','Choose any row   /   column order c h t   /   all inputs prepared on the same three positions','The three-turn word restores x and y. Applying it twice restores all three literal grades. An unchanged bit pattern need not mean an unchanged z.',[['Input',bin(S.val,3)],['One',bin(triple(step(v,[0,1])),3)],['Three',bin(triple(z),3)],['Restored',seq(z,echo)+''===v+''?'Yes':'No']],knobs+eq('One · x → y<br>Three · x → y, y′ → z, x → y′')+tip('The other five residents can also see changed relationships. The three displayed bits are a projection.'),'Every directed turn on the triple swaps 111 with a single leaf of weight two. A leaf-to-leaf transposition needs three such swaps. This calculation gives a conditional permutation of the incidence bits.')
 }else if(S.page===3){
   let h=seq(g,[offers[S.i],offers[S.j]]),D=decode(h),[x,y,l]=D.r
   wire(h,200,225,149,x,l,y?[y]:[],S.angle/100)
   lab(414,41,'MOMENT      GRADE     BINARY')
   D.q.forEach((w,i)=>{let r=57+i*40;mid(443,r+22,'q'+i);mid(509,r+22,w);grid(554,r,w,22,8)})
   lab(25,433,'ACTOR',teal);lab(107,433,'MIDDLE',gold);lab(197,433,'LAST',red)
   mid(564,413,'B([40], [65]) = '+D.yes,teal,20)
   const reverse=['22334444','24444556'].includes(D.deg)
   show('An exit can identify its cause','With at most two effective writes, the unordered final stock identifies the forward chain and its actual operands.','Anonymous exit','The dropdowns generate histories   /   only the final eight grades enter the decoder','Gold rim marks the middle resident. The forward detector also produces the two grades needed for chronological undo.',[['Degrees',D.deg],['Use',D.yes?'Forward':reverse?'Reverse':'Other'],['Test',D.yes],['Undo',D.yes&&D.back+''===g+''?'Exact':'—']],'<div class="row"><button onclick="choose([0,1],[1,2])">Forward</button><button onclick="choose([0,1],[2,1])">Reverse</button><button onclick="choose([0,1],[0,0])">Stop</button></div>'+pick('i','First offer')+pick('j','Second offer')+slider('angle','Rotate',0,200)+tip(D.yes?'Decoded current grades in order: '+D.r.join(', ')+'.':'No forward certificate for this pair of offers.',!D.yes),'s sums the roster, p sums all grades of degree two. The interleaved moment list applies L up to three times to each. A mask specifies a binary sum. The single final comparison costs additional preparation.')
 }else if(S.page===4){
   let words=[[[1,2],...chain],detour]
   words.forEach((w,i)=>{
     let x=25+371*i,r=g
     lab(x,31,i?'DETOUR  /  ALL POSITIVE':'DIRECT  /  SILENT PREFIX',i?red:teal)
     for(let a=0;a<=3;a++){
      if(a)r=step(r,w[a-1])
      let y=62+a*77
      box(x,y,336,64,S.t===a?(i?'#f5e1d6':'#d9efea'):mist)
      mid(x+45,y+37,a?w[a-1].join('→'):'start',gray,15)
      r.slice(0,3).forEach((u,k)=>{dot(x+121+74*k,y+32,22,k===1&&u===(g[0]^g[1])?teal:ink);mid(x+121+74*k,y+37,u,'white',15)})
     }
   })
   const m=words.map(w=>seq(g,w.slice(0,S.t))),same=m[0]+''===m[1]+''
   box(25,389,708,45,ink);mid(379,416,same?'Identical ordered grades':'The two current stocks differ','white',18)
   show('One extra write defeats the proof','The direct path uses x + y as an actor. In the detour it is formed only at the end.','Exact collision','First three grades after each opportunity  /  the remaining five stay fixed','The two runs have equal opportunity counts. Even an ordered terminal observer cannot recover the missing event.',[['Opportunity',S.t],['Same stock',same?'Yes':'No'],['Left test',decode(m[0]).yes],['Right test',decode(m[1]).yes]],slider('t','Opportunity',0,3)+eq('Left · 12, 01, 12<br>Right · 02, 12, 01')+tip('At the common exit the detector says yes in both cases. The detour violates the two-write premise.',true),'Every terminal continuation that sees just these grades can agree forever. This is an actual 8-resident counterexample. It requires neither a substitute observer nor a second supply.')
 }else{
  let [i,j]=offers[S.i],a=g[i],y=g[j],C=g.filter((z,l)=>l!==i&&l!==j&&B(a,y)&&B(a,z)&&!B(y,z))
  wire(g,194,221,139,a,y,C,S.angle/100)
  lab(402,51,'GRADE    OLD       NEW      ROLE')
  g.forEach((v,l)=>{
   let t=67+43*l
   box(392,t,347,38,C.includes(v)?'#f1debf':mist)
   mid(430,t+25,v);mid(505,t+25,B(y,v));mid(590,t+25,B(turn(a,y),l===j?turn(a,y):v))
   mid(676,t+25,l===i?'actor':l===j?'target':C.includes(v)?'new':'·',ink,14)
  })
  show('An enabled edge has no duty to fire','A positive opening contact can enable two equivalent receivers, or none at all. Neither has an intrinsic priority.','Symmetry test','Gold rings mark newly enabled receivers   /   the table follows the recipient row','An automorphism fixing both participants exchanges the two candidates whenever they exist. A schedule or an actual next contact adds information.',[['Hit',B(a,y)],['Candidates',C.length],['Pair',C.join(', ')||'—'],['Chosen', 'None']],pick('i','Opening offer')+slider('angle','Rotate',0,200)+eq('E · 24 of 24 hits enable two<br>U · 32 of 40 hits enable two')+tip('Try 0 → 7 in U. The hit disables four spectator links and creates none.'),'This is an impossibility for an equivariant, deterministic single choice. No probability is assumed. A real interaction or an asymmetric context can refine the state.')
 }
 if(!moving)$('aside').innerHTML=ctrl
 else{
  let tmp=document.createElement('aside');tmp.innerHTML=ctrl
  ;[...tmp.children].forEach((el,i)=>{if(el.tagName!=='INPUT')$('aside').children[i].replaceWith(el)})
 }
 $('#chart').querySelectorAll('[data-k]').forEach(el=>el.onclick=()=>ui("val",+el.dataset.k))
}
function download(name,content,type){const el=document.createElement('a'),url=URL.createObjectURL(new Blob([content],{type}));el.href=url;el.download=name;el.click();setTimeout(()=>URL.revokeObjectURL(url),1500)}
$('#save').onclick=()=>download('observer49.json',JSON.stringify({S,db},null,2),'application/json')
$('#vector').onclick=()=>download('encounter-'+S.page+'.svg',$('svg').outerHTML,'image/svg+xml')
$('#reset').onclick=()=>reset()
document.addEventListener('keydown',e=>{if(['INPUT','SELECT'].includes(e.target.tagName))return;if(/^[1-5]$/.test(e.key))reset(+e.key,S.bank);if(e.key.startsWith('Arrow')){let a=$('aside input');if(a){e.preventDefault();a.value=+a.value+(e.key==='ArrowRight'?1:-1);slide(a)}}})
reset()
