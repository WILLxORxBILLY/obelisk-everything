const exReceipt=(name,x)=>'<details><summary>'+esc(name)+' · '+short(x.receipt)+'</summary>'+pre(x.source)+'<small>'+esc(x.receipt)+'</small></details>'
async function causalView(stage,turn){
 const c=await api('network?mode=causal')
 if(epoch!==turn)return
 const {cycle,regular,odd}=c
 stage.innerHTML='<div class="ex"><div class="exbar">'+link('books/115','Derivations and original proofs')+link('map/node.c.01a26737-41e2.2:11994','Silent Acquisition · session')+link('map/runtime','Test a live history')+'</div><h2>What can change the next encounter?</h2><div class="exgrid"><section><div id="netpic"></div><div id="phases" class="exbar">'+cycle.steps.map((s,i)=>'<button data-phase="'+i+'">'+s.sender+' → '+s.receiver+'</button>').join('')+'</div><div id="netdesc"></div>'+exReceipt('126 directed choices',cycle)+'</section><section><h3>Which charges matter to a future answer?</h3><p>Read A ⊕ B. Each arrow writes the donor’s value into the receiver. A minus sign complements it. Every finite sequence is allowed.</p><div id="signview"></div><button id="signflip">Reverse the sign on C → A</button><p>The backward closure contains all four charges. Comparing two runs cancels each common sign. Only simultaneous reversal escapes every future question. The three relative bits AB, AC, AD suffice.</p>'+exReceipt('Aligned cycle',regular)+exReceipt('Inverted cycle',odd)+'</section></div><section><h3>Can two independently valid cuts fail together?</h3><p>All 16 one-copy choices are invertible. Cross the A and B comparisons between copies. Then 00000010 and 10000110 both give 00000010. Saving A ⊕ D in the first copy splits this pair and every other collision.</p>'+stats([['input pairs',256],['distinct records',c.switch.distinct],['colliding pairs',c.switch.collisions.length],['after one bit',256]])+exReceipt('Cross-copy switch',c.switch)+'<details><summary>All collisions · binary</summary>'+pre(c.switch.collisions.map(pair=>pair.map(i=>i.toString(2).padStart(8,'0')).join('  ')).join('\n'))+'</details></section></div>'
 let flipped=false
 function sign(){
  const x=flipped?odd:regular
  $('signview').innerHTML='<strong>A → B → C '+(flipped?'−':' +')+'→ A &nbsp; · &nbsp; D −→ C</strong><p>Stable assignments &nbsp; <b>'+esc(x.stable.join(' & ')||'none')+'</b></p><p>Classes at depths 0, 1, 2 &nbsp; <b>'+x.classes.join(' → ')+'</b></p><p>Exact future memory &nbsp; <b>3 bits</b></p>'
 }
 $('signflip').onclick=()=>{flipped=!flipped;sign()};sign()
 function draw(i){
  const {rows,sender:a,receiver:b,witness:w,created}=cycle.steps[i],next=cycle.steps[(i+1)%3].rows
  const xy=[[185,25],[26,220],[309,220],[185,95],[78,153],[185,247],[292,153]]
  let lines='',dots=''
  xy.forEach(([x,y],u)=>{
   xy.slice(0,u).forEach(([X,Y],v)=>{
    const was=rows[u]>>v&1,now=next[u]>>v&1
    if(!was&&!now)return
    const hot=u===a&&v===b||v===a&&u===b
    lines+='<line x1="'+x+'" y1="'+y+'" x2="'+X+'" y2="'+Y+'" stroke="'+(hot?'#1d3f78':!was?'#08805c':!now?'#bc5631':'#acbdb7')+'" stroke-width="'+(hot||was!==now?4:1.7)+'" '+(!was?'stroke-dasharray="6 4"':'')+'/>'
   })
   dots+='<circle cx="'+x+'" cy="'+y+'" r="15" fill="'+(u===a||u===b?'#1d3f78':u===w?'#bc5631':'#284539')+'"/><text x="'+x+'" y="'+(y+5)+'" text-anchor="middle" fill="white">'+u+'</text>'
  })
  $('netpic').innerHTML='<svg viewBox="0 0 365 273" role="img" aria-label="Contact '+a+' to '+b+' creates '+created.join(' to ')+'">'+lines+dots+'</svg>'
  $('netdesc').innerHTML='<p><b>Event '+(i+1)+'</b> · '+a+' → '+b+' uses the blue edge. The unique lower-degree common neighbor is '+w+'. The green dashed edge '+created.join('–')+' becomes available. Copper edges disappear.</p><p>Each encounter toggles the receiver’s links to the sender’s other neighbors. The graph returns in three steps. The next use of 6 → 3 is a new occurrence.</p>'
  stage.querySelectorAll('[data-phase]').forEach(b=>b.setAttribute('aria-pressed',String(+b.dataset.phase===i)))
 }
 $('phases').onclick=e=>{if(e.target.dataset.phase!=null)draw(+e.target.dataset.phase)};draw(0)
}
async function meaningView(stage,turn){
 const d=await api('network?mode=meaning')
 if(epoch!==turn)return
 const lanes=[...new Set(d.cases.map(i=>i.lane))]
 stage.innerHTML='<div class="ex"><h2>From an exact passage to a native test</h2>'+stats([['translation entries',d.cases.length],['unique spans',new Set(d.cases.map(x=>x.uid+':'+x.start+':'+x.end)).size],['distinct programs',Object.keys(d.programs).length],['native judgments',fmt(d.judgments)],['without program',d.cases.filter(i=>!i.path).length]])+'<p>These translations are selected. A table result concerns its listed rows. A partial translation checks only the stated part. The original turn and its precise character interval remain attached.</p><div class="exbar"><select aria-label="Subject" id="exlane">'+['all','open',...lanes].map(l=>opt(l,l,'all')).join('')+'</select><input id="exfind" type="search" aria-label="Search passages" placeholder="Filter by text or source"><span id="excount"></span></div><div class="exgrid exread"><section id="exlist"></section><section id="exdetail"></section></div><details><summary>Independent audit of archived judgments · '+fmt(d.audit.matched)+'</summary><p>One negative finding survives. Cases 0 and 3 in reject.obl give different answers at the same reading. Both evaluators reject the claim. These counts describe a separate audit and are not added to the translations above.</p>'+pre(d.audit)+link('books/118','Scope and method')+'</details></div>'
 function show(n){
  const x=d.cases[n];if(!x)return
  $('exdetail').innerHTML='<small>'+esc(x.profile+' · '+x.ref+' · ['+x.start+', '+x.end+')')+'</small><h3>'+esc(x.path||x.lane)+' · '+esc(x.status)+'</h3>'+pre(x.claim)+'<p>'+esc(x.interpretation)+'</p><div class="exbar">'+link('map/node.span.'+n,'Source and dependencies')+(x.path?'<button id="exgo">Replay .obl</button>':'')+'</div><div id="exresult"></div><details><summary>Source edition</summary>'+pre([x.uid,x.digest])+'</details>'
  if(x.path)$('exgo').onclick=async()=>{
   const p=$('exresult');p.textContent='Checking source and receipt…'
   try{const v=await api('inference',{n});p.innerHTML='<b>Matched · '+v.judgments+' judgments</b><details id="executed-values"><summary>Values returned by .obl</summary>'+pre(v.values)+'</details>'+pre(v.source)+'<small>'+esc(v.receipt)+'</small>'}catch(e){p.textContent=e.message}
  }
 }
 function search(){
  const q=$('exfind').value.toLowerCase(),l=$('exlane').value
  const a=d.cases.map((x,i)=>i).filter(i=>{let x=d.cases[i];return(l==='all'||l===x.lane||l==='open'&&!x.path)&&[x.uid,x.claim,x.interpretation,x.path,x.status].join(' ').toLowerCase().includes(q)})
  $('excount').textContent=a.length+' found'
  $('exlist').innerHTML=a.map(i=>'<button data-ix="'+i+'"><small>'+esc(d.cases[i].lane+' · '+d.cases[i].status)+'</small><br>'+esc(d.cases[i].claim.slice(0,100))+'</button>').join('')
  $('exdetail').textContent='No matching passage';show(a[0])
 }
 $('exfind').oninput=search;$('exlane').onchange=search
 $('exlist').onclick=e=>{const b=e.target.closest('[data-ix]');if(b){show(+b.dataset.ix);history.replaceState(null,'','#map/meaning.'+b.dataset.ix)}}
 search();if(id.includes('.'))show(Number(id.split('.')[1]))
}
