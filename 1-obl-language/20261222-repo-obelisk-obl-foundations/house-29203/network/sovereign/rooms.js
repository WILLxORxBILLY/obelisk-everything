async function expressionView(stage,turn){
 const store='obelisk.rooms.v1',call=x=>api('expression',x)
 let rooms=JSON.parse(localStorage.getItem(store)||'[]'),r=null
 const names=['AB','BC','BD','CD'],bits=['00','01','10','11']
 const select=(name,k,items,j=0)=>'<label>'+name+' <select id="rx'+k+'">'+items.map((v,i)=>opt(i,v,j)).join('')+'</select></label>'
 const button=(k,title)=>'<button data-op="'+k+'">'+title+'</button>'
 const words=Array.from({length:16},(_,x)=>x.toString(2).padStart(4,'0'))
 stage.innerHTML='<div class="ex"><div class="exbar">'+link('books/117','Authority and limits')+link('map/causal','Causal nets')+'</div><h2>Four investigators, one unknown Boolean rule</h2><p>Each investigator continues its own memory.obl. A shared port can transmit one forced answer. AB and CD cannot communicate directly. Choose a rule to split between AB and BC or start empty and supply your own observations. Only an explicit action changes the room.</p><section><div class="exbar">'+select('Outputs in 00, 01, 10, 11 order','truth',words,6)+button('split','Split & exchange')+button('direct','Split & send one way')+button('new','New empty room')+'</div><div class="exbar"><select id="rxroom" aria-label="Saved rooms"></select>'+button('load','Resume')+'<span id="rxstate"></span></div><p id="rxmsg" role="status"></p></section><div id="rxwork" hidden><section><div class="exbar">'+select('Investigator','i',names)+select('Input','key',bits)+select('Observed bit','bit',[0,1])+button('observe','Observe')+button('probe','Check force')+button('proposal','Ask local model')+button('publish','Derive .obl')+'</div><div class="exbar">'+select('Peer','j',names,1)+select('Return input','reply',bits,2)+button('share','Send')+button('exchange','Exchange')+button('audit','Audit seals')+button('causal','Remove events and replay')+'</div><p>A proposal cannot change a fact. Deriving a program requires all four answers. Sending and exchange require a shared port, forced answers and agreement. Nothing leaves this machine.</p></section><section><h3>Continue the expression</h3><div class="exbar"><label>After event <select id="rxcut"></select></label>'+button('trace','Replay memory.obl')+'</div><p id="rxhelp">Select an investigator and a point in the room’s history. The replay shows the public mathematical inputs and each answer they force.</p><div id="rxtrace"></div></section><div id="rxeffect"></div><div id="rxprogram"></div><div id="rxevents"></div></div></div>'
 const el=k=>stage.querySelector('#rx'+k),get=k=>Number(el(k).value)
 function draw(){
  el('room').innerHTML=rooms.map((t,i)=>opt(i,'Room '+(i+1)+' · '+t.slice(0,6),rooms.indexOf(r?.room))).join('')
  if(!r)return
  el('work').hidden=false
  el('state').textContent=r.version+' events · '+short(r.last)
  el('cut').innerHTML=Array.from({length:r.version+1},(_,i)=>opt(i,i===0?'Initial state':String(i),r.version)).join('')
  const last=r.events.at(-1)
  el('program').innerHTML=last?.program?'<section><h3>'+esc(last.program.formula)+'</h3><p>Paid change operations · '+last.program.paid+'</p>'+(last.derived?exReceipt('derived.obl',last.derived):'')+exReceipt('compact.obl',last.program)+'</section>':''
  el('events').innerHTML='<section><h3>Attempt history</h3>'+r.events.slice().reverse().map(e=>{
   const note=e.op==='probe'?e.force+' '+(e.value??''):e.op==='observe'?'→ '+e.bit:e.op==='proposal'&&e.test?e.candidate+' · '+e.test:e.program?.formula||''
   return '<details><summary>'+e.seq+' · '+names[e.i]+' '+e.op+' '+(e.op==='publish'?'':bits[e.key])+' '+(e.j!=null?'to '+names[e.j]:'')+' '+esc(note)+' · '+e.status+'</summary>'+pre(e)+'</details>'
  }).join('')+'<details><summary>Room contract and owner identities</summary>'+pre({contract:r.contract,owners:r.owners})+'</details></section>'
 }
 async function create(){
  r=await call({op:'new'});rooms=[...new Set([...JSON.parse(localStorage.getItem(store)||'[]'),r.room])];localStorage.setItem(store,JSON.stringify(rooms))
 }
 async function send(op,i,key,extra={}){
  r=await call({room:r.room,version:r.version,nonce:crypto.randomUUID(),op,i,key,...extra})
 }
 async function effects(){
  const v=await call({op:'causal',room:r.room,version:r.version}),m=v.minimum
  el('effect').innerHTML='<section><h3>Which requests made a difference?</h3><p>Remove one event and repeat the same later requests. Each arrow points to a changed later answer or admission. Links include indirect effects. Model proposals are held outside the fact calculation.</p>'+v.affect.map((a,i)=>'<div>'+(i+1)+' '+r.events[i].op+' → '+(a.join(', ')||'∅')+'</div>').join('')+(m?'<p id="rxmin"><b>Minimum '+m.best+' of '+m.inputEvents.length+'</b> fact or transfer attempts to preserve the last '+esc(v.target)+' result, across '+fmt(m.worlds)+' subsets.</p><details><summary>All minimum subsets</summary>'+pre(m.solutions)+'</details>'+exReceipt('Interventions.obl',m):'<p>Finish with a probe or derivation and at most 12 fact or transfer attempts to compute all minimum subsets.</p>')+'</section>'
 }
 let revision=0
 async function preview(){
  if(!r)return
  const n=++revision,i=get('i'),through=get('cut'),dest=el('trace')
  dest.textContent='Replaying the expression…'
  try{
   const v=await call({op:'trace',room:r.room,version:r.version,i,through})
   if(n!==revision||turn!==epoch)return
   const rows=v.readings.map((x,j)=>'<tr><td>'+bits[j]+'</td><td>'+esc(x.status)+(x.status==='forced'?' '+Number(x.value):'')+'</td><td>'+esc(x.status==='forced'?'f'+x.least_witness:'f'+x.least_false+' and f'+x.least_true)+'</td></tr>').join('')
   dest.innerHTML='<h3>'+names[i]+' · '+v.survivors.length+' compatible functions</h3><p>'+esc(v.verified?'Receipt matches the committed expression.':v.steps.length?'Reconstructed from the earlier room history.':'Initial expression.')+'</p><div class="wide"><table><tr><th>Input</th><th>Answer</th><th>Witnesses</th></tr>'+rows+'</table></div>'+exReceipt('memory.obl',v)+'<details><summary>Surviving functions and event positions</summary>'+pre({functions:v.survivors.map(m=>[0,1,2,3].map(j=>m>>j&1).join('')),eventAndTerm:v.steps})+'</details>'
  }catch(e){if(n===revision)dest.textContent=e.message}
 }
 el('cut').onchange=preview
 el('i').onchange=preview
 async function act(op){
  if(op==='trace'){await preview();return}
  revision++
  const buttons=stage.querySelectorAll('button,select');buttons.forEach(b=>b.disabled=true)
  el('msg').textContent='Checking…';el('effect').innerHTML=''
  try{
   if(op==='new')await create()
   else if(op==='load'||op==='audit'){
    const room=op==='load'?rooms[get('room')]:r.room
    if(!room)throw Error('Create a room first.')
    r=await call({op:op==='load'?'status':'audit',room})
   }else if(op==='causal')await effects()
   else if(['split','direct'].includes(op)){
    const bits0=words[get('truth')]
    await create()
    for(let k=0;k<4;k++)await send('observe',k>>1,k,{bit:+bits0[k]})
    for(let k=0;k<2;k++)if(op==='split')await send('exchange',0,k,{j:1,reply:k+2});else await send('share',1,k+2,{j:0})
    await send('publish',0,0)
    await effects()
   }else await send(op,get('i'),get('key'),op==='observe'?{bit:get('bit')}:op==='share'?{j:get('j')}:op==='exchange'?{j:get('j'),reply:get('reply')}:{})
   el('msg').textContent=op==='audit'?'Receipt chain and active contexts verified.':op==='new'||op==='load'?'Room ready.':op==='causal'?'Replay complete.':r.events.at(-1).status
  }catch(e){el('msg').textContent=e.message}
  finally{draw();buttons.forEach(b=>b.disabled=false);if(r)await preview()}
 }
 draw();stage.onclick=e=>{if(e.target.dataset.op)act(e.target.dataset.op)}
}
