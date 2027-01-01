const by=k=>document.getElementById(k), set=(k,v)=>by(k).innerHTML=v,
  status=(t,type='idle')=>'<div class="'+type+'">'+t+'</div>',
  tableHTML=(heads,rows,highlight=-1)=>'<table><thead><tr>'+heads.map(t=>'<th>'+t+'</th>').join('')+'</tr></thead><tbody>'+
    rows.map((row,i)=>'<tr class="'+(i===highlight?'focus':'')+'">'+row.map(t=>'<td>'+t+'</td>').join('')+'</tr>').join('')+'</tbody></table>',
  list=v=>v.length?'['+v.slice(0,9).join(', ')+(v.length>9?' …':'')+']':'∅'
let i=1,j=41,n=2,len=38,closed=false
const verdict=(...args)=>closed?status('Window closed · no reply','bad'):status(...args)
function render(){
  for(const [el,val] of Object.entries({i,j,iv:i,jv:j,n,span:len}))by(el).value=val
  by('expire').disabled=closed;by('fresh').disabled=!closed
  const {a,b,joint}=answer(i,j), {left,right,both}=candidates(i,j,n)
  for(let r=0;r<2;r++){
    const start=r?j:i, local=r?right:left, bits=r?b:a
    set(r?'b':'a','<small>Analyst · X'+(r?8:6)+' = '+samples[start][r]+' · h = '+h(start)+'</small>'+
    tableHTML(['Offset',...(r?eight:six)],range(n).map(d=>['+'+d,...read(r,start+d)]))+
    '<small>'+local.length+' compatible starts · '+list(local)+'</small>'+
    verdict(n>=3?'Solo XOR · '+bits.join(' ⊕ ')+' = '+toBit(bits):'Solo record · '+classify(local),n>=3?'good':'idle'))
  }
  const t=toBit(joint),bad=t!==h(i), matched=i===j
  const slogan=n<2?'One reading cannot guarantee recovery for every start.':matched?'The two issued windows start together in this experiment.':bad?'The shortcut flips h because the two mask-73 readings disagree.':'The shortcut agrees by coincidence. The two starts differ.'
  set('result',closed?'<b>Expired</b> · no bit is released. The analyst can still inspect the evidence below.':'<b>Analyst check</b> · '+slogan)
  set('joint','<b>Shortcut under an alignment premise</b>'+
    tableHTML(['Mask','58 · i','73 · j','1 · i+1'],[['Bit',joint[0],joint[1],n>1?joint[2]:'—']])+
    verdict(n<2?'Need a second reading':joint.join(' ⊕ ')+' = '+t+' · true h at i is '+h(i),n<2?'idle':bad?'bad':'good')+
    '<small>Shared start candidates · '+list(both)+'<br>Assuming alignment · '+classify(both)+'</small>')
  const exact=classify(left)
  set('possible','<b>Without an alignment premise</b>'+
    '<p>The observed local histories admit '+left.length+' × '+right.length+' = '+left.length*right.length+' ordered start pairs. The rank-six record governs the target bit.</p>'+
    verdict(exact==='both h bits'?'Ambiguous · withhold h':'Exact on this record · '+exact,exact==='both h bits'?'bad':'good')+
    (left.length===1&&right.length===1?
        verdict('Nine-bit keys · '+phaseKeys[left[0]]+' / '+phaseKeys[right[0]],left[0]===right[0]?'good':'bad'):
        '<small>To check index equality, try four local readings per side. With independent starts use the full Cartesian product.</small>'))
  set('len',len)
  const g=sync[len-1],a57=g.keys[i],b57=g.keys[j], hit=a57===b57
  set('bits',range(39).map(k=>k<len?'<span class="'+(a57[k]===b57[k]?'':'diff')+'">'+a57[k]+b57[k]+'</span>':'<span class="untested">–</span>').join(''))
  set('test',verdict(!hit?'Different prefixes · reject alignment':g.get(i).length===1?'Unique start on this orbit':'Same prefix · '+g.get(i).length+' starts remain',!hit?'bad':g.get(i).length===1?'good':'idle')+
    '<small>Left candidates · '+list(g.get(i))+'<br>Right candidates · '+list(g.get(j))+'</small>')
  const ks=[...new Set([12,13,38,39,len])].sort((x,y)=>x-y)
  set('threshold','<b>One shared linear question</b>'+
    tableHTML(['Length','Classes','h errors','73 errors'],ks.map(k=>[k,sync[k-1].count,sync[k-1].errors,sync[k-1].loss]),ks.indexOf(len))+
    '<p>Thirteen bits always determine h on this record. Thirty-nine are needed to determine mask 73 and the phase index in the worst case.</p>')
  set('counts',tableHTML(['Length','Six','Eight','Aligned'],windows.map((gs,k)=>[k+1,...gs.map(g=>g.count+' / '+g.errors)]),n-1)+
    '<small>Each cell gives distinct records / unavoidable errors. Across 262,144 independent pairs, '+census.plausible.toLocaleString('en-US')+' two-reading records also fit an aligned start. In '+census.bad.toLocaleString('en-US')+' of those cases, the shortcut gives the wrong h.</small>')
}
function preset(x,y,m=2,k=38){i=x;j=y;n=m;len=k;render()}
for(const el of ['i','iv','j','jv','n','span']){
 by(el).addEventListener('input',e=>{
    const x=Number(e.target.value)
    if(!e.target.value||!Number.isInteger(x)||x<+e.target.min||x>511)return
    if(el[0]==='i')i=x
    if(el[0]==='j')j=x
    if(el==='n')n=x
    if(el==='span')len=x
    render()
 })
 by(el).addEventListener('blur',()=>render())
}
for(const btn of document.querySelectorAll('.k'))btn.onclick=()=>{len=+btn.textContent;render()}
by('torn').onclick=()=>preset(1,41)
by('match').onclick=()=>preset(151,151)
by('align').onclick=()=>preset(i,i,n,len)
by('amb').onclick=()=>preset(1,1,1,12)
by('late').onclick=()=>preset(1,41,2,38)
by('advance').onclick=()=>preset(wrap(i+1),wrap(j+1),n,len)
by('expire').onclick=()=>{closed=true;render()}
by('fresh').onclick=()=>{closed=false;render()}
render()
