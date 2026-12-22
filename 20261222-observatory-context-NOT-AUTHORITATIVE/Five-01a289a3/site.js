const $=q=>document.querySelector(q), $$=q=>[...document.querySelectorAll(q)]
const {rows,msg,books,prices,copy,names}=DATA
function page(id){
 $$('section').forEach(s=>s.classList.toggle('on',s.id===id))
 $$('nav button').forEach(s=>s.classList.toggle('on',s.dataset.page===id))
 if(id==='ledger') entries()
 if(id==='lab') draw()
}
function doc(name){
 page('library')
 $('#book').innerHTML=books[name].body
 $$('#books button').forEach(b=>b.classList.toggle('on',b.dataset.doc===name))
 $('nav').scrollIntoView()
}
for(let [key,b] of Object.entries(books)){
 let button=document.createElement('button');button.dataset.doc=key;button.textContent=b.name;$('#books').append(button)
}
$('#book').innerHTML=books.Copy.body
document.addEventListener('click',e=>{
 const t=e.target.closest('button,a')
 if(!t)return
 if(t.dataset.page)page(t.dataset.page)
 if(t.dataset.doc){e.preventDefault();doc(t.dataset.doc)}
 if(t.hash&&/^#[JOCBPX]\d{3}$/.test(t.hash)){
  e.preventDefault();$('#search').value=t.hash.slice(1);$('#which').value='';page('ledger')
  let r=$(t.hash);if(r){r.open=true;r.scrollIntoView()}
 }
})
const esc=s=>s.replaceAll('&','&amp;').replaceAll('<','&lt;').replaceAll('>','&gt;')
const searchable=rows.map(r=>({...r,s:[...Object.values(r),...msg[r.id].map(v=>v.text)].join(' ').toLowerCase()}))
function entries(){
 let q=$('#search').value.toLowerCase().trim(),p=$('#which').value
 let list=searchable.filter(r=>r.id.startsWith(p)&&r.s.includes(q))
 if($('#sort').selectedIndex)list.sort((a,b)=>a.first.localeCompare(b.first))
 $('#count').textContent=list.length+' of '+rows.length+' entries · Search includes full visible message text'
 $('#entries').replaceChildren()
 for(let r of list){
  let d=document.createElement('details');d.id=r.id;d.className='entry'
  d.innerHTML='<summary><b>'+r.id+'</b>'+esc(r.question)+'</summary>'
  d.ontoggle=()=>{
   if(!d.open||d.children.length>1)return
   let box=document.createElement('div')
   box.innerHTML='<div class="meta">'+names[r.id[0]]+' · '+r.first+' · '+r.themes.split(',').join(' / ')+'</div><dl>'+[['Retained premise',r.record],['Test or obstruction',r.test],['Conclusion and limits',r.result]].map(([a,b])=>'<dt>'+a+'</dt><dd>'+esc(b)+'</dd>').join('')+'</dl><div class="meta">Theme profile '+r.present+' · '+r.peers+' matching entries including this one · '+(r.probeOffsets?'Selected lookahead +'+r.probeOffsets:r.peers===1?'Unique at this turn':'Same topic future · see revision check')+' · <a href="receipts/'+r.receipt+'.json">Native receipt, step '+r.step+'</a></div>'
   let text=document.createElement('details');text.innerHTML='<summary>Read all '+msg[r.id].length+' messages and source ordinals</summary>'
   text.ontoggle=()=>{
    if(!text.open||text.children.length>1)return
    for(let m of msg[r.id]){let label=document.createElement('div');label.className='meta';label.textContent=(m.supp?'Later completion · ':'')+({U:'User',A:'Answer',C:'Commentary'}[m.role])+' · '+m.time+' · ordinal '+m.o;let pre=document.createElement('pre');pre.textContent=m.text;text.append(label,pre)}
   }
   box.append(text);d.append(box)
  }
  $('#entries').append(d)
 }
}
$('#search').oninput=entries;$('#sort').onchange=entries;$('#which').onchange=entries
$('#clear').onclick=()=>{$('#which').value=$('#search').value='';entries()}
function draw(){
 const g=$('#gate').value,c=g==='copy',s=$('#T')
 s.max=c?20:12;const t=+s.value;$('#age').value=t
 let a=c?copy.map(d=>d.minimum):prices[g+'-2-front'],b=c?copy.map(d=>d.forecast):a.map((_,i)=>i?16:8)
 $('#description').textContent=c?'Start with any of the 32,768 two-cell menus. Each command adds one of 15 triples. The only required answer at any stopping point is the optimum dimension β, one of 4, 8 or 16.':'Start at any phase of the four-phase clock with any two-bit queue. Shift once each update. Closed phases append the scheduled bit from 0011. At open phases either bit can be requested. Read the phase and oldest bit.'
 const fmt=x=>x.toLocaleString('en-US')
 $('#stats').innerHTML=[['Predictive classes',b[t]],['Reversible dimension',a[t]],['Capacity in bits',Math.ceil(Math.log2(a[t]))]].map(([s,n])=>'<div><span class="cap">'+s+'</span><strong>'+fmt(n)+'</strong></div>').join('')
 let H=Math.ceil(Math.log2(Math.max(...a))/4)*4,X=i=>54+722*i/(a.length-1),Y=n=>254-227*Math.log2(n)/H,html=''
 for(let i=0;i<=H;i+=4)html+='<path stroke="#d9dcd3" d="M54 '+Y(2**i)+' H776"/><text x="8" y="'+(5+Y(2**i))+'">2^'+i+'</text>'
 for(let i=0;i<a.length;i+=2)html+='<text text-anchor="middle" x="'+X(i)+'" y="284">'+i+'</text>'
 html+='<path stroke="#443428" stroke-dasharray="2,4" d="M'+X(t)+' 15 V260"/>'
 for(let [values,color] of [[a,'#b34624'],[b,'#166657']]){
  html+='<polyline stroke-width="3" fill="none" stroke="'+color+'" points="'+values.map((n,i)=>X(i)+','+Y(n)).join(' ')+'"/>'
  values.forEach((n,i)=>html+='<circle cx="'+X(i)+'" cy="'+Y(n)+'" r="'+(i===t?6:3)+'" fill="'+color+'"><title>'+i+' updates · '+fmt(n)+'</title></circle>')
 }
 $('#chart').innerHTML='<g font-family="monospace" font-size="15" fill="#284238">'+html+'</g>'
 $('#explain').textContent=(c?'At five steps the forecast stabilizes. The cost of reversal continues to grow with eventual polynomial degree eleven.':'For the selected schedule the long-run log₂ dimension grows by '+(g.split('1').length-1)/4+' bits per step. A fully closed schedule still incurs linear growth in dimension.')+' The vertical scale is logarithmic. Each point is a separate optimized horizon.'
}
$('#gate').onchange=draw;$('#T').oninput=draw
