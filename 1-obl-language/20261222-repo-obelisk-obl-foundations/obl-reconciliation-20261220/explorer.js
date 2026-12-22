const records=data.storage;
function chart(headers,rows){
 return '<div class="scroll"><table><thead><tr>'+headers.map(h=>'<th>'+h+'</th>').join('')+'</tr></thead><tbody>'+rows.map(r=>'<tr>'+r.map(x=>'<td>'+x+'</td>').join('')+'</tr>').join('')+'</tbody></table></div>'
}
function chip(num,label){return '<div><b>'+num+'</b><small>'+label+'</small></div>'}
function readClaim(){
 const x=records[el('study').value-1],z=x.claims[el('theorem').value];
 el('theoremdata').innerHTML='<pre>'+esc(z.source)+'\n'+esc(z.goal)+'</pre><p class="mono">'+esc(z.declaration)+'</p><a href="proof/Studies.lean#L'+z.leanLine+'">Lean line '+z.leanLine+'</a> · <a href="../BlindSpots62/models/'+x.study+'.obl#L'+z.line+'">Source line '+z.line+'</a><pre>'+esc(JSON.stringify(z.witness,null,2))+'</pre>'
}
function demand(){
 const x=records[el('study').value-1],d=+el('demand').value;
 const g=x.release.findIndex(g=>g.readers.includes(d)),label=x.release[g].label;
 const [view,ans]=x.observations[d];
 el('dep').innerHTML='<p><b>Release group '+(g+1)+'</b> serves requests '+x.release[g].readers.join(', ')+'. The private store is computed from '+esc(x.jointMinimum.join(', '))+'.</p>';
 el('pairs').innerHTML=chart(['Row','View R','Answer Q','Store W','Release L'],x.store.map((w,i)=>[i,view[i],ans[i],w,label[i]]));
 let eq=0,ne=0;
 for(let j=0;j<view.length;j++)for(let i=0;i<j;i++)if(view[i]===view[j]){
  if((label[i]===label[j])!==(ans[i]===ans[j]))throw Error('release');
  if(label[i]===label[j])eq++;else ne++
 }
 el('local').textContent='Within equal views, '+ne+' pairs must separate and '+eq+' pairs must stay together. Both tests pass. View and answer values here are first-occurrence ranks.'
}
function study(){
 const x=records[el('study').value-1],p=x.privacy;
 el('studyname').textContent=x.study+' · '+x.name;
 el('counts').innerHTML=chip(p.rows,'worlds')+chip(p.demands.length,'requests')+chip(p.any,'unrestricted labels')+chip(x.count,'private states')+chip(p.channels,'groups');
 const c=p.common;
 el('diagnosis').textContent=(p.pooled_gap?'Rows '+p.pooled_gap.join(' and ')+' agree on all pooled readings but disagree on a required answer. The acquired field supplies extra evidence. ':'The pooled views suffice if authorized. ')+(c.conflict?'One common label fails. '+c.chain.map(([a,b,j])=>'Request '+j+' forces '+a+' = '+b+'.').join(' ')+' Request '+c.conflict[2]+' requires '+c.conflict[0]+' ≠ '+c.conflict[1]+'.':'A common release exists with '+c.count+' labels.');
 options('demand',p.demands.map(([a,b],i)=>[i,i+' · '+a+' → '+b]));
 options('theorem',x.claims.map((z,i)=>[i,i+' · '+z.source]));
 el('prooflinks').innerHTML='<a href="proof/stores/'+x.file+'">Store .obl</a><a href="proof/Storage.lean#L'+x.firstLine+'">Lean block</a><a href="../BlindSpots62/models/'+x.study+'.obl">Original model</a>';
 el('programtext').textContent=x.program;
 demand();readClaim()
}
function subset(target){
 const k=el('subset').value;
 const pool=records.filter(x=>({all:true,lack:!!x.privacy.pooled_gap,split:x.privacy.channels>1,both:x.privacy.pooled_gap&&x.privacy.channels>1,strict:x.count>x.privacy.any})[k]);
 options('study',pool.map(x=>[x.study,x.study+' · '+x.name]));
 if(target)el('study').value=target;
 study()
}
el('subset').onchange=()=>subset();el('study').onchange=study;el('demand').onchange=demand;el('theorem').onchange=readClaim;
for(const [k,v] of [['earlier',-1],['later',1]])el(k).onclick=()=>{const u=el('study');u.selectedIndex=(u.selectedIndex+u.length+v)%u.length;study()};
for(const [k,v] of [['ownerExample',59],['triangleExample',40],['costExample',61]])el(k).onclick=()=>{el('subset').value='all';subset(v)};
subset(59);
function auction(){
 const t=Array.from({length:8},(_,i)=>i).filter(i=>(+el('worlds').value>>i)&1),b=+el('rival').value;
 const q=[0,1].map(i=>{
  const p=i?b-1:1, size=[0,1].map(z=>t.filter(h=>(h>>i&1)===z).length);
  return {i,p,size,ok:p>=0&&Math.min(...size)>0,rank:Math.max(...size)*2+p}
 });
 const list=q.filter(x=>x.ok).sort((x,y)=>x.rank-y.rank);
 const selected=list.length&&(list.length===1||list[0].rank!==list[1].rank)?list[0]:null;
 const fee=selected?selected.p:0;
 const next=selected?t.filter(i=>(i>>selected.i&1)===Number(el(selected.i?'bv':'av').value)):t;
 const title=selected?'Choose '+(selected.i?'B':'A'):list.length?'Tie · abstain':'No progress';
 el('outcome').innerHTML=chart(['Offer','Split','Price','Eligible'],q.map(x=>[x.i?'B':'A',x.size.join(' / '),x.p<0?'Absent':x.p,x.ok?'Yes':'No']))+'<div class="value">'+title+'</div><p>Remaining worlds &nbsp; <b>{'+next.join(', ')+'}</b> &nbsp; · &nbsp; Debit '+fee+'</p>';
 return [title,next,fee]
}
for(const k of ['worlds','rival','av','bv'])el(k).onchange=auction;auction()

