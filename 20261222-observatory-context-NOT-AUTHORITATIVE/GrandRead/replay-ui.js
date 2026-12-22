function receiverLab(a){
 const panel=document.createElement('section')
 panel.className='box'
 panel.innerHTML='<h3>Try a different handoff</h3><div class="row"><label>Task <select id="task"></select></label><label>Recipient <select id="permission"><option>Uses one offered contact or waits</option><option>Inspects only</option><option>Acts without a receipt</option></select></label></div><fieldset><legend>Contacts promised</legend></fieldset><div id="answer" aria-live="polite"></div>'
 a.querySelector('p').after(panel)
 let task=panel.querySelector('#task'),mode=panel.querySelector('#permission'),field=panel.querySelector('fieldset'),answer=panel.querySelector('#answer')
 for(let i=0;i<96;i++)task.add(new Option(i,i))
 task.value=85
 let checks=[0,1,2,3].map(j=>{
  let l=document.createElement('label'),c=document.createElement('input')
  c.type='checkbox';c.checked=[1,2].includes(j);l.append(c,' '+j+'  ');field.append(l);return c
 })
 const word=a=>a.length?a.join(''):'–'
 function show(){
   let i=Number(task.value),m=checks.reduce((v,c,j)=>v+(c.checked?1<<j:0),0),k=mode.selectedIndex
   let rows=policies[k].filter(t=>t.i===i&&t.mask===m)
   let available=policies[0].some(t=>t.i===i&&t.mask===m)
   let html=''
   if(!rows.length)html=available?'Restoration requires distinguishing the effects of recipient actions. Try the first option.':policies[1].some(t=>t.i===i)?'The answer is accessible, but this set of contacts cannot be promised.':'No public answer-only inquiry exists for this task.'
   let labels=['Wait',...checks.flatMap((c,j)=>c.checked?['Use '+j]:[])]
   if(k===1)labels=['Return']
   for(let t of rows){
    html+='<p><b>Answer by '+t.cost[0]+' · Handoff by '+t.cost[1]+' · Return by '+t.cost[2]+'</b><br>Ask '+word(t.prefix)+'. '+(t.flip?'Flip':'Keep')+' the last bit for the answer.</p><table><thead><tr><th>Last bit</th><th>Until handoff</th>'+labels.map(l=>'<th>'+l+'</th>').join('')+'</tr></thead><tbody>'
    t.tails.forEach(([p,paths],j)=>{html+='<tr><td>'+j+'</td><td>'+word(p)+'</td>'+(k===1?[paths]:paths).map(x=>'<td>'+word(x)+'</td>').join('')+'</tr>'})
    html+='</tbody></table>'
   }
   answer.innerHTML=html+'<small>Each digit is one investigator request. A dash means stop. Deadlines exclude the recipient’s own action. All optimal schedules are shown up to equal deadline triples.</small>'
 }
 panel.onchange=show;show()
}
