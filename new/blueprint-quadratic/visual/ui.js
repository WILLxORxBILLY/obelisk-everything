const speed=paired.map(t=>({...t,name:t.name+' paired',steps:[{queries:t.requests.map(x=>x.slice(1))}]}))
const other=[...speed,
 {name:'Walk',n:6,frame:walk.frame,steps:[{queries:more[0]}]},
 {name:'Third',n:6,frame:more[2].frame,steps:[{queries:more[1]}]}
]
const allRecords=traces.concat(other)
const by=id=>document.getElementById(id)
let tab=0,r=r8,si=0,qi=0,changes=preset.slice(),wi=3,rank=64
function pick(label,id,opts,value){
 return `<label>${label} <select id="${id}">${opts.map(([a,b])=>`<option value="${a}" ${a===value?'selected':''}>${b}</option>`).join('')}</select></label>`
}
const btn=(id,name)=>`<button id="${id}">${name}</button>`
const runner=(title,n,j)=>btn('prev','Back')+`<label>${title} <input type="range" min="1" max="${n}" value="${j+1}" id="slider"></label>`+btn('next','Next')
const costs=r=>{
 const m=sum(r.steps.map(st=>st.queries.length)),f=sum(r.steps.map(st=>st.queries.filter(q=>q[3]!==q[4]).length))
 return [m,f,m*turns(r.n)]
}
by('ledger').innerHTML='<tr><th>Trace</th><th>Cell sizes</th><th>Calls</th><th>Flips</th><th>Turns¹</th><th>Recovered frame</th></tr>'+traces.concat(speed).map(q=>'<tr>'+[q.name,q.history?q.history.map(c=>c.e.length).filter((s,i,A)=>!i||s!==A[i-1]).join(' → '):q.steps.map(a=>a.basis.length).join(' → '),...costs(q),q.answer.join(', ')].map(s=>'<td>'+s+'</td>').join('')+'</tr>').join('')+'<tr><td colspan="6">¹ Signal, capture and inverse turns for data calls. Setup, routing, controller and arithmetic are separate.</td></tr>'
by('nav').innerHTML=labels.map((k,i)=>`<button id="tab${i}" onclick="show(${i})"><span>0${i+1}</span>${k}</button>`).join('')
function show(i=tab){
 tab=i
 for(let k=0;k<5;k++)by('tab'+k).setAttribute('aria-pressed',tab===k)
 by('heading').textContent=title[i]
 by('sub').textContent=sub[i]
 by('explain').textContent=note[i]
 by('flips').hidden=i!==2
 by('fig').scrollLeft=0
 const st=r.steps[si]
 let p=''
 if(i===1&&other.includes(r)){ r=r6;si=qi=0 }
 if(i<2)p+=pick('Trace','trace',(i===0?allRecords:traces).map(q=>[q.name,q.name.replace('noisy',' · noisy')]),r.name)+(other.includes(r)?'':pick('Split','split',r.steps.map((q,k)=>[k,(k+1)+' of '+r.steps.length]),si))
 if(!i)p+=runner('Read',st.queries.length,qi)
 if(i===0)p+=btn('corrupted','Next flip')
 if(i===2)p+=btn('clean','Clean')+btn('sample','Recorded flips')+btn('tie','Four-flip tie')+btn('wrong','Five-flip mistake')+'<small>Or toggle a paid position below</small>'
 if(i===3)p+=runner('Round',walk.events.length,wi)+btn('fault','Next flip')
 if(i===4)p+=`<label>Rank <input type="range" id="size" min="4" max="256" value="${rank}"></label>`+[6,8,16,64,256].map(n=>btn('at'+n,n)).join('')
 by('controls').innerHTML=p
 if(i<2){
  by('trace').onchange=e=>{r=allRecords.find(r=>r.name===e.target.value);si=qi=0;show()}
  if(by('split'))by('split').onchange=e=>{si=+e.target.value;qi=0;show()}
 }
 if(i===0||i===3){
   const slide=by('slider')
   slide.oninput=()=>{ if(i===0)qi=slide.value-1;else wi=slide.value-1;render() }
   by('prev').onclick=()=>{slide.stepDown();slide.oninput()}
   by('next').onclick=()=>{slide.stepUp();slide.oninput()}
   if(i===0){
      const q=st.queries
      by('corrupted').disabled=q.every(t=>t[3]===t[4])
      by('corrupted').onclick=()=>{
        let j=q.findIndex((t,j)=>j>qi&&t[3]!==t[4])
        if(j<0)j=q.findIndex(t=>t[3]!==t[4])
        slide.value=j+1;slide.oninput()
      }
   }
   if(i===3)by('fault').onclick=()=>{
     const j=walk.events.findIndex((e,j)=>j>wi&&e.flips)
     slide.value=(j<0?0:j)+1;slide.oninput()
   }
 }
 if(i===2){
   for(const [id,v] of [['clean',[]],['sample',preset],['tie',witness.slice(0,4)],['wrong',witness.slice(0,5)]])by(id).onclick=()=>{changes=v.slice();render()}
   by('flips').innerHTML=range(21).map(i=>btn('flip'+i,i+1)).join('')
   for(let j=0;j<21;j++)by('flip'+j).onclick=()=>{changes=changes.includes(j)?changes.filter(a=>a!==j):changes.concat(j);render()}
 }
 if(i===4){
   by('size').oninput=e=>{rank=+e.target.value;render()}
   for(let n of [6,8,16,64,256])by('at'+n).onclick=()=>{rank=n;by('size').value=rank;render()}
 }
 render()
}
function render(){
 let msg,svg,extra
 const st=r.steps[si]
 if(tab===0||tab===3){
    const el=by('slider')
    by('prev').disabled=el.value===el.min
    by('next').disabled=el.value===el.max
 }
 if(tab===0){
   const q=contact(r,st.queries[qi])
   svg=drawQuery(q)
   msg=`Read ${qi+1} of ${st.queries.length}  ·  C(${q.X}, ${q.Y}, ${q.Z}) = ${q.answer}  ·  received ${q.wire}  ·  ${turns(r.n)} turns${q.answer!==q.wire?'  ·  channel flip':''}`
   extra=`The capture uses ${q.pulses.join(' then ')} and its inverse sequence. Each signal takes ${6*q.n} turns including undo, plus ${2*q.n*q.pulses.length} capture turns across ${q.n} residents. Full run with ${costs(r)[0]} calls and ${costs(r)[2]} turns. Setup and orchestration cost extra.`
 }
 if(tab===0&&r.history){
   let j=qi
   for(const c of r.history){
     if(j<c.bits.length) {
       extra+=' Current column y = '+c.y+'. Side dimensions '+c.A.length+' and '+c.B.length+'. After all '+c.bits.length+' reads it splits into '+c.u+' and '+c.v+' and gives dimensions '+c.left+' and '+c.right+'.'
       break
     }
     j-=c.bits.length
   }
 }
 if(tab===0&&r.name==='Walk')extra+=` Round ${Math.floor(qi/45)+1}, position ${qi%45+1} of 45. The Rollback view tracks the resulting state.`
 if(tab===0&&r.name==='Third')extra+=` Third frame trial with 49 acquisition and 384 validation calls. This call is for ${qi<49?'acquisition':'validation'}. Six validation discrepancies met the acceptance threshold of 48.`
 if(tab===1){
   svg=drawSplit(st)
   msg=`${r.name}  ·  ${st.queries.length} reads here  ·  ${costs(r)[0]} over all splits  ·  final frame {${r.answer.join(', ')}}`
   extra=`The chosen cell has dimension ${st.basis.length}. Its ${st.complement.length} free directions need only ${choose2(st.complement.length)} clean scalar values. ${r.noise?'This coded run pays for additional noisy readings.':'The clean run asks each needed scalar once.'} Select a later split to inspect a child when one exists.`
 }
 if(tab===2){
   const b=rowBoard(1,changes)
   svg=drawNoise(b)
   msg=`${changes.length} flips  ·  nearest distance ${b.best}  ·  ${b.count} nearest  ·  ${b.best>3?'refuse':word(b.A)===word(b.at)?'correct':'incorrect'}`
   extra='Static input from U6noisy at the first split. Only the recorded three flips belong to that trial. The other changes are exploratory. This small display checks all 64 possible messages as a separate control on the polynomial decoder.'
   for(let i=0;i<21;i++)by('flip'+i).setAttribute('aria-pressed',changes.includes(i))
 }
 if(tab===3){
   const e=walk.events[wi]
   svg=plotWalk(walk,wi)
   msg=`U6  ·  round ${e.step}  ·  ${e.action}  ·  ${e.step*45} calls so far  ·  ${walk.queries} in total`
   extra=`${e.action==='pop'&&!e.failed?'An impossible state causes this rollback despite zero mismatches.':e.failed?'The random check found a mismatch.':e.flips?'The flipped data bit enters the prefix. A later check can still reject it.':'No failed comparison in this step.'} Final frame {${walk.answer.join(', ')}}. This schedule and the independent block code are separate methods.`
 }
 if(tab===4){
   svg=drawCost(rank)
   const f=series.H[rank],p=series.P[rank]
   msg=`Rank ${rank}  ·  expected saving ${(p-f).toFixed(2)} calls (${(100*(1-f/p)).toFixed(1)}%)  ·  ${(f/series.info[rank]).toFixed(2)} × entropy`
   extra='All curves assume the public calibration is available. A reusable product has only frame degrees of freedom. The larger ambient family permits defects that break reuse. The paired algorithm recovers two complementary directions from one column. All expectations use a uniform nontrivial selector at each split.'
 }
 by('fig').innerHTML=svg; by('readout').textContent=msg; by('extra').textContent=extra
}
show(0)
