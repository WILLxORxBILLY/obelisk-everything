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
const titleOf={paper:'Paper lift',seven:'Full map',five:'Graph lift',eight:'Rank eight',best7:'Short prep',alt8:'Alt. eight',old:'Dwire'}
const timing={parallel:'Parallel',stagger:'Staggered',serial:'Serial',baseline:'Dwire'}

function timeline(m,start,t,discard){
 const {n,r,actors,R}=m,L=actors.length,{path,cut}=m.track(start,discard),d=Math.min(89,932/path.length),X=i=>139+i*d
 let s=label(23,32,'TURN INDEX')+box(X(t)-3,44,d+2,337,'none',4,ink,2)
 let rcol=i=>i===0?ink:i>L?teal:blue
 let top=81,step=25
 seq(n).forEach(i=>{
   let aux=i>=r,y=top+i*step
   s+=text(23,y+16,(aux?'Aux  ':'V  ')+2**(aux?i-r:i),16,aux?violet:ink,600)
   if(i===r)s+=bar(21,y-2,X(path.length),y-2,violet,1.2)
 })
 if(n===8)s+=text(23,top+8*step+26,'No auxiliary slots',16,muted,600)
 s+=text(23,354,'Actor',16,ink,600)+text(23,375,'Hit',16,ink,600)
 path.forEach(({v,actor,h},i)=>{
   let x=X(i),q=x+(d-4)/2,col=rcol(i)
   s+=center(q,66,i,16,col)+box(x,70,d-4,3,col,0)
   for(let j=0;j<n;j++){
     let y=top+j*step,b=bit(v,j),c=j>=r?violet:rcol(i)
     s+=box(x,y,d-4,21,b?c:pale,3)+center(q,y+16,b,14,b?'white':muted,b?700:400)
   }
   s+=center(q,354,actor??'–',14,col)+center(q,375,h??'–',15,h?teal:muted)
 })
 let end=path.at(-1).v,live=path[t].v,wrong=end!==start
 s+=label(X(1),32,'FORWARD',blue)+label(X(L+1),32,'INVERSE',teal)
 s+=text(1075,32,discard?'Clear auxiliary before undo':'Keep full return value',16,discard?rust:teal,600,'end')
 s+=tile(23,395,246,'STATE AT STEP '+t,live+'   ('+(live&R)+' | '+(live>>r)+')',ink,pale)
 s+=tile(281,395,239,'AT THE CUT',path[L].v+'  →  '+cut,discard?rust:blue,discard?coral:ice)
 s+=tile(532,395,240,'RESTORED V  /  AUX',(end&R)+'  /  '+(end>>r),wrong?rust:teal,wrong?coral:green)
 s+=tile(784,395,293,'COMPLETE RETURN',wrong?'Mismatch':'Exact',wrong?rust:teal,wrong?coral:green)
 return plate('Ordered turn sequence and full-state recovery',s)
}
function geometry(m,x,y){
 const {r,initial,carried,defect,D,pair,fwd,R}=m
 let s='', t=28, d=31
 const p=pair(x,y),q=pair(D(x),D(y))
 ;[initial,carried,defect].forEach((A,e)=>{
   let left=24+360*e,offset=left+35
   let col=[ink,blue,violet][e]
   s+=label(left,31,['INPUT PAIRING','TRANSPORTED V ONLY','AUXILIARY DEFECT'][e],col)
   for(let i=0;i<r;i++){
     s+=center(offset+i*d+14,64,2**i,15,bit(y,i)?rust:muted)
     s+=text(offset-9,89+i*d,2**i,15,bit(x,i)?rust:muted,600,'end')
     for(let j=0;j<r;j++){
       let z=offset+j*d,k=70+i*d,one=bit(A[j],i),sel=bit(x,i)&&bit(y,j)
       s+=box(z,k,t,t,one?col:pale,4,sel?rust:'none',2.5)
       s+=center(z+14,k+20,one,16,one?'white':muted)
     }
   }
   let v=[p,q,p^q][e]
   s+=badge(left,330,306,['B(X, Y)','B(DX, DY)','Bₑ(FX, FY)'][e]+'  =  '+v+'     ·     rank '+rank(A),col,[pale,ice,lilac][e])
 })
 s+=center(358,177,'⊕',32,muted)+center(713,177,'=',32,muted)
 s+=bar(24,382,1076,382)
 s+=tile(24,396,306,'INPUT VECTORS','X = '+x+'    Y = '+y,ink,pale)
 s+=tile(384,396,306,'AFTER TRANSPORT',fwd(x)+'    and    '+fwd(y),blue,ice)
 s+=tile(744,396,330,'ACTUAL LIFTED PAIRING',q+'  ⊕  '+(q^p)+'  =  '+pair(fwd(x),fwd(y)))
 return plate('The bilinear defect and its auxiliary realization',s)
}

