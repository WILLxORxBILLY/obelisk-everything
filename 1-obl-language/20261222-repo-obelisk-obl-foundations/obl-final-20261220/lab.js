'use strict'
const el=k=>document.getElementById(k),data=JSON.parse(el('facts').textContent)
const all=(sel)=>[...document.querySelectorAll(sel)]
const set=(id,s)=>el(id).innerHTML=s
const menu=document.querySelector('nav')
el('menu').onclick=()=>el('menu').setAttribute('aria-expanded',menu.classList.toggle('open'))
menu.onclick=()=>{menu.classList.remove('open');el('menu').setAttribute('aria-expanded','false')}
document.addEventListener('keydown',e=>{if(e.key==='Escape')menu.onclick()})
const sections=all('main section')
function nav(){
 const z=sections.filter(x=>x.getBoundingClientRect().top<=128).pop()
 for(const a of all('nav a'))a.classList.toggle('hot',!!z&&a.hash==='#'+z.id)
}
window.addEventListener('scroll',nav,{passive:true});nav()
function future(k){
 all('[data-need]').forEach(b=>b.setAttribute('aria-pressed',Number(b.dataset.need)===k))
 const q=data.public[85].target,ones=q.map(()=>1)
 let out='',count=0
 function line(label,z){
  const n=z.reduce((s,v)=>s+v,0)
  return '<div class="bitrow">'+label+'<span class="lights">'+z.map(v=>v?'●':'○').join(' ')+'</span><strong>'+n+'/8</strong></div>'
 }
 for(const [label,l,r]of [['1 → 2',ones,q.map(x=>1-x)],['2 → 1',q,ones]]){
  const ok=(!(k&1)||l.every(Boolean))&&(!(k&2)||r.every(Boolean))
  count+=Number(ok)
  out+='<div class="route '+(ok?'good':'low')+'"><div class="tag">'+(ok?'✓ Eligible':'× Fails future test')+'</div><h3>'+label+'</h3>'+line('Left',l)+line('Right',r)+'</div>'
 }
 set('routes',out)
 const result=['Both orders answer correctly. The current promise leaves the order open.','Only 1 → 2 guarantees the left contact in every world.','Only 2 → 1 guarantees the right contact in every world.','Neither order suffices within two steps. One more step is enough.']
 el('outcome').textContent=result[k]
 el('extension').textContent=k===3?'Start with 1 → 2. If the second reply is zero, request 1 again. Both contacts are then ready. Restoring the complete original frame takes up to six requests.':''
 return count
}
all('[data-need]').forEach(b=>b.onclick=()=>future(+b.dataset.need))
future(0)
function metrics(pairs){
 return '<div class="metrics">'+pairs.map(([a,b])=>'<div><strong>'+a+'</strong><span>'+b+'</span></div>').join('')+'</div>'
}
function task(){
 const i=+el('which').value,m=data.public[i],d=data.exposure[i],s=data.selection[i],p=data.paths[i].paths
 const w=+el('world').value
 const words=s.words.map(v=>v.join(' → ')).join(' &nbsp; / &nbsp; ')
 set('taskResult',metrics([[d.minimum??'∅','Minimum traces'],[m.private??'∅','Private depth'],[m.best?.length??'∅','Strict depth']])+
 '<div class="verdict">'+(d.minimum===2?'Exact public inquiry.':d.minimum?'More than the answer becomes visible.':'No policy solves this menu.')+'</div>'+
 (words?'<p>Shortest strict orders<br><b>'+words+'</b></p>':'<p>All '+m.states+' distinct common-prefix states were searched. No permitted first split answers the question.</p>'))
 if(!p.length){set('path','<p>The target is '+m.target[w]+' in this world. The four allowed contacts cannot determine it reliably across the eight candidates.</p>');return 0}
 const rec=p[w],equal=p.filter(x=>x.answer===rec.answer),same=equal.filter(x=>String(x.split)===String(rec.split))
 const pair=x=>x.map(y=>'<code>'+y[0]+' → '+y[1]+'</code>').join(' ')
 set('path','<p>For answer 0 and answer 1, the attainable minimum pairs of trace counts are '+d.frontier.map(z=>'('+z.join(', ')+')').join(' or ')+'.</p>'+
 '<div class="call"><b>World '+rec.world+' · answer '+rec.answer+'</b><p>Each box shows request → reply. Restorations are listed by request number.</p>'+
 rec.path.map((z,j)=>'<div class="pathstep">Split '+(j+1)+' &nbsp; '+pair(z.forward)+'<div class="keys">Restore &nbsp; '+(z.restore.map(a=>a[0]).join(' · ')||'No change')+'</div></div>').join('')+
 '<p>Same answer &nbsp; '+equal.map(x=>x.world).join(', ')+'<br>Same transcript &nbsp; '+same.map(x=>x.world).join(', ')+'</p></div>'+
 '<p><a href="policies/Policy'+String(i).padStart(2,'0')+'.obl">Inspect this program ↗</a></p>')
 return p.length
}
function swap(i){
 el('which').value=i;privacyCurve()
 set('world',data.public[i].menu.map((w,k)=>'<option value="'+k+'">'+w+'</option>').join(''))
 all('[data-task]').forEach(b=>b.setAttribute('aria-pressed',+b.dataset.task===i))
 return task()
}
data.public.forEach(m=>el('which').add(new Option('Task '+m.i,m.i)))
el('which').onchange=()=>swap(+el('which').value);el('world').onchange=task
all('[data-task]').forEach(b=>b.onclick=()=>swap(+b.dataset.task))
swap(63)
function storage(){
 const i=+el('study').value,d=data.loss[i-1],k=+el('loss').value,b=Math.min(2,k),f=['old','one','lost'][b]
 const size=data.loss.reduce((p,x)=>p*BigInt(x[f]),1n)
 const ok=r=>r.firstLoss.every(v=>v===null||v>k)
 const part=data.radius.filter(r=>r.i===i)
 set('storage',metrics([[(size-1n).toString(2).length,'Joint bits'],[d[f],'Local states'],[d['g'+b],'Local groups']])+
 '<div class="verdict">'+data.radius.filter(ok).length+' of 175 original releases still meet both conditions.</div>'+
 '<p>Study '+i+' has '+d.n+' rows. Its private minimum is '+d.old+' with the full prior, '+d.one+' after one loss and '+d.lost+' after complete loss.</p>'+
 part.map(r=>'<div class="pathstep">Demand '+r.demand+' · '+(ok(r)?'retained':r.firstLoss.map((v,j)=>v!==null&&v<=k?(j?'excess disclosure':'recovery fails'):'').filter(Boolean).join(' and '))+'</div>').join('')+
 (i===7?'<p>Each prior has exactly one positive column. Five surviving readings locate it. Two erasures can hide any pair of positions.</p>':'')+
 '<p><a href="../Grand150/compiled/'+i+'.obl">Full-loss circuit ↗</a></p>')
 return [d[f],data.radius.filter(ok).length]
}
data.loss.forEach(d=>el('study').add(new Option('Study '+d.i,d.i)))
el('study').onchange=el('loss').onchange=storage;el('study').value=7;el('loss').value=1;storage()

