// Shared vector source for live plates and paper pages.
const ink='#122f43',muted='#476475',teal='#007361',blue='#225db4',rust='#ad4514',violet='#72409c'
const pale='#f1f5f8',green='#d9f4eb',ice='#e1ecfc',coral='#ffe9da',lilac='#f0e6fb',edge='#c6d6df'
const w=1100,h=484
const esc=v=>String(v).replaceAll('&','&amp;').replaceAll('<','&lt;')
const text=(x,y,t,size=17,col=ink,weight=500,pos='start',more='')=>`<text x="${x}" y="${y}" font-size="${size}" fill="${col}" font-weight="${weight}" text-anchor="${pos}" ${more}>${esc(t)}</text>`
const center=(x,y,t,size=17,col=ink,weight=600)=>text(x,y,t,size,col,weight,'middle')
const label=(x,y,t,col=muted)=>text(x,y,t,14,col,700,'start','letter-spacing="1.3"')
const box=(x,y,dx,dy,color=pale,rad=5,border='none',bw=1)=>`<rect x="${x}" y="${y}" width="${dx}" height="${dy}" rx="${rad}" fill="${color}" stroke="${border}" stroke-width="${bw}"/>`
const bar=(x,y,u,v,c=edge,d=1,more='')=>`<line x1="${x}" y1="${y}" x2="${u}" y2="${v}" stroke="${c}" stroke-width="${d}" ${more}/>`
const arrow=(x,y,u,v,c=ink)=>bar(x,y,u,v,c,2)+`<path d="M0 -5 L10 0 L0 5 z" fill="${c}" transform="translate(${u} ${v}) rotate(${Math.atan2(v-y,u-x)*180/Math.PI}) translate(-8 0)"/>`
const plate=(title,s)=>`<svg xmlns="http://www.w3.org/2000/svg" role="img" aria-label="${esc(title)}" viewBox="0 0 ${w} ${h}" font-family="Arial, sans-serif"><title>${esc(title)}</title>${box(0,0,w,h,'white',0)}${s}</svg>`
const tile=(x,y,wd,name,value,col=teal,fill=green)=>box(x,y,wd,72,fill)+label(x+14,y+23,name,col)+text(x+14,y+54,value,23,col,700)
const badge=(x,y,wd,msg,color=ink,fill=pale)=>box(x,y,wd,33,fill)+center(x+wd/2,y+23,msg,17,color)

