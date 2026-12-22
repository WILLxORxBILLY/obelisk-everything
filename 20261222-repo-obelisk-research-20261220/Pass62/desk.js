function desk(){
 const n=L.records.filter(r=>r.proof).length
 A.innerHTML='<div class=over>62 assignments / 13 branches</div><h1>Session evidence</h1>Open a study to inspect the proved or refuted finite demands, source code and every turn in order. The trace counts inherited messages in each branch. The session register counts original occurrences once. <a href="#read/Method62">Verification limits</a><div class="stack grid"><div><strong>'+n+'</strong><small>Executable studies</small></div><div><strong>'+H.reduce((a,b)=>a+b.cases,0).toLocaleString()+'</strong><small>Message positions with prefixes</small></div><div><strong>'+H.filter(r=>r.witnesses['textKey→nextText']).length+'</strong><small>Histories with a text collision</small></div></div><input id="filter" placeholder="Filter by title or ID"><section></section>'
 function update(){let q=A.querySelector('#filter').value.toLowerCase();A.querySelector('section').innerHTML=L.records.map((r,i)=>!((r.id+' '+r.name).toLowerCase().includes(q))?'':'<div class=hit><small>'+String(i+1).padStart(2,0)+' / '+r.id.slice(0,8)+'</small>　<a href="#read/S'+(i+1)+'">'+esc(r.name)+'</a><br><small>'+H[i].cases+' positions · '+(r.proof?r.proof.judgments+' judgments':'pending')+(H[i].omitted?' · '+H[i].omitted+' metadata only':'')+' · <a href="#session/'+r.id+'">read from start</a></small></div>').join('')}
 A.querySelector('#filter').oninput=update;update()
}
function study(n){
 const r=L.records[n-1],p=r.proof,h=H[n-1],t=T[n-1],link=(i,label)=>'<a href="#session/'+r.id+'/m'+i+'">'+esc(label)+'</a>'
 if(!p)return ''
 return '<div class=stack><div class=over>Independent replay • '+p.judgments+' native judgments</div><a href="studies/'+n+'.obl">Open expression</a> · <a href="receipts/judgment'+n+'.json">Native result</a> · <a href="#desk">All sessions</a></div>'+repairView(n)+'<div class=stack><details open><summary>Distinguishing cases</summary>'+p.collisions.map(c=>'<div class=hit>Judgment '+(c.goal+1)+' · '+esc(c.labels.join(' / '))+'<br>Same record, answers '+esc(JSON.stringify(c.answers))+' · '+c.cost+' extra labels required in the worst fibre</div>').join('')+'</details><details><summary>Read the .obl source</summary><pre class=source>'+esc(r.code)+'</pre></details></div><div class=stack><div class=over>Chronology • '+h.cases+' positions · '+h.omitted+' metadata only</div>'+link(1,'Read from start')+' · <a href="traces/'+n+'.obl">Trace expression</a> · <a href="turns/'+n+'.obl">Turn expression</a><p>'+ (h.witnesses['textKey→nextText']?'Equal body, different successor at '+h.witnesses['textKey→nextText'].map(i=>link(i,'position '+i)).join(' and ')+'.':'No divergent successor found for identical disclosed text.')+'</p><details><summary>Turn-by-turn source index ('+t.groups.length+')</summary><p>Markers are literal wording matches. They do not verify the claim. Select a marker to see its context.</p>'+t.groups.map(g=>'<div class=hit>'+link(g.start,g.k+' · '+g.u+' / line '+g.line)+'　'+(g.final?'final reply':'no captured final')+(g.hidden?' · incomplete':'')+'<br>'+Object.entries(g.keys).map(([k,z])=>'<span class=flag>'+link(z[0],k+' · '+z[4])+'</span>').join(' ')+'</div>').join('')+'</details></div>'
}
function repairView(n){
 const r=L.records[n-1].repair;if(!r)return ''
 return formulas(n)+'<div class=stack><div class=over>First refuted demand • minimum additional record</div><p><code>'+esc(r.goal)+'</code></p>The most ambiguous class contains <b>'+r.q+' answers</b>. A fixed register needs '+r.width+' additional bit'+(r.width>1?'s':'')+'. Toggle the original readings and the repair bits to see the first remaining collision.<p>'+[...r.recordColumns,...Array.from({length:r.width},(_,i)=>'extraBit'+i)].map((k,i)=>'<label class=flag><input type=checkbox '+(i<r.recordColumns.length?'checked':'')+' onchange="decodeRows(this.parentNode.parentNode.parentNode,'+n+')">'+esc(k)+'</label> ').join('')+'</p><div class=status>'+decodeRows(null,n)+'</div><p><a href="repairs/'+n+'.obl">Recovery program</a> · <a href="receipts/'+n+'-repairs.json">Verified receipt</a></p><small>Live control uses the actual evaluator columns and a local equality check. Codes are assigned within each original class.</small></div>'
}
function decodeRows(block,n){
 const r=L.records[n-1].repair,checks=block?[...block.querySelectorAll('input')].map(x=>x.checked):r.recordColumns.map(()=>true)
 let groups=new Map(),bad=null,max=0
 for(let i=0;i<r.records.length;i++){
 let row=[...r.records[i],...Array.from({length:r.width},(_,b)=>Math.floor(r.answerCodes[i]/2**b)%2)],key=JSON.stringify(row.filter((_,k)=>checks[k])),a=JSON.stringify(r.answers[i])
 if(!groups.has(key))groups.set(key,new Map())
 let g=groups.get(key)
 if(!g.has(a)&&g.size&&!bad)bad=[g.values().next().value,i]
 g.set(a,i);max=Math.max(g.size,max)
 }
 let msg=bad?'Cases '+bad.map(i=>i+1).join(' and ')+' agree on this record and answer '+bad.map(i=>JSON.stringify(r.answers[i])).join(' and ')+'.':'Every retained class determines the answer.'
 msg+='<br><small>'+groups.size+' attained classes / '+max+' distinct answers in the largest answer set</small>'
 if(block)block.querySelector('.status').innerHTML=msg
 return msg
}
function formulas(n){
 const d=L.records[n-1].derived
 if(!d)return ''
 return '<div class=stack><div class=over>Native derivation</div><details><summary>Inspect '+d.terms.length+' synthesized output formula'+(d.terms.length===1?'':'s')+'</summary>'+d.terms.map(t=>'<p>'+esc(t.target)+' · '+t.cost+' product occurrences</p><pre class=source>'+esc(t.formula)+'</pre>').join('')+'</details><p><a href="decoders/'+n+'.obl">Executable decoder</a> · <a href="receipts/'+n+'-decoders.json">Receipt</a></p><small>The host numbers the distinct answers within each retained class. The evaluator synthesizes and rechecks the decoding expression. Obtaining the supplemental bits is a separate problem.</small></div>'
}