function contacts(m,u,X,Y,Z,retry=false){
 const c=echo(m,u,X,Y,Z),q=retry?c.second:c.first
 const y=retry?c.feedback:c.y,Y1=retry?c.first.q:Y
 let s=''
 ;[['ACTOR',X,c.x],['SIGNAL',Y1,y],['READER',Z,c.z]].forEach(([name,v,p],i)=>{
   const l=24+272*i
   s+=box(l,16,256,47,ice)+label(l+12,45,name,blue)+text(l+238,46,v+'  →  '+p,21,blue,700,'end')
 })
 s+=box(840,16,236,47,green)+label(852,45,'PAIRING',teal)+text(1058,46,m.pair(c.x,y),21,teal,700,'end')
 const cols=[56,149,248,347,438,535,623,718,814,913,1020]
 const headings=['Site','Pulse','Actor','Start','Turn 1','Turn 2','Turn 3','Last Δ','Undo 1','Undo 2','Undo 3']
 headings.forEach((v,i)=>s+=center(cols[i],93,v,16,muted,600))
 q.lanes.forEach(({a,changed,h,d,v},j)=>{
   let at=104+j*32
   s+=box(24,at,1052,31,j%2===0?pale:'#fff',0)+box(396,at,272,31,ice,0)+box(672,at,92,31,d?green:pale,0)
   ;[a,changed,v,y,...h.slice(0,3),d,...h.slice(3)].forEach((n,i)=>{
     s+=center(cols[i],at+22,n,17,i===7?(d?teal:muted):i===10?teal:i>=4&&i<7?blue:ink,i===7||i===10?700:500)
   })
 })
 s+=bar(24,379,1076,379)
 s+=tile(24,393,315,'RAW  ⊕  CORRECTION  =  Q',q.raw+'  ⊕  '+q.fix+'  =  '+q.q,ink,pale)
 s+=tile(351,393,209,'SCALAR',c.out,teal,green)
 s+=tile(572,393,258,'REUSE TRANSPORT',c.first.q+'  →  '+c.feedback,blue,ice)
 s+=tile(842,393,234,'REPEATED Q',c.second.q)
 return plate('Same-resident comparison with the full lift and its return path',s)
}
function schedule(m,selected){
 let s=label(24,34,'TRANSPORT ORDER')+label(889,34,'PEAK AUXILIARY BITS')
 let legend=[['Transport',blue],['Keep',violet],['Project',rust],['Undo',teal]]
 legend.forEach(([t,c],i)=>{let x=262+146*i;s+=box(x,20,14,14,c,2)+text(x+22,33,t,16,c,600)})
 let intervals=[
    [[0,5,0],[2,4,0],[1,7,0]],
    [[0,4,0],[1,3,0],[5,7,0]],
    [[0,2,1],[3,5,0],[6,8,0]]
 ]
 const modes=['parallel','stagger','serial']
 modes.forEach((v,i)=>{
   let y=52+126*i
   const active=v===selected
   s+=box(21,y,1057,116,active?ice:pale,7,active?blue:'none')
   s+=text(36,y+47,timing[v],22,active?blue:ink,700)
   s+=text(36,y+76,(3-i)+' active '+(i===2?'slot':'slots'),16,muted)
   let unit=616/9
   intervals[i].forEach(([a,b,p],j)=>{
     let yy=y+10+33*j
     s+=center(204,yy+19,'XYZ'[j],16,ink)
     let tx=228+a*unit,ux=228+b*unit
     s+=box(tx,yy,unit-3,26,blue,3)+center(tx+unit/2-2,yy+19,'D',15,'#fff')
     s+=box(tx+unit,yy,(b-a-1)*unit-3,26,p?rust:violet,3)+center((tx+ux+unit)/2-2,yy+19,p?'Copy':(j===2?'Read':'Echo'),15,'#fff')
     s+=box(ux,yy,unit-3,26,teal,3)+center(ux+unit/2-2,yy+19,'D⁻¹',15,'#fff')
     if(p)s+=bar(ux+unit+6,yy+13,228+5*unit-3,yy+13,rust,3,'stroke-dasharray="6 5"')+center(228+4*unit,yy+6,'DX retained',13,rust)
   })
   s+=bar(868,y+16,868,y+100)
   s+=center(975,y+57,(m.n-m.r)*(3-i),33,violet,700)+center(975,y+86,'+ '+(i===2?m.r:0)+' projection bits',15,muted)
 })
 s+=text(25,462,'Phase widths are schematic. Each independent forward or inverse block costs '+m.actors.length+' turns.',17,muted)
 return plate('Simultaneous, staggered and serial lifetimes at the ingress ports',s)
}

