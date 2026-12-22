function continuation(){
 const w=book.runs
 el('walk').innerHTML='<div class="tiny">Recovery · Two starts, one sequence</div><h3>At what point can the operator tell?</h3><div id="steps" class="row"></div><div class="row"><input type="range" aria-label="Request count" min="0" max="15" value="14" style="width:100%;accent-color:#175f59" id="depth"></div><div id="reply" aria-live="polite"></div>'
 function step(){
  let i=+el('depth').value,v=i?w.trace[i-1]:{n:32768,left:712,right:728}
  el('steps').innerHTML=w.requests.split('').map((x,j)=>'<button aria-label="Step '+(j+1)+', request '+x+'" style="padding:.3em .5em" class="'+(j<i?'chosen':'')+'" data-at="'+(j+1)+'">'+x+'</button>').join('')
  for(let b of el('steps').children)b.onclick=()=>{el('depth').value=b.dataset.at;step()}
  el('reply').innerHTML='<b>After '+i+' of 15 requests · '+(i===15?'The answers diverge':i?'Both accept':'Ready')+'</b><div class="grid">'+['left','right'].map((k,j)=>'<div class="game"><small>Start '+(j?728:712)+'</small><br>'+(v[k]===null?'Refused':'Current table '+v[k])+'</div>').join('')+'</div><p>Across all 32,768 starting tables, '+v.n.toLocaleString('en-US')+' admit this prefix. Testing every word through this length distinguishes '+w.classes[i].toLocaleString('en-US')+' classes.</p><small>Table numbers describe the internal state. The operator sees only success or refusal. Move the slider or choose a request above.</small>'
 }
 el('depth').oninput=step;step()
}
function handoff(){
 const rows=book.runs.receiver,tests=Array.from(new Set(rows.map(r=>r.test)))
 el('matrix').innerHTML='<div class="tiny">Plan · 81 encounters</div><h3>Bring your own input</h3><div>Rows prepare the input. Columns apply the final test. The eight dark squares distinguish the two procedures by whether anything remains.</div><div id="squares"></div><div id="which" aria-live="polite"></div>'
 let g=el('squares')
 g.innerHTML='<span></span>'+tests.map(x=>'<span>'+x+'</span>').join('')
 for(let [i,r]of rows.entries()){
  if(i%9===0)g.insertAdjacentHTML('beforeend','<span>'+r.prepare+'</span>')
  let ok=!!r.result[0].length!==!!r.result[1].length,b=document.createElement('button')
  b.ariaLabel='Prepare '+r.prepare+' and test '+r.test;b.title=b.ariaLabel;b.textContent=ok?'≠':'·'
  if(ok)b.className='chosen'
  b.onclick=()=>{
   for(let c of g.children)c.classList.remove('focus')
   b.classList.add('focus')
   el('which').innerHTML='<b>A'+r.prepare+' → A'+r.test+'</b> &nbsp; · &nbsp; '+(ok?'Different answers':'Same yes-or-no answer')+'<br>Filter only &nbsp; '+fmt(r.result[0])+'<br>Turn then filter &nbsp; '+fmt(r.result[1])+'<br><small>The receiver can ask whether the result is empty. The sets shown here let you inspect the calculation.</small>'
  }
  g.append(b)
  if(r.prepare==='0100'&&r.test==='1100')b.click()
 }
 function fmt(s){return s.length?'{'+s.join(', ')+'}':'∅'}
}
