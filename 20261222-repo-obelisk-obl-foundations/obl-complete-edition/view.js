const $=id=>document.getElementById(id),esc=s=>String(s??'').replaceAll('&','&amp;').replaceAll('<','&lt;').replaceAll('>','&gt;').replaceAll('"','&quot;')
const bits=a=>a.join(''),value=id=>$(id).value
for(let t of document.querySelectorAll('table')){
 let labels=[...t.querySelectorAll('th')].map(th=>th.innerText)
 if(t.closest('article.guide')&&['Expression','+','p','Input abc','World'].includes(labels[0]))t.classList.add('truth')
 for(let r of t.tBodies[0].rows)for(let i=0;i<r.cells.length;i++)r.cells[i].dataset.label=labels[i]||''
}
function renderPlan(){
 let aim=value('promise'),cap=+value('limit'),allowed=[]
 $('choices').innerHTML=['12','21'].map((o,i)=>{
 let contact=i?'right':'left',depth=i?7:8,reasons=[]
 if(aim!='either'&&aim!=contact)reasons.push('Postcondition fails')
 if(cap<depth)reasons.push('Over budget')
 if(!reasons.length)allowed.push(o)
 return '<div class="'+(reasons.length?'blocked':'good')+'"><strong>Order '+o+'</strong><br>Ready on the '+contact+'<br>'+depth+' private · '+(depth+2)+' total<br><b>'+(reasons.join(' · ')||'Admissible')+'</b></div>'
 }).join('')
 $('verdict').textContent=allowed.length==2?'Both orders meet the contract. Minimizing worst private work favors 21.':allowed.length?'Only '+allowed[0]+' meets the contract. No change of decoder is implicit.':aim=='both'?'No two-step plan. Both contacts require at least three public requests.':'No admissible plan under these limits. Do not commit.'
 let schedule=value('which'),source=schedule=='tap'?DATA.taps:DATA.successors.filter(x=>x.order==schedule)
 let row=source[+value('world')],j=+value('ask'),code=bits(row.record)
 let recovered=source.find(x=>bits(x.record)==code),[b,post]=recovered.successors[j]
 let flags=[['Public',row.order+' → '+bits(row.public)+' · answer '+row.answer],['Private requests',bits(row.diagnostic)],['Private replies',bits(row.replies)],['Saved code',code[0]+' + '+code.slice(1)],['Checkpoint',recovered.checkpoint],['Request '+j,'Reply '+b+' → table '+post]]
 $('walk').innerHTML='<p>'+(allowed.includes(row.order)?'This schedule fits the selected contract.':'Counterfactual inspection only. This schedule is blocked.')+'</p><dl>'+flags.map(([a,b])=>'<dt>'+a+'</dt><dd>'+b+'</dd>').join('')+'</dl><small>After diagnostics the actual table is '+row.spent+'. Software resumes from the earlier checkpoint.</small>'
}
for(let id of ['promise','limit','which','ask','world'])$(id).onchange=renderPlan
function decision(){
 let d=DATA.decisions.find(x=>x.id===value('rule'))
 $('ruling').innerHTML='<p><strong>'+esc(d.text)+'</strong></p><p>'+esc(d.basis)+'</p><p><b>Acceptance. </b>'+esc(d.acceptance)+'</p>'
}
$('rule').onchange=decision
function options(){
 let s=value('find').trim().toLowerCase(),v=value('scope'),lst=DATA.readings.record.filter(r=>(!v||v==r.scope)&&(/^c\d+$/.test(s)?r.id==s:[r.id,r.claim,r.meaning,r.program,r.lane].join(' ').toLowerCase().includes(s)))
 $('showcount').textContent=lst.length+' interpretations'
 $('case').innerHTML=lst.map(r=>'<option value="'+r.id+'" '+(r.id=='c34'?'selected':'')+'>'+esc(r.id+' · '+r.lane+' · '+r.meaning.slice(0,55))+'</option>').join('')
 $('case').hidden=!lst.length
 chain()
}
function chain(){
 let r=DATA.readings.record.find(r=>r.id==value('case'))
 if(!r){$('chain').textContent='No matching interpretations.';return}
 let p=DATA.readings.programs[r.program]
 $('chain').innerHTML='<h3>'+esc(r.id+' · '+r.scope)+'</h3><p class="source">'+esc(r.claim)+'</p><small>'+esc(r.origin)+' · ['+r.start+', '+r.end+')</small><p><b>Interpretation. </b>'+esc(r.meaning)+'</p>'+(r.remaining?'<p><b>Remaining. </b>'+esc(r.remaining)+'</p>':'')+(p?'<p><b>'+esc(r.program)+'</b> · '+p.commands.length+' checks</p><label>Command binding<select id="cmd">'+p.commands.map(([id,l,cmd],i)=>'<option value="'+i+'">'+esc(id+' · '+cmd.slice(0,64))+'</option>').join('')+'</select></label><div id="proof"></div>':'<p>No historical program bound to this reading.</p>')
 if(p){
 function proof(){let [k,l,cmd,name,goal,f,line]=p.commands[+value('cmd')]
 $('proof').innerHTML='<p><b>Source line '+l+'</b><br><code>'+esc(cmd)+'</code></p><p><b>'+esc(f)+'.lean · line '+line+'</b><br><code>'+esc(goal)+'</code></p><small>'+esc(name)+'</small><p>Finite binding only. The interpretation has its own review.</p>'}
 $('cmd').onchange=proof;proof()
 }
}
$('scope').onchange=options;$('find').oninput=options;$('case').onchange=chain
renderPlan();decision();options()
for(let e of document.querySelectorAll('aside a'))e.addEventListener('click',()=>{document.querySelectorAll('aside a').forEach(a=>a.classList.remove('selected'));e.classList.add('selected')})