options('decision',data.deck.map((d,i)=>[i,d.node.slice(-2)+' · '+d.topic]));
function decisionView(){
 const d=data.deck[el('decision').value];
 el('recommendation').textContent=d.text.replaceAll('**','').replaceAll('`','');
 el('evidence').innerHTML=chart(['Ground','Kind and scope','Immediate prerequisites'],d.grounds.map(g=>[
 g.file?'<a href="'+esc(g.file)+(g.line?'#L'+g.line:'')+'">'+esc(g.node)+'</a>':esc(g.node),
 esc(g.kind)+(g.name?'<br>'+esc(g.name):''),
 g.references.length?esc(g.references.join(' · ')):'—']));
 return d.grounds.length
}
el('decision').onchange=decisionView;decisionView()


const relayHistoryRows=data.events;
const relayDescription=e=>!e.observation?'birth':(e.fromActor?e.fromActor+' → ':'observed ')+e.observation.join('=');
options('changed',relayHistoryRows.map(e=>[e.seq,e.seq+' · '+e.actor+' · '+relayDescription(e)]));
function traceLineage(){
 const key=+el('changed').value,active=new Set([key]),last={},rows=[],sameBody=[];
 for(const e of relayHistoryRows){
  const parents=[last[e.actor],last[e.fromActor]].filter(i=>i!==undefined);
  if(parents.some(i=>active.has(i)))active.add(e.seq);
  if(e.source===relayHistoryRows[key].source&&!active.has(e.seq))sameBody.push(e.seq);
  last[e.actor]=e.seq;
  rows.push([e.seq+' · '+e.actor,relayDescription(e),parents.join(', ')||'—',e.occupied.join(', '),'<code>'+e.source.slice(0,8)+'</code>',e.seq===key?'<b>Selected</b>':active.has(e.seq)?'<strong style="color:#8b3818">Review</strong>':'Independent'])
 }
 el('impact').innerHTML=chart(['Owner','Event','Parents','Worlds','Body','Status'],rows);
 el('effect').textContent=(active.size-1)+' later revisions depend on this occurrence. '+(sameBody.length?'Independent occurrences with identical source bytes include '+sameBody.join(', ')+'. ':'')+(active.has(9)?'The restored continuation also needs review.':'The separate restore from event 9 is unaffected.');
 el('tracefile').innerHTML='<a href="live/owners/'+relayHistoryRows[key].source+'.obl">Open this owner’s program</a>';
 return [...active]
}
el('changed').value=4;el('changed').onchange=traceLineage;traceLineage()