const keys=['capture','transport','lifetime','entropy','cost','dependencies']
const titles=['Every contributing root needs a witness','Carry the entire lifted profile home','What may a sealed answer certify?','How long can a held tag remain fair?','The bill for 1,761 scalar calls','Where does each distinction enter?']
const subs=[
'Inspect tag and payload separately. A physical visit counts even when its numerical contribution vanishes.',
'Each slot contributes three comparisons. The inverse sees the actual state left by its forward word.',
'Switch the source after three replies. Compare the old record with a separately acquired current value.',
'Keep one split fixed across all 512 starting phases. Change the lag of the four-slide sign, then inspect both cells.',
'Change the register schedule and accounting unit. Every matched run pays for its setup.',
'Trace the path of the input, the protected evidence, the retained operand and the right to issue a command.']
const notes=[
'At slot j, the target fⱼ changes by (wⱼ, eⱼ). Its local tag records the event and removing eⱼ gives the operand. Each tick must cross the monitored boundary, with the genuine actuator and an independent end signal.',
'Because each data word has zero auxiliary part, B(w, lift X) gives w · X. Three such bits yield the scalar contribution by AND. A zero reader can conceal a failed return, so the packet includes status.',
'The current-bank row is a counterfactual reference. It is unavailable to a sealed client. Rechecking the present bank needs new access. A delivered bit of zero is distinct from refusal.',
'The four tags 0, 5, 11 and 14 define a balanced split through lags 0 to 3. At lag 4 that cell has twelve more negative than positive signs. This horizon is independent of the issue budget.',
'Compiled service costs apply to the same successful workload. A scalar-only observer sees one bit per call. Opening the captured chart changes the information available inside the receiver.',
'Moving the entire reference system can leave every observable unchanged. Hidden extra terms can cancel numerically. Independent root attachment and a mandatory contribution boundary address separate failures.']
const caps=[
'Rank 6  /  U  /  the full six-event episode reaches END',
'Rank 6  /  U  /  X = 21, Y = 4, Z = 8  /  five forward turns per argument',
'Five requests permitted  /  new physical bank from request four onward',
'Entropy 36  /  held binary release, reader 51  /  one occupied name',
'Blueprint workload  /  1,575 reads at six and 186 at eight  /  fourteen setups',
'The lifetime monitor depends on service authority and retained state.']
const flag=(x,y,w,t,yes)=>badge(x,y,w,t,yes?teal:rust,yes?green:coral)
const bank=o=>(o.u?'U':'E')+o.r
function captureFig(o){
 let {r,u,fault}=o,c=capture(r,u,fault),a=c.rows,d=641/a.length,mid=i=>95+d*(i+.5)
 let s=label(22,30,'ARRIVAL ORDER')+label(770,30,'OPERAND CHECK')
 s+=bar(749,19,749,376)
 let names=['Tick','Ask','Tap','Word','Tag','Sticky']
 names.forEach((v,i)=>s+=text(22,72+i*43,v,16,muted,700))
 a.forEach((e,i)=>{
  let h=[i+1,e.ask+1,e.tag?e.site+1:'–',e.tag?e.word:'–',e.tag,e.dead?'×':'✓']
  h.forEach((v,j)=>{
   let bad=(j===5?e.dead:j>=2&&(!e.good||e.repeat)),val=j===3
   s+=box(mid(i)-d/2+2,48+j*43,d-5,36,bad?coral:val?ice:j>=4?green:pale)+center(mid(i),72+j*43,v,18,bad?rust:val?blue:j>=4?teal:ink)
  })
 })
 s+=text(22,333,'Slot numbers start at one. A dash marks an unseen tap.',16,muted)
 s+=text(22,365,'Undo traverses the actual writes in reverse order.',16,muted)
 let size=264/r
 seq(r).forEach(i=>{
   let y=46+i*size,va=c.words[i]
   s+=text(772,y+size/2+6,va,16,blue,700)
   seq(r).forEach(j=>{
     let b=dot(va,c.words[j]),good=(i===j)===(b===1)
     s+=box(812+j*size,y,size-3,size-3,good?b?teal:pale:coral)+center(810+(j+.5)*size,y+size/2+5,b,16,good?b?'white':muted:rust)
   })
 })
 s+=text(772,335,'Word     Gram matrix of the record',16,muted)
 s+=flag(771,349,301,c.gramOK?'Orthonormal':'Layout failed',c.gramOK)
 let good=c.ok&&!c.violation
 s+=tile(20,393,228,'OBSERVED / ACTUAL',c.count+' / '+(c.count+c.extra),blue,ice)
 s+=tile(258,393,231,'PARITY + MOD 4',c.mod?'Pass':'Fail',c.mod?violet:rust,c.mod?lilac:coral)
 s+=tile(499,393,266,'STICKY ROSTER',c.sticky?'Complete':'Failed',c.sticky?teal:rust,c.sticky?green:coral)
 s+=tile(775,393,305,'DECISION AT END',!c.end?'Pending':c.violation?'False acceptance':c.ok?'Admit':'Refuse',good?teal:rust,good?green:coral)
 return plate(titles[0],s)
}