function graph(m,u,kind='normal'){
 let s='',q=echo(m,u,21,4,8)
 let skipped=kind==='skip',cloned=kind==='both',damage=kind==='damage',stopped=kind==='stop'
 let b=kind==='normal'?teal:rust
 function block(x,y,caption,t1,t2,color=ink,bg=pale){
   s+=box(x,y,300,94,bg)+label(x+14,y+23,caption,color)
   s+=text(x+14,y+52,t1,19,color,700)+text(x+14,y+77,t2,16,color)
 }
 s+=label(24,29,'SUPPLIED AND DERIVED')+label(400,29,'INSTALLED PROFILES')+label(777,29,'SCHEDULED OPERATIONS')
 block(24,46,'01    PUBLIC STRUCTURE','Rank '+m.r+'   ·   B and g','Calibration fixes D = B⁻¹g',blue,ice)
 block(400,46,'02    ACTORS','Axis pins → '+m.actors.length+' actors',titleOf[m.name]+'   ·   '+m.n+' dimensions',blue,ice)
 block(776,46,'03    EXTERNAL ISSUE','Supply X, Y and Z','21, 4 and 8 at the ingress pins')
 s+=arrow(329,93,393,93,blue)+arrow(550,145,550,191,blue)+arrow(926,145,926,191,ink)
 block(24,199,'04    PROTECTED CAPTURE',cloned?'Echo uses equal shadow':skipped?'Missed resident pulse':m.r+' monitored residents',cloned?'Numerical match can pass':skipped?'Admission fails':'Return versions after change',cloned||skipped?rust:ink,cloned||skipped?coral:pale)
 block(400,199,'05    TRANSPORT',stopped?'No next command':q.states.join('   /   '),stopped?'The schedule ends here':'Carry all live coordinates',stopped?rust:violet,stopped?coral:lilac)
 block(776,199,'06    SAME-RESIDENT ECHO',stopped?'No interaction':'Actor → X′ → actor',stopped?'No observable displacement':'Collect last changes   ·   R = '+q.first.raw,stopped?rust:ink,stopped?coral:pale)
 s+=arrow(705,246,769,246,stopped?edge:violet)
 s+=bar(173,293,173,316)+bar(173,316,825,316)+arrow(825,316,825,296,stopped?edge:ink)
 s+=text(483,338,'Returned resident supplies both ends',15,muted,500,'middle')
 s+=arrow(926,299,926,356,stopped?edge:ink)
 block(776,364,'07    CORRECTION',stopped?'No result':'Q = '+q.first.raw+' ⊕ '+q.first.fix+' = '+q.first.q,stopped?'No reuse':'Z′ reads '+q.out+'   ·   repeat with '+q.feedback,stopped?rust:ink,stopped?coral:pale)
 block(400,364,'08    RETURN CHECK',damage?'Return data changed':stopped?'No live transport':'Reverse signals and lifts',damage?'Full equality fails':stopped?'Input remains at rest':'Test every profile coordinate',damage?rust:ink,damage?coral:pale)
 s+=arrow(769,411,707,411,stopped?edge:ink)+arrow(393,411,331,411,b)
 block(24,364,'09    RELEASE',skipped||damage?'Refused':stopped?'Stopped':cloned?'False acceptance':'Admitted · bit '+q.out,cloned?'Source premise violated':skipped||damage?'Suppress the response':stopped?'No response bit':'Commit after return checks',b,b===teal?green:coral)
 return plate('Dependencies from input calibration and physical mounting to the released bit',s)
}

