'use strict'
const $=id=>document.getElementById(id), html=(i,s)=>$(i).innerHTML=s
const S=D.service,F=D.f19,H=S.histories,letters='ABCDE',M=[22,41,73,134,97,146,148,104]
const num=i=>+$(i).value,idx=i=>$(i).selectedIndex,options=(i,a)=>html(i,a.map(x=>'<option>'+x+'</option>').join(''))
const tr=(a,c)=>'<tr class="'+(c?'chosen':'')+'">'+a.map(x=>'<td>'+x+'</td>').join('')+'</tr>'
const parity=v=>v?1^parity(v&(v-1)):0,B=(a,b)=>M.reduce((c,r,j)=>c^(((a>>j)&1)*parity(r&b)),0)
const byWord=w=>H.find(h=>h.w===w),neg=x=>x?'−':'＋'
function choose(n,w){
 $('n').value=$('set').value=n
 let items=(n==2?H.slice(2,4):H.slice(0,n)).map(h=>h.w)
 for(let i of ['word','replay','chosen']){
  options(i,items);$(i).value=items.includes(w)?w:items[0]
 }
}
function timeline(r,h){
 const a=(r.bank==='E'?[1,2,4,8]:[14,13,11,7]).concat([16,32,64,128,r.seed^r.z])
 let ops=S.layouts.find(x=>x.tag===r.bank&&x.h===r.seed).ops, rows=[],count=0
 const rec=(note,k=-1,actor=-1)=>rows.push({v:a.slice(),note,count,k,actor})
 rec('Pending · no delivery')
 for(let [i,j] of ops){a[j]^=a[i];count++;rec('Install '+i+' → '+j,-1,i)}
 if(String(a)!==String(r.installed))throw Error('installation')
 let k=0
 for(let c of h.w.slice(0,4)+'E'+h.w.slice(4)){
  let i=r.installed.indexOf(S.H[letters.indexOf(c)]^r.z),hit=B(a[i],a[7])
  if(hit){a[7]^=a[i];k++;count++}
  rec(c+' · '+(hit?'hit':'refused'),k,i)
  if(r.miss)break
 }
 for(let [i,j] of [...ops].reverse()){a[j]^=a[i];count++;rec('Undo '+i+' → '+j,-1,i)}
 if(String(a)!==String(rows[0].v))throw Error('restoration')
 return rows
}
function bank(r,h){
 let rows=timeline(r,h),end=rows.length-1
 $('tick').max=end
 let k=num('tick'),v=rows[k],t=idx('attack')
 html('slots',v.v.map((a,i)=>'<div class="'+(i===7?'active':k>=5&&k<=end-5&&S.H.includes(a^r.z)?'actor':'')+(i===v.actor?' mark':'')+'"><small>slot '+i+'</small><b>'+a+'</b></div>').join(''))
 html('now',k+' / '+end+' &nbsp; '+v.note)
 let offer=h.w.slice(0,4)+'E'+h.w.slice(4)
 html('track',rows.slice(6,-5).map((q,j)=>'<button data-j="'+(6+j)+'" class="'+(k===6+j?'active':q.note.includes('refused')?'warn':'')+'">'+offer[j]+'<b>'+q.v[7]+'</b></button>').join(''))
 let msg=r.miss?'The first comparison misses. Undo installation.':r.z?'The target passes a displaced chart. Only the additional panel rejects it.':'Genuine chart. The refusal at attempt ten follows four test hits.'
 html('caption','<b>B(128, '+r.z+') = '+r.miss+'</b> &nbsp; '+msg)
 $('caption').className='note'+(r.z?' warn':'')
 html('deliver','<span class="big">'+v.count+' / '+(end-1)+' writes</span>'+(k===0?'No act.':k===end?'Returned to the original nine grades.':'Incomplete. Depth advances on actual delivery only.')+' '+(r.miss?'One early miss.':'Eight hits, one refusal on completion.'))
 html('counter',['Every numerical response can agree. Custody needs an independent premise.','An unbound report admits the same tape on a stalled run. A protected receiver stays pending.','All grade probes agree. Only the coupled orientation read sees the late intervention.'][t])
}
function price(r,h,n){
 let f=idx('policy'),p=3+f,tail=n===2?2:n===16?4:f?9:7
 html('cost','<div class="big">'+(p+tail)+' reads</div><div class="bar"><b style="flex:'+p+'">'+p+'</b><b style="flex:'+tail+'">'+tail+'</b></div>One more source equation comes from the first test attempt.')
 html('memory',[2,16,44].map(m=>tr([m,2*m+1,4*m+1,Math.ceil(Math.log2(4*m+1))],n===m)).join(''))
 let [u,t,b,c]=r.raw
 let a='<b>'+r.bank+r.seed+' · z = '+r.z+'</b> &nbsp; '
 if(r.miss)a+='The early refusal skips the panel.'
 else{
  a+='u = '+u+', t = '+t+', '+(f?'b = '+b+', c = '+c:u?'b = '+b:'c = '+c)+' &nbsp; → &nbsp; '+(t&&!(u?b:c)?'true':'displaced')+' chart. '
  if(n===16){
   let x=t^B(h.g[1]^r.z,16),y=u^B(h.g[3]^r.z,r.installed[1]),m=B(h.g[6],96^r.z),l=1^B(h.g[7]^r.z,36^r.z)
   a+=(!f&&!r.z?'Read x at hold 2, overwrite u at 3. ':'At holds 1 and 3 overwrite t, u. ')+'Holds 6 and 7 finish the code. <b>x y m l = '+[x,y,m,l].join(' ')+'</b>.'
  }else if(n===44){
   let path=[],v=D.optimum['44word'].tree
   while(v[0]!=='return'){let b=parity(h.mask[v[0]]&v[1]);path.push(v[0]+letters[Math.log2(v[1])]);v=v[b?3:4]}
   a+='Clear u, consume t on the first coordinate. Cut and coordinate sequence &nbsp; <b>'+(f?D.optimum.implemented.map(([k,r])=>k+letters[Math.log2(r)]):path).join(' · ')+'</b>.'
  }else a+='Reread u and use the live target at cut 7 to convert t into the route bit.'
 }
 html('panel',a)
 let history=f?D.joint.levels:D.joint.adaptive
 html('bill',history.reduce((a,b)=>a+b))
 html('levels',history.map((v,i)=>'<div class="'+(i===num('tick')?'sel':'')+'">'+v+'<i style="height:'+(4+1.55*v)+'px"></i>'+i+'</div>').join(''))
 html('tail','<table>'+D.tail.six.map((v,i)=>tr([['None','Clear u','Clear t','Clear both'][i],v?'Possible':'Excluded'],i===1)).join('')+'</table>')
}
function effect(r,h,n){
 let e=idx('include'),a=h.effects[e],t=a.permutation,names='*ABCDE',svg=''
 for(let i=0;i<6;i++){
  let j=t.indexOf(names[i]),x=40+80*i,y=40+80*j,c=['#b84c18','#05766d','#8799a0','#05766d','#8799a0','#8799a0'][i]
  svg+='<path d="M'+x+' 43 C'+x+' 118 '+y+' 87 '+y+' 162" stroke="'+c+'" fill="none" stroke-width="5"/>'+
    [24,183].map(z=>'<circle cx="'+x+'" cy="'+z+'" r="18" fill="#152d39"/><text text-anchor="middle" fill="white" x="'+x+'" y="'+(z+6)+'">'+(names[i]==='*'?'H':names[i])+'</text>').join('')
 }
 html('perm',svg)
 html('maps',D.effect.costs.map(v=>tr([v.n,v.movers[e],4*v.n+1,v.receipt[e]],v.n===n)).join(''))
 let y=64
 for(let c of h.w.slice(0,4)+(e?'E':'')+h.w.slice(4)){
  let v=S.H[letters.indexOf(c)]^r.z;y^=B(y,v)*v
 }
 html('probe',r.miss?'Early miss. No closed test was delivered.':'Probe 64 → <b>'+y+'</b>. Its comparison with 64 gives '+B(y,64)+'. After the E convention correction the predicted sign is <b>'+neg(h.p)+'</b>.')
 html('mapnote','<b>'+h.w+' &nbsp; · &nbsp; H = hub.</b> '+(r.miss?'Diagram for the offered word at zero shift only. ':'')+(t[0]==='*'?'The hub returns its token. All eight admitted shifts give one map.':'The hub token ends at '+names[t.indexOf('*')]+'. The eight admitted shifts give eight different maps.'))
}
function cross(a,w){
 let b=a.slice()
 for(let j of w){let i=+j;[b[i],b[i+1]]=[(2*b[i]-b[i+1]+3)%3,b[i]]}
 return b
}
function rail(r,h){
 let x=idx('start')?F.b:F.a,o=idx('flip'),w=[...h.w].map(c=>F.letters[letters.indexOf(c)]).join('')
 if(r.miss){w='';o=0}
 let y=cross(x,w+(o?F.flip:'')),s=+(x[0]!==x[3]),post=+(y[0]!==y[3]),d=s^post,last=d?F.restore:'',z=cross(y,last)
 if(String(x)!==String(z)||d!==(r.miss?0:h.p^o))throw Error('rail')
 $('pulse').max=w.length+last.length
 let i=num('pulse'),v=i<w.length?cross(x,w.slice(0,i)):cross(y,last.slice(0,i-w.length))
 let tracks=[x],colors=['#056c65','#405783','#ae4b17']
 for(let c of h.w)tracks.push(r.miss?x:cross(tracks.at(-1),F.letters[letters.indexOf(c)]))
 tracks.push(y,z)
 html('paths',tracks.map((b,j)=>{
  let cx=34+85*j
  return '<text text-anchor="middle" x="'+cx+'" y="16" fill="#152d39">'+(j===0?'Entry':j===9?'Read':j===10?'Return':r.miss?'·':h.w[j-1])+'</text>'+b.map((a,k)=>{
   let cy=33+18*k
   return (j?'<path d="M'+(cx-76)+' '+cy+'h67" stroke="#bfceca" stroke-width="2"/>':'')+'<circle cx="'+cx+'" cy="'+cy+'" r="8" fill="'+colors[a]+'"/><text x="'+cx+'" y="'+(cy+4)+'" fill="white" text-anchor="middle" style="font:12px monospace">'+a+'</text>'
  }).join('')
 }).join(''))
 html('rail','<div class="three">'+[['Entry',x],['Crossing '+i,v],['Restored',z]].map(([name,b])=>'<div class="box"><small>'+name+'</small><div class="big mono">'+b.slice(0,3).join('')+' · '+b.slice(3).join('')+'</div></div>').join('')+'</div>')
 html('signnote',r.miss?'First refusal. No letter reaches the auxiliary tuple.':('Predicted <b>'+neg(h.p)+'</b> &nbsp; · &nbsp; before '+s+', after '+post+' &nbsp; → &nbsp; enacted <b>'+neg(d)+'</b>. &nbsp; '+(d?'Apply 1034.':'Apply identity.')+' &nbsp; '+w.length+' + '+last.length+' positive crossings.'+(o?' The intervention is external and applied at 212.':'')))
 let b=num('dim')
 html('budget','<span class="big">'+b+'D &nbsp; '+(b===1?'Impossible':b===4?'100%':'50%')+'</span>'+(b===1?'Cannot return both orientations.':'Best single-use worst-case order score with exact signal return.'))
}
function draw(){
 let r=S.worlds.find(a=>a.bank===S.layouts[idx('layout')].tag&&a.seed===S.layouts[idx('layout')].h&&a.z===num('shift')),h=byWord($('word').value),n=num('n')
 bank(r,h);price(r,h,n);effect(r,h,n);rail(r,h)
}
options('layout',S.layouts.map(x=>x.tag+' · '+x.h));$('layout').selectedIndex=2
options('shift',S.shifts);choose(16,'ABCDDABC')
for(let el of document.querySelectorAll('input,select'))el.oninput=()=>{
 if(['n','set'].includes(el.id))choose(+el.value,$('word').value)
 if(['word','chosen','replay'].includes(el.id))choose(num('n'),el.value)
 draw()
}
for(let [j,w] of [['odd','ABCDDABC'],['even','ABCDDCBA'],['swap','ABBACDDC']])$(j).onclick=()=>{choose(j==='swap'?44:num('n'),w);$('shift').value=0;draw()}
for(let [j,z] of [['hidden',134],['early',9],['reset',0]])$(j).onclick=()=>{$('shift').value=z;draw()}
$('track').onclick=e=>{let b=e.target.closest('button');if(b){$('tick').value=b.dataset.j;draw()}}
for(let [j,d] of [['prev',-1],['next',1],['end',20]])$(j).onclick=()=>{$('tick').value=num('tick')+d;draw()}
draw()