function transportFig(o){
 let {r,q,u,damage}=o,a=compute(r,u,q,damage),n=actors[r].length
 let s=label(22,30,'REGISTER')+label(182,30,'FORWARD WORD',blue)+label(669,30,'REVERSE WORD',teal)
 let dx=923/(1+2*n)
 q.forEach((v,j)=>{
   let y=47+j*43,fw=walk(r,v),rv=walk(r,j===0&&damage?fw[n]&msk(r):fw[n],true)
   s+=text(22,y+24,['X','Y','Z'][j]+'    aux '+(fw[n]>>r),17,violet,700)
   fw.concat(rv.slice(1)).forEach((v,i)=>{
    let ink1=i===n?violet:i>n?teal:blue,fill=i===n?lilac:i>n?green:ice
    if(i===2*n&&v!==q[j]){ink1=rust;fill=coral}
    s+=box(154+dx*i,y,dx-5,36,fill)+center(151+dx*(i+.5),y+24,v,17,ink1)
   })
 })
 s+=bar(22,187,1078,187)+label(22,217,'CAPTURED')+label(195,217,'WORD')+label(337,217,'X HIT')+label(469,217,'Y HIT')+label(600,217,'Z HIT')+label(710,217,'TERM')
 a.lanes.forEach(({v,bits,p,answer},i)=>{
   let y=225+i*30
   s+=text(22,y+19,'Slot '+(i+1),16,muted)+center(218,y+19,v,17,ink)
   bits.forEach((b,j)=>s+=box(312+j*131,y,95,25,b?ice:pale)+center(359+j*131,y+19,b,16,b?blue:muted))
   s+=box(683,y,100,25,answer?green:pale)+center(733,y+19,answer,16,answer?teal:muted)
 })
 s+=tile(820,218,256,'PROFILE PRODUCT','Q = '+a.value,blue,ice)
 s+=tile(820,299,256,'RAW PARITY',a.raw,violet,lilac)
 s+=tile(820,380,256,'STATUS / REPLY',a.packet.join('  /  '),a.ok?teal:rust,a.ok?green:coral)
 return plate(titles[1],s)
}
function lifeFig(o){
 let rows=lifetime(o),s=label(22,32,'ATTEMPTS IN ONE EPISODE')+badge(782,12,290,o.fresh?'Fresh per request':'Sealed arithmetic',blue,ice)
 let Y=i=>66+54*i
 let names=['Request','Current bank','Current bit','Permits left','Reply','Decision']
 names.forEach((n,i)=>s+=text(22,Y(i)+24,n,17,muted,600))
 rows.forEach(({i,answer,ok,reason,remaining,reference},j)=>{
   let x=169+j*114
   let diff=ok&&answer!==reference
   let cs=[j+1,(o.changed&&j>=3?!o.u:o.u)?'U':'E',reference,remaining,ok?answer:'—',reason]
   cs.forEach((v,k)=>{
    let fail=!ok&&k>=4,d=diff&&[2,4].includes(k),alt=k===1||k===2,help=k>3
    s+=box(x,Y(k)-2,109,40,fail?coral:d?lilac:alt?ice:help?green:pale)+center(x+54,Y(k)+24,v,k===5?15:19,fail?rust:d?violet:alt?blue:help?teal:ink)
   })
 })
 if(o.changed)s+=bar(508,50,508,375,violet,2,'stroke-dasharray="4 3"')
 s+=tile(20,393,272,'INITIAL PERMITS',o.budget,blue,ice)
 s+=tile(302,393,247,'DELIVERED',rows.filter(t=>t.ok).length)
 s+=tile(559,393,266,'DIFFER FROM LIVE',rows.filter(t=>t.ok&&t.answer!==t.reference).length,violet,lilac)
 s+=tile(835,393,244,'REFUSED',rows.filter(t=>!t.ok).length,rust,coral)
 return plate(titles[2],s)
}
function entropyFig(o){
 let {lag,keep,refusal}=o,a=entropyData(phases.map(p=>p[1]),keep,refusal,lag)
 let s=label(20,32,'SIGNED EXCESS IN CELL 1')+label(746,32,'SIGN COUNTS AT LAG '+lag)
 let M=Math.max(16,...a.sums.map(Math.abs)),d=149/M,z=224
 s+=bar(724,19,724,461)+bar(47,z,704,z,muted)
 for(let m of [-M,M])s+=text(10,z-m*d+5,m,15,muted)+bar(47,z-m*d,704,z-m*d,edge,1,'stroke-dasharray="4 5"')
 a.sums.forEach((m,i)=>{
  let x=52+i*41,y=z-m*d,c=m<0?rust:m>0?blue:teal
  s+=box(x,Math.min(y,z)-1,31,Math.abs(m*d)+2,c,1)+center(x+15.5,m>0?y-10:y+20,m,15,c)
  s+=center(x+15.5,422,i,16,i===lag?violet:muted)
  if(lag===i)s+=box(x-3,46,37,386,'none',3,violet,2)
 })
 s+=text(49,457,'Lag from the original start, in blocks',16,muted)
 s+=badge(748,52,155,'Positive',teal,green)+badge(915,52,155,'Negative',rust,coral)
 ;[1,0].forEach((j,i)=>{
  let [p,n]=a.counts[j],y=117+i*103
  s+=text(748,y,'Cell '+j,17,ink,700)+center(930,y,p+' positive    ·    '+n+' negative',16,muted)
  s+=box(748,y+16,322,24,pale,0)+box(748,y+16,p*322/512,24,teal,0)+box(748+p*322/512,y+16,n*322/512,24,rust,0)
 })
 let m=a.sums[lag]
 s+=tile(747,306,324,'EXCESS   /   CELL 1',(m>0?'+':'')+m+'    ·    '+(m?'Biased':'Balanced'),m?rust:teal,m?coral:green)
 s+=text(748,412,'512 phase starts, counted once each.',16,muted)+text(748,443,refusal?'Cell 1 passes the damaged inverse.':'Cell 1 has the selected tags.',16,muted)
 return plate(titles[3],s)
}