const names={statements:'Assignments',turns:'Turns',peak:'Live bits',assigned:'Bound bits',bytes:'Source bytes',read:'Reads',other:'XOR calls',compare:'Compares'}
const cost=(row,k)=>row[k]??row.ops[k]??0
function selectedRows(kind,schedule,direct){
 const result=[]
 for(let r of [6,8]){
   const variants=r===6?['old','paper','seven','best7','five']:['old','eight','alt8']
   for(let v of variants){
      let options=costs.filter(a=>a.kind===kind&&a.variant===v&&a.n===r&&(v==='old'||Boolean(a.direct)===direct))
      let target=options.find(a=>a.schedule===schedule)
      if(!target)target=options.find(a=>a.schedule==='stagger')||options[0]
      if(target)result.push(target)
   }
 }
 return result
}
function prices(kind,schedule,direct,metric){
 const rows=selectedRows(kind,schedule,direct)
 let s='', max=Math.max(1,...rows.map(row=>cost(row,metric))),d=373/rows.length
 const col=[29,191,608,711,805,907,1019],labels=['PROGRAM',names[metric].toUpperCase(),'TURNS','READS','PEAK','ASSIGN','BYTES']
 labels.forEach((v,i)=>s+=i<2?label(col[i],36,v):center(col[i],36,v,14,muted,700))
 s+=bar(25,50,1075,50)
 rows.forEach((a,j)=>{
    let cy=55+j*d+d/2,c=a.variant==='old'?ink:a.n===6?blue:teal
    s+=text(29,cy+6,a.n+'   '+titleOf[a.variant],17,c,600)
    s+=box(191,cy-10,279,20,pale,2)+box(191,cy-10,279*cost(a,metric)/max,20,c,2)
    s+=text(543,cy+6,fmt(cost(a,metric)),18,c,700,'end')
    ;['turns','read','peak','statements','bytes'].forEach((key,i)=>s+=center(col[i+2],cy+6,fmt(cost(a,key)),17,ink,500))
    if(j<rows.length-1&&rows[j+1].n!==a.n)s+=bar(24,cy+d/2,1075,cy+d/2)
 })
 s+=bar(24,435,1076,435)
 s+=text(26,463,'Baseline in navy    /    rank six in blue    /    rank eight in green',17,muted)
 s+=text(1075,463,(kind==='setup'?'Calibration':kind==='data'?'Single read':'Reuse')+'    ·    '+(direct?'direct turns':'braid + read'),17,ink,600,'end')
 return plate('Cost of the emitted programs on the two installed geometries',s)
}
const keys=['turns','defect','echo','schedule','cost','dependencies']
const labels=['Transport','Defect','Contact','Schedule','Cost','Dependencies']
const titles=['Transport and restoration','The missing comparison','Inside the lifted contact','When are the slots occupied?','The price of one program','Dependencies of a released bit']
const subs=[
 'Each column after the input contains the entire profile after one issued turn. Reverse the actor order to undo the operation.',
 'The pairing on the projected inputs can differ from the original. The auxiliary coordinates account for that difference.',
 'Follow one signal through the resident, the common actor and the same resident again. Collect its final displacement.',
 'Three independent ingress profiles need different numbers of live slots depending on when each one is restored.',
 'A shorter transform can require extra preparation and return checks. Compare like-for-like bodies before the final audit.',
 'Read the numbered blocks in order of dependency. A source association and a command must enter the system externally.'
]
const notes=[
 'Columns start at zero. Blue indicates forward turns and green indicates undo. Purple marks the auxiliary register. The number at the bottom gives the full state and the pair of decimal masks (V | auxiliary). A hit of zero still consumes a scheduled turn.',
 'Weights on the margins identify the axis vectors. Orange borders show the terms selected by X and Y. The third matrix is the XOR of the first two. Its rank gives the sharp auxiliary dimension for a direct-sum symplectic lift on the full input space.',
 'Pulse shows the changed resident before its own restoration. The restored profile then acts twice on the signal. Last Δ is Turn 2 XOR Turn 3. Correct their sum by Y XOR cX using the pairing c of the two actual input profiles. Reuse transports the corrected Q.',
 'Each initialized lift at rank six has four auxiliary coordinates. Parallel keeps three live at once. Staggered releases the first two before the final reader. Serial projects the actor into charged storage, returns its original lift and then admits the signal. The extra profile is separate from the auxiliary count.',
 'Assign counts program assignments and peak counts logical bits under last-use reclamation. Reads count native read calls. Turns include capture, interaction, transport and undo. Bars use a shared zero and scale within this view. Interpreter memory, model wiring and external scheduling are separate.',
 'The calibrated metric determines the change of coordinates. It cannot guarantee which resident acts. An equal copy that replaces the monitored path can return the same bit. A failed return check suppresses the response. No calculation here issues its own next command.'
]
const caps=[
 'Rank 6   /   X = 21   /   13 forward turns and 13 inverse turns',
 'Rank 6   /   X = 21, Y = 4   /   defect rank 4',
 'U6   /   X = 21, Y = 4, Z = 8   /   full lift and protected return',
 'Rank 6   /   12, 8 or 4 live auxiliary bits   /   serial projection charged separately',
 'One scalar program   /   staggered ingress   /   direct turns',
 'U6   /   installed setup, commanded comparison and reuse'
]
function records(){
 let m=programs.paper
 return [timeline(m,21,13,false),geometry(m,21,4),contacts(m,true,21,4,8),schedule(m,'stagger'),prices('data','stagger',true,'statements'),graph(m,true)]
}