function privacyCurve(){
 const i=+el('which').value,d=data.custody[i],v=data.frontier[i]
 const k=+el('capacity').value
 const r=el('resumption')
 if(!v[0]){
  r.textContent='Original worlds '+d.collision.join(' and ')+' are behaviorally equal and require opposite answers. More memory cannot separate them through this interface.'
  return null
 }
 r.innerHTML='<b>'+v[k-1]+' public transcripts required</b><p>There are '+d.profiles+' distinct initial behaviors. '+(v[k-1]===2?'An answer-only transcript permits exact resumption at this capacity.':'An answer-only transcript is insufficient at this capacity.')+'</p><div class="keys">The custodian must be able to acquire the private label. The optimum here may use a different inquiry from the example above.</div>'
 return v[k-1]
}
el('capacity').onchange=privacyCurve;privacyCurve()

function resume(){
 const z=+el('ans').value,k=+el('label').value,j=+el('edge').value,H=data.handoff
 const pair=[]
 for(let a=0;a<5;a++)for(let b=a+1;b<5;b++)pair.push([a,b])
 const rows=[]
 H.records.forEach(([r,u,v],n)=>{
  if(z!==r||k>=0&&u+2*v!==k)return
  const start=H.table[n],b=(a,c)=>a===c?0:(start>>pair.findIndex(([l,h])=>l===Math.min(a,c)&&h===Math.max(a,c)))&1
  const g=b(j,j+1),basis=[[0],[1],[2],[3],[4]]
  if(g){basis[j]=[j,j+1];basis[j+1]=[j]}
  let next=0
  pair.forEach(([l,h],t)=>{for(const i of basis[l])for(const a of basis[h])next^=b(i,a)<<t})
  rows.push([data.public[85].menu[n],start,g,next])
 })
 const options=[...new Set(rows.map(r=>r[2]))].sort()
 set('renew',metrics([[rows.length,'Matching states'],[options.join(' or '),'Possible reply'],[new Set(rows.map(r=>r[3])).size,'Next tables']])+
 '<div class="scroll"><table><thead><tr><th>Origin</th><th>Restored</th><th>Reply</th><th>After contact</th></tr></thead><tbody>'+rows.map(r=>'<tr>'+r.map(w=>'<td>'+w+'</td>').join('')+'</tr>').join('')+'</tbody></table></div>')
 return rows
}
for(let n of ['ans','label','edge'])el(n).onchange=resume
resume()