const metrics={turns:'Turns',sites:'Root visits',compare:'Comparisons',change:'Boolean products',produce:'Produce calls',other:'XORs',read:'Indexed reads',statements:'Assignments',peak:'Peak bits'}
const policies=['Dwire','Blueprint 19','Sealed','Sealed','Live','Fresh']
const polNames=['Dwire','Blueprint 19','Sealed · dual','Sealed · ingress','Live echo','Fresh scalar']
function samples(schedule,mode='data'){
 return policies.map((p,i)=>{
   let list=[6,8].map(n=>{
    let get=(name,kind,route)=>{
      let opts=costs.filter(c=>c.name===name&&c.mode===kind&&c.n===n)
      let item=opts.find(c=>c.schedule===route)||opts.find(c=>c.schedule==='stagger')||opts[0]
      test(item,'missing '+name+' '+kind+' '+route+' '+n)
      return item
    }
    return {n,close:i<2?null:get("Close","close","once"),setup:get(i<2?p:'Capture','setup','once'),body:get(p,mode,i===2||i===5?'dual':i===1?'stagger':schedule)}
   })
   return {title:polNames[i],list}
 })
}
function bill(schedule,metric,choice){
 return samples(schedule).map(({title,list})=>{
  let totals=[0,0],combine=metric==='peak'?Math.max:(a,b)=>a+b
  for(let {n,setup,body,close} of list){
    if(choice!=='matched'&&choice!==String(n))continue
    let q=metric==='peak'||choice!=='matched'?[1,1]:n===6?[8,1575]:[6,186]
    if(close)totals[0]=combine(totals[0],q[0]*close[metric])
    ;[setup,body].forEach((v,i)=>totals[i]=combine(totals[i],q[i]*v[metric]))
  }
  return {title,totals,overall:combine(...totals)}
 })
}
function costFig(o){
 let {metric,choice,schedule}=o,a=bill(schedule,metric,choice),max=Math.max(1,...a.map(v=>v.overall)),peak=metric==='peak'
 let s=label(22,28,metrics[metric].toUpperCase())+badge(490,9,265,choice==='matched'?'Matched workload':'Rank '+choice+' · one call',teal,green)
 s+=label(781,30,'SETUP',violet)+label(889,30,'CALLS',blue)+label(998,30,peak?'MAX':'TOTAL')
 a.forEach(({title,totals,overall},i)=>{
  let y=60+i*56
  s+=text(22,y+22,title,17,ink,600)+box(191,y,544,29,pale,2)
  let [x,z]=totals.map(v=>v/max*544)
  s+=box(191,y,x,peak?13:29,violet,1)+box(191+(peak?0:x),y+(peak?16:0),z,peak?13:29,blue,1)
  s+=center(805,y+21,fmt(totals[0]),16,violet)+center(910,y+21,fmt(totals[1]),16,blue)+center(1028,y+21,fmt(overall),17,ink,700)
 })
 let m=a[2].overall,n=a[1].overall
 s+=bar(19,398,1079,398)+text(24,432,'Sealed dual vs Blueprint 19',18,ink,600)+text(290,432,fmt(Math.abs(n-m))+' '+metrics[metric].toLowerCase()+(n>=m?' saved':' added'),18,n>=m?teal:rust,700)
 s+=text(24,462,'Setup includes pilots and close on new routes. Peak bits measure the largest stage, excluding persistent inputs.',16,muted)
 return plate(titles[4],s)
}
function depsFig(o){
 let {r,u,q}=o,a=capture(r,u,o.fault),b0=compute(r,u,q,o.damage),x=origin(r,u)
 let emit=a.ok&&b0.ok
 const desc=[
 ['01   EXTERNAL ISSUE','Request the original roots',r+' roles   ·   '+bank(o)+'   ·   wait for END',blue,ice],
 ['02   LOCAL TURN','Observe each changed target',a.count+' ticks seen    /    '+(a.count+a.extra)+' events',blue,ice],
 ['03   ENDPOINT TAPS','Strip the private tag','Original monitors must stay fixed',blue,ice],
 ['04   END VERDICT',!a.end?'Pending':a.ok?a.violation?'False acceptance':'Complete and checked':'Refused','Sticky roster + frame test',a.ok&&!a.violation?teal:rust,a.ok&&!a.violation?green:coral],
 ['05   PRIVATE RECORD','Keep calibrated operands',a.ok?r+' words with the full lift':'No certified release',violet,lilac],
 ['06   PAID QUERY','Compare X, Y and Z',q.join('   ·   '),violet,lilac],
 ['07   RETURN','Undo any input transport',b0.ok?'Exact return on this input':'Return mismatch',b0.ok?teal:rust,b0.ok?green:coral],
 ['08   PERMISSION','Gate the output','Retain the remaining call budget',teal,green],
 ['09   RESPONSE',emit?'Scalar '+b0.raw:'No release',a.violation?'Source claim unsupported':'No new contact implied',emit&&!a.violation?teal:rust,emit&&!a.violation?green:coral]]
 let s=''
 desc.forEach(([tag,v,m,c,bg],i)=>{
  let row=Math.floor(i/3),col=row===1?2-i%3:i%3,x=22+369*col,y=20+134*row
  s+=box(x,y,316,103,bg)+label(x+13,y+25,tag,c)+text(x+13,y+56,v,19,ink,700)+text(x+13,y+83,m,16,c)
  if(i%3<2)s+=row===1?arrow(x-4,y+50,x-48,y+50):arrow(x+320,y+50,x+364,y+50)
  else if(i<8)s+=arrow(x+158,y+106,x+158,y+131)
 })
 s+=box(22,409,1054,55,pale)+text(39,443,'Origin 57   /   7 → 39 on '+bank(o)+'     ·     S = '+x.S+'     ·     C = '+x.C+'     ·     B(S,C) = '+x.hit,18,ink,700)+text(690,443,'Separate two-return experiment',17,muted)
 return plate(titles[5],s)
}
const figs=[captureFig,transportFig,lifeFig,entropyFig,costFig,depsFig]
const records=()=>figs.map(f=>f(defaults()))

