import d from './tables.json'
import {$,ink,turq,orange,gold,mid,pale,seq,tx,line,box,dot,sceneFor,assembly,tetra,rack,aim,view,exportView} from './engine.js'
const T='#006e65',O='#aa4117',mono=s=>'<span class="mono">'+s+'</span>',dim=s=>'<span class="hint">'+s+'</span>',
 S={page:0,route:0,family:0,pick:0,which:0,focus:-1,m:15,power:2,signs:0,shield:0,paid:3,phase:0,lag:0,rel:240,flip:0,centre:0,v:129,rank:2,mode:0,post:0,third:0}
const names=['Assembly','Cross signs','Substitution','Orbit','Centre','Receipts']
const base='https://github.com/WILLxORxBILLY/obelisk-everything/blob/1bf0a661dee7c8644ffff73bb9ca1530dcb3c9ad/new/correspondences/11/'
const title=['Five axes, ten profiles','When does order reverse the sign?','The seven-comparison test','A contact at every phase','What the orbit cannot see','What survives a receipt?']
const intro=['Four parent profiles produce two actors. Change the parents and watch which comparisons survive.','Compare the two orders of the same contacts. Follow the exact product until only a scalar remains.','Translate each parent pair together. Their sums stay fixed, even when all four cross comparisons flip.','Follow 512 archived versions. Compare waiting three steps with producing one additional actor.','Separate identifying a pair, detecting a hidden grade and testing a literal sign. Each needs a different reader.','Inspect the two native banks, the delayed PairFold readings and the limits of a perfect numerical record.']
const refs=[['Square.md','Square.obl','Controls.md'],['Cross.md','Audit.md','Grid.obl','Ports.lean'],['Square.md','Shield.obl','square.py'],['Controls.md','Lag.obl','orbit.py','words.json'],['Orbit.md','Shadow.obl','orbit.py'],['Controls.md','Ledger.md','native.txt','Twins.obl']]
const button=(str,act,pressed=undefined,cls='')=>'<button class="'+cls+'" data-call="'+act+'" '+(pressed===undefined?'':'aria-pressed="'+pressed+'"')+'>'+str+'</button>'
const choice=(k,arr)=>'<div class="seg">'+arr.map((v,i)=>button(v,k+' '+i,S[k]===i)).join('')+'</div>'
const slider=(k,text,max,offset=0,min=0)=>'<label class="range"><span class="spread"><span>'+text+'</span><output>'+ (S[k]+offset)+' / '+(max+offset)+'</output></span><input type="range" data-bind="'+k+'" min="'+min+'" max="'+max+'" value="'+S[k]+'"></label>'
const select=(k,label,arr)=>'<select aria-label="'+label+'" data-bind="'+k+'">'+arr.map((str,i)=>'<option value="'+i+'" '+(S[k]===i?'selected':'')+'>'+str+'</option>').join('')+'</select>'
const span=(...a)=>'<div class="spread">'+a.join('')+'</div>',stack=(...a)=>'<div class="stack">'+a.join('')+'</div>'
const cap=(c,s)=>'<span><i class="symbol" style="background:'+c+'"></i>'+s+'</span>'
const legend=(...arr)=>'<div class="row">'+arr.map(a=>cap(...a)).join('')+'</div>'
const svg=(w,h,z,n)=>'<svg role="img" aria-label="'+n+'" viewBox="0 0 '+w+' '+h+'">'+z+'</svg>'
const ticks=(arr,n=arr.length)=>'<div class="ticks">'+arr.map((x,i)=>'<i class="'+(i>=n?'na':x?'on':'')+'">'+(i>=n?'·':x)+'</i>').join('')+'</div>'
const bit=(m,i)=>m>>i&1, bits=m=>seq(4).map(i=>bit(m,i)),mask=([a,b,c,e])=>[a^c,a^e,b^c,b^e].reduce((s,v,i)=>s+(((d.S.includes(v)?1:0)^(d.H.includes([a,a,b,b][i])?1:0)^(d.H.includes([c,e,c,e][i])?1:0))<<i),0)
const mRank=m=>!m?0:1+((bit(m,0)*bit(m,3))^(bit(m,1)*bit(m,2)))
const mini=m=>'<span class="mini" aria-label="row major '+bits(m).join(' ')+'">'+bits(m).map(k=>'<span class="'+(k?'yes':'')+'">'+k+'</span>').join('')+'</span>'
const scalar=m=>[2,6,6,4,6,4,4,6,6,4,4,6,4,6,6,2][m]
const character=m=>mRank(m)===1?'−1':'＋1'
const kind=m=>['Silence','Single hit','Single hit','Row','Single hit','Column','Permutation','Triple','Single hit','Permutation','Column','Triple','Row','Triple','Triple','All hit'][m]
const small=s=>'<span class="small muted">'+s+'</span>',num=s=>'<span class="counter">'+s+'</span>'
const outcome=m=>span('<div class="row">'+mini(m)+'<div><b>'+kind(m)+'</b><br>'+dim('Mask '+m+' · rank '+mRank(m))+'</div></div>',num(mRank(m)===1?scalar(m)+' calls':'No −1'))
function power(m,k,signs=0){
 const G=[2|((m&3)<<2),1|((m>>2)<<2),8|(m&1)|((m>>1)&2),4|((m>>1)&1)|((m>>2)&2)]
 let a=[1,...Array(15).fill(0)]
 for(let n=0;n<2*k;n++){
   let b=Array(16).fill(0)
   for(let i of [0,1]){
    let j=2*(n%2)+i
    for(let t=0;t<16;t++){
     let swap=(G[j]&t)>>(j+1),parity=bit(signs,j)
     while(swap){parity^=swap&1;swap>>=1}
     b[t^(1<<j)]+=parity?-a[t]:a[t]
    }
   }a=b
 }
 return a
}
const productLabel=(m,k)=>{
 let a=power(m,k,S.signs),z=[]
 a.forEach((n,j)=>{if(n){let t=bits(j).map((v,i)=>v?'xyzw'[i]:'').join(''),x=Math.abs(n)/2**k;z.push((n<0?'−':z.length?'+':'')+(x===1&&t?'':x)+t)}})
 return z.join(' ')
}
function page(tag,no,stamp,draw,controls,facts,key,explanation,limits,method){
 $('tag').textContent=tag;$('index').textContent=no;document.querySelector('.stamp').textContent=stamp
 $('controls').innerHTML=controls;$('facts').innerHTML=facts;$('legend').innerHTML=key
 $('reading').innerHTML=[['What to look for',explanation],['What this establishes',limits]].map(([t,v])=>'<div><span class="label">'+t+'</span><p>'+v+'</p></div>').join('')
 $('methods').innerHTML='<p>'+method+'</p><p>Source checkpoint <b>1bf0a661</b> · '+refs[S.page].map(f=>'<a target="_blank" rel="noopener" href="'+base+f+'">'+f+'</a>').join(' · ')+'</p><p>All geometry is a drawing convention. No Euclidean metric, clock, sampled probability, physical identity or coherent control is derived from this display.</p>'
 sceneFor(S.page,draw)
}
function first(){
 let C=S.family?d.all[S.which]:d.square[S.pick],m=mask(C),sh=d.H.filter(h=>C.every(k=>d.H.includes(h^k)))
 const paths=C.map(k=>d.H.filter(h=>d.H.includes(h^k)))
 let path=[0,2].map(i=>{let z=paths[i].find(x=>paths[i+1].includes(x));return z?[paths[i].find(x=>x!==z),z,paths[i+1].find(x=>x!==z)].join(' – '):'axis pair'}),a=C[0]^C[1],b=C[2]^C[3]
 const internal=C.every(k=>d.S.includes(k))
 let control=choice('family',['Fixed actors','All 1,080 trees'])+(S.family?slider('which','Ordered tree',1079,1):select('pick','Parent configuration',d.square.map((r,i)=>'['+ r.slice(0,2).join(', ')+']   ×   ['+r.slice(2).join(', ')+']   ·   '+kind(mask(r)))))+
 (!S.family?'<div class="seg">'+[0,2,3].map((j,i)=>button(['Star','Stripe','Silence'][i],'pick '+j,S.pick===j)).join('')+'</div>':'')+
 '<div class="data">'+[0,2].map((i,j)=>'<div class="path"><span>'+C[i]+' ⊕ '+C[i+1]+' = <b>'+(C[i]^C[i+1])+'</b></span><span style="font-size:12px">'+path[j]+'</span></div>').join('')+'</div>'+
 span(small('Isolate parent'),'<div class="row tight">'+C.map((c,i)=>button('pqrs'[i]+' '+c,'focus '+(i===S.focus?-1:i),S.focus===i,'m')).join('')+'</div>')
 let inner=sh.length?'All four selected edges meet at axis '+sh[0]+'.':internal?'The two paths meet at one joint. Only the struts incident there give cross hits.':'This choice uses complementary axes directly. Positive production inside the ten profiles cannot supply them.'
 page('Parent selection',internal?'Internal':'Extended','01   /   K₅   •   PROFILE MODEL',()=>assembly(C,S.focus),control,
 outcome(m)+dim(inner)+span(button('Inspect this matrix →','inspect '+m,undefined,'link'),small('T7')),
 legend([turq,'U · p, q'],[orange,'V · r, s'],[mid,'Other profiles'])+dim('Drag to orbit'),
 'Each node is one of five complementary axes H. An edge is the XOR of its ends. The square 7 → 39 → 103 → 71 → 7 uses actors 32 and 64. Toggle Star, Stripe and Silence to keep those actors fixed while changing their parents.',
 'Every internal independent selection is a tree with two paths meeting at one vertex. That forces binary rank one. Of the 1,080 ordered trees, 120 first reverse at two calls, 480 at four and 480 at six, given the signed lifts.',
 'The five coordinates form a trigonal bipyramid for legibility. Axes and edges use the actual rank-eight labels. The ten edge profiles are disjoint from the five axes. The matrix compares p,q against r,s. Positive pairs and independence are required. The fixed list has twelve decompositions up to within-pair order. Exploding opens the joints for inspection.')
}
function interferometer(q,r){
 const neg=r===1, A='UV'.repeat(q/2),B='VU'.repeat(q/2)
 let z=tx(244,31,'Relative sign at the first scalar power',22,ink,'middle','Georgia')
 for(let k=0;k<2;k++){
   let x=134+220*k,col=k?O:T,letters=k?B:A
   z+=line(244,74,x,117,col,2)+line(x,117,x,198,col,2)+box(x-93,126,186,45,col,4)+tx(x,155,letters,20,'white')
   z+=tx(x,110,k?'Route B':'Route A',15,col)+tx(x,213,k?(neg?'−A':'＋A'):'A',19,col)
   for(let j=0;j<2;j++)z+=line(x,225,134+j*220,288,mid,1.4,k&&j?'5 4':'')
 }
 z+=box(180,50,128,35,ink)+tx(244,73,'Same input',16,'white')
 for(let j=0;j<2;j++){
    let x=134+220*j,on=j===Number(neg)
    z+=box(x-93,288,186,47,on?ink:'#cddad6',4)+tx(x,319,j?'(A − B) / 2':'(A + B) / 2',17,on?'white':ink)+tx(x,370,on?'A':'0',27,on?T:mid)
 }
 return svg(488,395,z,'Conditional route comparison, only the '+(neg?'difference':'sum')+' survives')
}
function cross(){
 let m=S.m,q=scalar(m),k=S.route?q:S.power,r=mRank(m),v=bits(m),rows=[v[0]^v[1],v[2]^v[3],v[0]^v[2],v[1]^v[3]],exit=r===1
 let selections='<div class="masks">'+seq(16).map(n=>button(mini(n)+n,'m '+n,m===n)).join('')+'</div>'
 let controls=choice('route',['Contacts','Joint readout'])+selections+span(button('Complement ↔ '+(15^m),'m '+(15^m)),ticks(rows))+span(small('Parent signs'),'<div class="row tight">'+seq(4).map(i=>button((bit(S.signs,i)?'−':'+')+'pqrs'[i],'signs '+(S.signs^(1<<i)),!!bit(S.signs,i),'m')).join('')+'</div>')+(S.route?'':slider('power','Power of UV',q,0,1))
 let word=t=>'<span class="word">'+seq(q).map(i=>'<span class="pill '+((t+i)%2?'v':'')+'">'+'UV'[(t+i)%2]+'</span>').join('')+'</span>'
 let facts=outcome(m)+mono('(UV)^'+k+' = '+productLabel(m,k))+
 span(word(0),word(1))+dim('At '+q+' calls per route the products '+(exit?'differ by −1. They induce identical full conjugation.':'agree literally. No longer same-multiset word has relative sign −1.')+' Grid parents '+d.grids[m].join(', ')+'.')
 page('Binary cross matrix','M'+String(m).padStart(2,'0')+' · '+character(m),S.route?'02   /   CONDITIONAL COMPARATOR':'02   /   INDEPENDENT PARENTS',S.route?interferometer(q,r):()=>tetra(m,S.signs),controls,facts,
 S.route?dim('Supplied common input and balanced recombination. No sensor is assumed.'):legend([turq,'U'],[orange,'V'],[gold,'Hit'],[pale,'Dashed miss'])+dim('Drag to orbit'),
 S.route?'With the same installed parents on both routes, the two equal-multiset products differ by a scalar. A balanced sum and difference would turn the relative sign into a port label. Conjugation alone erases the sign on both routes.':'Read the four matrix cells in row order p–r, p–s, q–r, q–s. Complementing all four preserves both row and column parities shown by the four bits. Compare masks 1 and 14. Their identical actor readings hide opposite scalar returns.',
 S.route?'For relative minus, the sign operation T takes the symmetric route into the antisymmetric route. The F09 compression defect PT(I − P)TP equals the symmetric projector P. This is an algebraic identity under the supplied control.':'The binary rank is the number of independent comparison directions. Exactly rank one admits opposite literal words with the same multiset and full signed action. The fourteen mixed masks fail at two calls. Eight succeed later.',
 'U and V are signed sums of x,y and z,w divided by √2. Each square is one. The power readout multiplies integer coefficients in the sixteen-grade algebra and divides by 2 to the displayed power. The first scalar power is the length of each illustrated route. Auxiliary directions required by singular parent tables lie outside this drawing. Grid uses the rank-six grade bank.')
}
function shield(){
 let n=S.paid,idx=S.shield,k=d.checks[idx],x=d.Z[idx>>4],y=d.Z[idx%16],ok=v=>!v.slice(0,n).some(Boolean),remain=d.checks.filter(ok).length
 let W=466,L=20,A=56,B=43,z=tx(214,19,'y   /   translation index',14,ink)
 for(let i=0;i<16;i++){z+=tx(A+(i+.5)*L,B-6,i,11,mid)+tx(A-9,B+i*L+14,i,11,mid,'end')}
 for(let j=0;j<256;j++){
   let X=A+j%16*L,Y=B+(j>>4)*L,on=ok(d.checks[j]),hit=d.checks[j][0]
   z+=box(X,Y,18.6,18.6,j===0?ink:on?turq:'#ccd6d3',1)
   if(hit)z+=line(X+4,Y+14,X+14,Y+4,on?'white':mid,1.4)
   if(idx===j)z+='<rect x="'+(X-.7)+'" y="'+(Y-.7)+'" width="20" height="20" fill="none" stroke="#d35417" stroke-width="3"/>'
 }
 z+='<text transform="translate(16 202) rotate(-90)" font-family="monospace" font-size="14" text-anchor="middle" fill="'+ink+'">x / index</text>'
 let counts=seq(8).map(i=>d.checks.filter(a=>!a.slice(0,i).some(Boolean)).length)
 for(let i=0;i<8;i++){
   z+=tx(404,62+i*39,'Q'+i,12,i===n?O:mid)+tx(450,62+i*39,counts[i],13,i===n?O:ink,'end')+box(396,68+i*39,54*counts[i]/256,4,i===n?orange:turq)
 }
 z+=tx(206,389,'Slash = all four cross bits change',13,mid)
 let control=slider('paid','Comparisons issued',7)+span(num(remain+' / 256'),small('still compatible'))+slider('x','Translation x',15)+slider('y','Translation y',15)+
 '<div class="seg">'+button('Original','shield 0')+button('Flip all hits','shield '+d.checks.findIndex(v=>v[0]))+button('Last rival','shield '+d.checks.findIndex((v,i)=>i&&v.slice(0,6).every(t=>!t)))+'</div>'
 let fact=span(mini(k[0]?0:15),ticks(k,n))+mono('x = '+x+'   y = '+y+'   ·   '+[3^x,35^x,4^y,68^y].join(' / '))+
 '<h3>'+(idx===0?'Original grades':ok(k)?'Undetected translation':'Translation excluded')+'</h3>'+dim(n?'Q'+n+' uses offsets '+d.queries[n-1].join(' and ')+'. Observed bits show differences from the original answers.':'No comparison has been issued.')
 page('Paired translations','Q'+n+' · d = 4','03   /   SURVIVING ALTERNATIVES',svg(W,399,z,'All 256 possible paired translations'),control,fact,legend([turq,'Survives'],[pale,'Excluded'],[ink,'Original'],[orange,'Selection']),
 'Select a grid cell or use the sliders. Translate 3 and 35 by x, then 4 and 68 by y. The fixed actors and every reading against the original four-space survive. Try Last rival. The first six readings agree even though the recorded grades changed.',
 'Seven tests isolate zero translation in the four-dimensional perpendicular space. For positive even dimension d, the sharp cost is 2d − 1. Identifying arbitrary offsets costs 2d bits. A perfect hardware copy passes every numerical check.',
 'The fixed comparison menu is B(x+a,y+b), with the reference term B(a,b) removed. Each query is a linear expression plus an optional shared quadratic B(x,y). After eliminating it from all but one equation, a quadratic cannot isolate zero on a binary three-space. Rows and columns index the ordered perpendicular grades '+d.Z.join(', ')+'. Bars use a linear scale with maximum 256.')
}
function orbit(){
 let p=S.phase,q=(p+(S.lag?3:1))%512,[a,j,k,b]=d.repairs[p],eligible=d.lag[p],r0=d.E[eligible[0]]
 if(S.lag)[a,j]=r0
 let name=S.lag?'a'+j:'a'+j+' ⊕ a'+k, hit=(x,i)=>+d.hits[x][i],rows=[d.trace,seq(512).map(i=>hit(a,i)),seq(512).map(i=>hit(j,i)^(S.lag?0:hit(k,i)))],colors=[mid,turq,orange]
 const at=(i,r)=>[238+r*Math.sin(i*Math.PI/256),224-r*Math.cos(i*Math.PI/256)]
 let z=''
 for(let t=0;t<3;t++){
    let r=176-t*27
    z+='<circle cx="238" cy="224" r="'+r+'" fill="none" stroke="#ccd8d4" stroke-width="17"/>'
    let path=''
    for(let i of seq(512))if(rows[t][i])path+='M'+at(i,r-9).map(v=>v.toFixed(2))+'L'+at(i,r+9).map(v=>v.toFixed(2))
    z+='<path d="'+path+'" stroke="'+colors[t]+'" stroke-width="'+(2.04-.31*t)+'"/>'
 }
 for(let i=0;i<512;i+=8){
   z+=line(...at(i,189),...at(i,i%64?193:199),mid)
   if(!(i%64))z+=tx(...at(i,214).map((v,j)=>v+j*5),i,15)
 }
 for(let i of [p,q])z+=line(...at(i,101),...at(i,204),ink,1.4)+dot(...at(i,101),3.8,ink)
 z+=tx(238,182,'PHASE PAIR',13,mid)+tx(238,217,p+' → '+q,28,ink,'middle','Georgia')+tx(238,244,'a'+a+'    1  1',15,T)+tx(238,266,name+'    1  1',15,O)
 for(let n=0;n<3;n++){
    for(let i of seq(32)){
      let u=(p-8+i+512)%512
      z+=box(45+i*12,463+n*13,10.5,10,rows[n][u]?colors[n]:'#ccd8d4',.5)
      if(n===0&&(u===p||u===q))z+=dot(50+i*12,455,3,ink)
    }
 }
 z+=tx(238,523,'32 consecutive positions · selected pair marked',13,mid)
 let control=choice('lag',['Adjacent','Lag three'])+slider('phase','First phase',511)+span(button('← Previous','phase '+((p+511)%512)),button('Start 88','phase 88'),button('Next →','phase '+((p+1)%512)))+
 span(small('Nine-bit trace window'),ticks(seq(9).map(i=>d.trace[(i+p)%512])))
 let profile='<path d="'+d.lag.map((v,i)=>'M'+(.6*i).toFixed(1)+' 52v-'+(v.length*.67).toFixed(2)).join('')+'" stroke="'+turq+'" stroke-width=".55"/>'+line(.6*p,0,.6*p,53,O,1.5)+dot(.6*p,52-.67*eligible.length,2.5,O)
 control+=span(small('Raw edges • lag three'),mono(eligible.length+' now'))+svg(308,54,profile,'Raw edges available for each start at lag three')+span(button('Min 2 · start 89','phase 89'),button('Max 74 · start 57','phase 57'))
 let facts='<h3>'+(S.lag?'Two raw actors':'One positive production')+'</h3>'+mono('a'+a+'  ×  ('+name+')')+
 (S.lag?dim(eligible.length+' raw edges work at this start. The display uses the first in the checked menu.'):dim('a'+j+' and a'+k+' hit each other. Their readings against the pair are '+[p,q].map(t=>hit(j,t)).join('')+' and '+[p,q].map(t=>hit(k,t)).join('')+'. The XOR is 11. Against a'+a+' their bits are '+b+' and '+(1-b)+'.'))+outcome(15)
 page('Alternating lap','527 turns / step','04   /   512 PHASES',svg(476,536,z,'Archived orbit with public and two actor readings'),control,facts,
 legend([mid,'Outer · public s'],[turq,'Middle · a'+a],[orange,'Inner · '+name]),
 'Select a tick to inspect its start. Read clockwise from zero. Coloured marks are ones. On a positive raw edge the later hit string is the XOR of consecutive earlier hits. Two adjacent ones therefore exclude a shared hit on the later actor. The positive production removes this obstruction.',
 'None of the 526 raw actor edges works at lag one. At lag three, 432 edges work somewhere. Across all starts there are 10,780 valid edge–start pairs. The bar chart shares the phase selection. The table supplies a verified example at every start for both menus. Addresses specify retained versions, with no guarantee of occurrence.',
 'The public trace uses one address of the alternating word. Readings are B(actor, initial profile at the displayed phase), before internal turns. The nine-bit windows are unique. All six pairings of the four displayed parents are one. An advancement uses 527 conditional turns. The positive repair assumes both versions and operands are accessible.')
}
const binary=v=>seq(8).map(j=>bit(v,7-j))
function centre(){
 let s=S.centre,h=d.basis[S.rel],e=h.filter(t=>t%2===0),o=h.filter(t=>t%2),pairs=seq(4).map(i=>(e[i]??0)+'/'+(o[i]??1))
 const u=S.phase>>1,v=S.v,sel=s===0?h:s===1?[0,8,256,264]:[2*u,2*v+1]
 let z=tx(255,22,'PHASE INDEX    /    ROW START + COLUMN',14,mid)
 for(let i of seq(16))z+=tx(41,61+i*15,i*32,12,mid,'end')
 for(let j=0;j<32;j+=4)z+=tx(55+j*13.2,43,j,12,mid)
 for(let j of seq(512)){
   let on=sel.includes(j),X=49+j%32*13.2,Y=50+Math.floor(j/32)*15
   z+=box(X,Y,11.5,13,on?(j%2?orange:turq):j%2?'#d3dddb':'#c3d2d0',1)
   if(s===0&&S.flip===j)z+=line(X+1,Y+6,X+10,Y+6,'white',2)
 }
 z+=line(20,306,473,306,'#a4b7b6')
 if(!s){
   for(let i=0;i<2;i++){
     z+=tx(20,345+i*52,i?'REV':'FWD',14,mid,'start')
     for(let k=0;k<4;k++){
        let name=pairs[i?3-k:k],x=65+k*103,y=320+i*52
        z+=box(x,y,98,40,i?ink:T,4)+tx(x+49,y+25,name,16,'white')
     }
   }
   z+=tx(245,452,'Grade 0    /    relative scalar '+(h.includes(S.flip)?'−1':'+1'),18,ink)
 }else if(s===1){
   z+=tx(245,337,'c = x₀ ⊕ x₈ ⊕ x₂₅₆ ⊕ x₂₆₄',21)
   for(let i=0;i<2;i++)z+=tx(40,375+i*46,['Internal','With s'][i],15,ink,'start')+box(132,359+i*46,283,20,T)+box(417,359+i*46,10,20,i?orange:pale)+tx(467,375+i*46,262+i,17,ink,'end')
   z+=tx(245,457,'Final direction enlarged for visibility',13,mid)
 }else{
   let bits=[binary(u^v),binary(v),binary(u)]
   bits.forEach((b,i)=>{z+=tx(37,344+i*48,['u ⊕ v','v','u'][i],17,ink,'start');b.forEach((v,j)=>z+=box(108+44*j,321+i*48,39,34,v?i===1?O:T:'#cad7d3')+tx(128+44*j,344+i*48,v,18,v?'white':ink))})
 }
 let controls=choice('centre',['Sign tests','Hidden grade','Pair key']),facts
 if(s===0){
   controls+=slider('rel','Basis reversal',246,1)+span(button('Four indices','rel 0'),button('Eight indices','rel 240'))+
   '<label class="stack">Sign of one representative'+select('flip','Sign flip',['No flip',...h.map(i=>'Negate phase '+i)].map(x=>x)).replace(/value="(\d+)"( selected)?/g,(_,i)=>'value="'+(+i?h[i-1]:-1)+'"'+(S.flip===(+i?h[i-1]:-1)?' selected':''))+'</label>'
   facts='<h3>247 independent tests</h3>'+mono('Support  { '+h.join(', ')+' }')+dim('The two 4-call routes differ by the product of the selected signs. The baseline gives +1 on every relation. Negating a representative changes each relation containing it. A negative result is conditional on this sign choice.')
 }else if(s===1){
   controls+=span(num('262 + 1'),small('central directions'))+dim('All 527 advance actors miss the nonzero grade c. The installed public reader s hits it.')
   facts=span(mono('s at the four phases'),ticks(sel.map(i=>d.trace[i])))+mono('XOR = 1')+dim('The full centre has 263 grade directions. At least one answer must come from beyond the orbit and actor span. Reading c gives no literal sign.')
 }else{
   controls+=slider('u','Even index u',255)+slider('v','Odd index v',255)
   facts='<h3>16 bits identify one pair</h3>'+mono('x'+2*u+' ⊕ x'+(2*v+1))+
   dim('Read u XOR v and v, then recover u with eight XORs. There are 65,536 admissible pairs. Building the sixteen readers from the verified actor lists uses 353 XORs with no shared sums.')
 }
 page('Three distinct tasks',['247 tests','263 directions','65,536 pairs'][s],'05   /   16 × 32',svg(490,470,z,'Phase support and '+['reversed words','invisible direction','pair decoder'][s]),controls,facts,legend([turq,'Even phase'],[orange,'Odd phase'])+dim(s?'Selected indices':'− flipped phase'),
 'The alternating orbit spans 265 dimensions. Its pairing has rank two, leaving a 263-dimensional centre. There are 510 independent endpoint masks with even parity on both sides. Their 247-dimensional kernel maps to grade zero.',
 'Under stable, freely signed representatives and all even–odd meetings, 247 reversal tests decide sign consistency. A scalar character on the centre takes another 263 independent bits. Joint cost is 510 under that stronger scalar interface.',
 'The first 240 relations use four indices on one parity side. Seven more use four on each side. Repeated partners pad an empty side. The chosen reference assigns +1 to the basis relations. Toggling signs is a counterfactual control. The ambient action, the orbit-only observer and a scalar character are separate.')
}
function receipts(){
 let k=S.rank,R=d.racks[k],controls=choice('mode',['Banks','PairFold','Limits']),facts,draw,cap
 if(!S.mode){
   controls+=choice('rank',['E6','U6','E8','U8'])+span(small('Installed profiles'),mono(R.bank.join(' ')))
   facts=span(num(R.edges.length+' hits'),num('Bit '+R.bit))+dim('First differences at grade 7')+mono(R.first.join(' ⊕ ')+' = '+R.p)+dim('Second differences at grade 39')+mono(R.second.join(' ⊕ ')+' = '+R.q)+dim('Accessible cross masks on independent positive resident pairs')+mono(R.direct.join(' · '))
   cap=legend([turq,'First hit only'],[orange,'Both hits'],[mid,'First miss']);draw=()=>rack(R)
 }else if(S.mode===1){
   controls+=choice('post',['00','01','10','11'])
   let a=S.post>>1,b=S.post&1
   facts='<h3>Delayed disclosure</h3>'+span(mono('Step 2 · cut 3'),num((3+a)+' / 96'))+span(mono('Step 3 · cut 3'),num((21-3*b)+' / 384'))+dim('Two committed bits a,b choose six initial entries. Four attempted moves per entry per step give exact path multiplicities.')
   let z=tx(241,36,'Prefix counts at cut 3',24,ink,'middle','Georgia')
   ;[2,3].forEach((i,j)=>{
     let y=111+j*162
     z+=tx(28,y-32,'STEP '+i+'    /    '+6*4**i+' PATHS',14,mid,'start')
     d.counts.forEach((C,l)=>{
        let v=C[i][2]
        z+=tx(28,y+l*29,l.toString(2).padStart(2,'0'),15,ink,'start')+box(62,y-12+l*29,331*v/21,15,S.post===l?(j?orange:turq):'#aabab7')+tx(77+331*v/21,y+l*29,v,15,ink,'start')
     })
   })
   draw=svg(482,395,z,'All four writer commitments at two ages');cap=legend([turq,'3 + a'],[orange,'21 − 3b'],[mid,'Other commits'])
 }else{
   controls+=choice('third',['Progress','Source','Sign'])
   let i=S.third,rows=[['Stopped','Continued'],['Original','Copied'],['A','−A']][i],ans=['Same pending cut','Same tables','Same Ad'][i]
   let z=tx(240,42,'Distinct worlds',25,ink,'middle','Georgia')
   for(let j=0;j<2;j++){
     let x=120+j*240
     z+=line(x,124,240,207,mid,1.6)+box(x-88,72,176,54,j?O:T,5)+tx(x,106,rows[j],18,'white')
   }
   z+=box(109,195,262,55,ink,5)+tx(240,228,ans,19,'white')+line(240,250,240,300,ink)+dot(240,300,4,ink)+tx(240,337,'Exact receiver must refuse',18,ink)
   facts='<h3>'+['An enabled turn can wait','A copy can agree forever','A scalar can disappear'][i]+'</h3>'+dim(['The legal prefix admits a stopped world. A subsequent protected effective act requires independent observation.','Simultaneous replacement of every accessible table preserves every adaptive numerical reply. Original attachment is a causal premise.','Conjugating by A or −A has exactly the same effect. Under a separately supplied coherent joint readout, the sum and difference ports can separate them.'][i])
   cap=legend([turq,'World A'],[orange,'World B'],[ink,'Observation']);draw=svg(480,380,z,'Indistinguishable world pair')
 }
 page('Observation boundary',['F18','Six bins','Countermodel'][S.mode],'06   /   '+['RESIDENT BANK','POSTED COUNTS','SEALED OBSERVER'][S.mode],draw,controls,facts,cap,
 'Switch E8 to U8. The first pool stays 118 while the second changes from 100 to 109. Their comparison separates the banks. A PairFold writer sees only the committed bits, so any two histories agreeing on them have the same posted evolution.',
 'The two-actor circuit, the count writer and the signed comparison have distinct continuation sets. A numerical prediction can succeed while original attachment, issuance and relative sign remain undecidable.',
 'The bank applies Tᵥ(x) = x ⊕ B(v,x)v. Pool the first changes at 7 and use each change as the actor at 39. All edges drawn are positive comparisons. The separate PairFold experiment sorts pairs after moves and holds at a wall. The counts are deterministic enumeration. They do not assert experienced frequencies.')
}
const displays=[first,cross,shield,orbit,centre,receipts]
$('graphic').addEventListener('click',ev=>{
 const fig=$('graphic').querySelector('svg')
 if(!fig)return
 const {x,y}=new DOMPoint(ev.clientX,ev.clientY).matrixTransform(fig.getScreenCTM().inverse())
 if(S.page===2){
   const col=Math.floor((x-56)/20),row=Math.floor((y-43)/20)
   if(col>=0&&col<16&&row>=0&&row<16)change('shield',row*16+col)
 }
 if(S.page===3){
   const r=Math.hypot(x-238,y-224)
   if(r>94&&r<230)change('phase',(512+Math.round(Math.atan2(x-238,224-y)*256/Math.PI))%512)
 }
})
function render(){
 document.querySelector('h1').textContent=title[S.page];$('dek').textContent=intro[S.page]
 document.querySelectorAll('nav button').forEach((b,i)=>b.setAttribute('aria-pressed',S.page===i))
 displays[S.page]()
}
function change(k,v){
 if(k==='inspect'){S.page=1;S.route=0;k='m'}
 if(k==='m')S.power=scalar(v)
 if(k==='pick'||k==='family'||k==='which')S.focus=-1
 if(k==='rel')S.flip=d.basis[v][0]
 if(k==='u')S.phase=2*v
 else if(k==='x')S.shield=v*16+S.shield%16
 else if(k==='y')S.shield=(S.shield&240)+v
 else S[k]=v
 render()
}
Object.defineProperties(S,{u:{get:()=>S.phase>>1},x:{get:()=>S.shield>>4},y:{get:()=>S.shield&15}})
document.querySelector('nav').innerHTML=names.map((name,i)=>button('<b>0'+(i+1)+'</b>'+name,'page '+i)).join('')
document.addEventListener('click',e=>{
 let b=e.target.closest('button[data-call]');if(!b)return
 let [k,v]=b.dataset.call.split(' ');change(k,+v)
 if(k==='inspect')document.querySelector('nav').scrollIntoView()
 if(!b.isConnected&&e.detail===0)document.querySelector('[data-call="'+b.dataset.call+'"]')?.focus({preventScroll:true})
})
$('controls').addEventListener('input',e=>{
 // Preserve the live slider node, pointer capture and focus during a redraw.
 let el=e.target,k=el.dataset.bind;if(!k)return
 let before=$('controls'),copy=before.cloneNode(false);before.id='live';copy.id='controls';before.after(copy)
 change(k,+el.value)
 for(let old of before.querySelectorAll('input,select')){
   let t=copy.querySelector('[data-bind="'+old.dataset.bind+'"]')
   if(!t)continue
   if(old.tagName==='INPUT'){
     old.value=t.value
     old.closest('label').querySelector('output').innerHTML=t.closest('label').querySelector('output').innerHTML
   }
 }
 const children=[...copy.children]
 if(before.children.length===children.length){
   children.forEach((t,i)=>{if(!t.matches('select')&&!t.querySelector('input,select'))before.children[i].replaceWith(t)})
 }else before.replaceChildren(...children)
 copy.remove();before.id='controls'
})
$('guide').onclick=()=>$('book').showModal();$('close').onclick=()=>$('book').close()
$('save').onclick=()=>exportView(S)
window.atlas={S,change,render,view,aim,mask,power,d,scalar,mRank}
render()
