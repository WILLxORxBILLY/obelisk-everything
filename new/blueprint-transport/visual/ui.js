const by=id=>document.getElementById(id)
const options=Object.entries(programs).map(([v,m])=>[v,m.r+' · '+titleOf[v]+' ('+m.actors.length+')'])
const btn=(id,title)=>`<button id="${id}">${title}</button>`
const select=(id,title,arr,value)=>`<label>${title}<select id="${id}">${arr.map(([v,t])=>`<option value="${v}" ${v==value?'selected':''}>${t}</option>`).join('')}</select></label>`
const checkbox=(id,title,checked)=>`<label><input type="checkbox" id="${id}" ${checked?'checked':''}>${title}</label>`
const number=(id,title,v,max)=>`<label>${title}<input type="number" step="1" id="${id}" min="0" max="${max}" value="${v}"></label>`
let tab=0,m=programs.paper,t=13,init=21,discard=false,X=21,Y=4,Z=8,u=true,rerun=false
let kind='data',sch='stagger',direct=true,metric='statements',fault='normal'
const stages=[['stagger','Staggered'],['parallel','Parallel'],['serial','Serial']]
const initDefaults=()=>{t=m.actors.length;init=21;discard=false;X=21;Y=4;Z=8;u=true;rerun=false;kind='data';sch='stagger';direct=true;metric='statements';fault='normal'}
by('nav').innerHTML=labels.map((n,i)=>`<button id="tab${i}" onclick="show(${i})"><span>0${i+1}</span>${n}</button>`).join('')
function show(i=tab){
 tab=i
 labels.forEach((n,j)=>by('tab'+j).setAttribute('aria-pressed',j===i))
 by('heading').textContent=titles[i]
 by('sub').textContent=subs[i]
 by('explain').textContent=notes[i]
 by('fig').scrollLeft=0
 const main=select('variant','Path',options,m.name)
 const frame=select('frame','Frame',[[1,'U'],[0,'E']],+u)
 let controls=''
 if(i===0)controls=main+number('start','Input',init,2**m.n-1)+btn('prev','Back')+`<label>Step<input id="step" type="range" min="0" max="${2*m.actors.length}" value="${t}"></label>`+btn('next','Next')+btn('cut','At cut')+btn('return','Return')+(m.r===6?checkbox('erase','Clear auxiliary at cut',discard):'')
 if(i===1||i===2)controls=main+(i===2?frame:'')+number('x','X',X,m.R)+number('y','Y',Y,m.R)+(i===2?number('z','Z',Z,m.R)+checkbox('rerun','Show reuse',rerun):btn('counter','Witness'))
 if(i===3)controls=select('variant','Path',options.filter(([v])=>programs[v].r===6),m.r===6?m.name:'paper')+select('schedule','Inspect',stages,sch)
 if(i===4)controls=select('kind','Body',[['data','Single read'],['setup','Calibration'],['reuse','Reuse']],kind)+(kind==='setup'?'':select('schedule','Rank 6',stages,sch))+select('metric','Bar scale',Object.entries(names),metric)+checkbox('direct','Direct turns where possible',direct)
 if(i===5)controls=main+frame+select('fault','Intervention',[['normal','None'],['skip','Skip pulse'],['both','Equal copy'],['damage','Damage on undo'],['stop','Stop after pulse']],fault)
 by('controls').innerHTML=controls+btn('reset','Reset')
 function bind(id,fn){
   const el=by(id)
   if(!el)return
   if(el.type==='number'){
     el.oninput=()=>{fn(el);render()}
     el.onchange=()=>{el.value=integer(el,+el.max);fn(el);render()}
   }else el.onchange=()=>{fn(el);show()}
 }
 function click(id,fn){if(by(id))by(id).onclick=()=>{fn();show()}}
 function integer(el,max){return Math.min(max,Math.max(0,Math.trunc(+el.value)||0))}
 bind('variant',el=>{m=programs[el.value];initDefaults()})
 bind('start',el=>init=integer(el,2**m.n-1))
 bind('x',el=>X=integer(el,m.R))
 bind('y',el=>Y=integer(el,m.R))
 bind('z',el=>Z=integer(el,m.R))
 bind('erase',el=>discard=el.checked)
 bind('frame',el=>u=!!+el.value)
 bind('rerun',el=>rerun=el.checked)
 bind('direct',el=>direct=el.checked)
 bind('schedule',el=>sch=el.value)
 bind('kind',el=>kind=el.value)
 bind('metric',el=>metric=el.value)
 bind('fault',el=>fault=el.value)
 click('counter',()=>{X=1;Y=4})
 if(by('counter'))by('counter').disabled=m.r===8
 click('reset',()=>{m=programs.paper;initDefaults()})
 if(i===0){
   function move(step){by('step').value=step;t=+by('step').value;render()}
   by('step').oninput=e=>move(+e.target.value)
   by('next').onclick=()=>move(t+1)
   by('prev').onclick=()=>move(t-1)
   by('cut').onclick=()=>move(m.actors.length)
   by('return').onclick=()=>move(2*m.actors.length)
 }
 render()
}

function render(){
 let msg,extra,svg
 if(!tab){
    let {path,cut}=m.track(init,discard),k=m.actors.length,a=path[t]
    by('prev').disabled=!t;by('next').disabled=t===2*k
    svg=timeline(m,init,t,discard)
    msg=`Step ${t} / ${2*k}   ·   ${t===0?'input':(t>k?'undo':'forward')+' with actor '+a.actor+' · hit '+a.h}   ·   state ${a.v}   ·   inverse starts at ${cut}`
    extra=m.r===6?`Inputs 0–63 have a clean auxiliary. Only ${m.correct} of those 64 return in full after clearing that register. ${m.name==='five'?'The five-turn completion differs on 768 complete inputs. The paper image of the selected input is '+apply(lifted,init)+'.':'Both seven-turn lists match the entire paper map.'}`:'The actors commute and the four turns realize D on all 256 inputs. Reversal still takes four turns.'
 }
 if(tab===1){
    svg=geometry(m,X,Y)
    let a=m.pair(X,Y),b=m.pair(m.D(X),m.D(Y))
    msg=`F(X) = ${m.aux(X)}   ·   F(Y) = ${m.aux(Y)}   ·   ${a!==b?'The auxiliary pairing changes the correction.':'The pairing agrees for this pair.'}`
    extra=m.r===8?'The entire defect matrix vanishes. Rank eight needs no auxiliary lift.':'The rank is a constraint on the entire domain. A specific input can have F(X) = 0. Try Witness for an input pair with a necessary correction.'
 }
 if(tab===2){
    let r=echo(m,u,X,Y,Z),o=rerun?r.second:r.first
    let p=rerun?r.feedback:r.y,c=m.pair(r.x,p),v=m.pair(r.x&m.R,p&m.R)
    svg=contacts(m,u,X,Y,Z,rerun)
    msg=`${u?'U':'E'}${m.r}   ·   ${rerun?'Reuse':'First call'}   ·   full c = ${c}   ·   projected c = ${v}   ·   Q with projected c on the same raw signal = ${o.q^((v^c)*X)}`
    extra='The correction is turn(X,Y) because the lift preserves B. The second call uses the lifted first product for Y. Its correction uses that original product in place of the first Y. The chart recomputes profile values under the stated model.'
 }
 if(tab===3){
   let v=m.r===6?m:programs.paper
   svg=schedule(v,sch)
   let row=selectedRows('data',sch,true).find(a=>a.variant===v.name)
   msg=`${timing[sch]}  ·  ${row.aux} auxiliary bits  ·  ${row.turns} turns  ·  ${row.peak} logical peak bits  ·  ${row.statements} assignments`
   extra='These are allocation windows rather than a wall clock. In the direct serial program, two groups of three turns remove the two auxiliary pairs from a copy. All three original lift records are inverted when their uses finish.'
 }
 if(tab===4){
   svg=prices(kind,sch,direct,metric)
   let rows=selectedRows(kind,sch,direct)
   msg=[6,8].map(n=>{
     let [base,...list]=rows.filter(a=>a.n===n)
     let low=list.sort((a,b)=>cost(a,metric)-cost(b,metric))[0]
     return `Rank ${n}  ·  Dwire ${fmt(cost(base,metric))}  /  ${titleOf[low.variant]} ${fmt(cost(low,metric))}`
   }).join('        |        ')
   extra='The banner compares the original program to the least expensive replacement in each rank for the selected metric. Dwire uses the legacy path in both views. Rank eight always uses staggered ingress. These rows use XOR preparation. Separate positive product experiments are outside this comparison.'
 }
 if(tab===5){
   svg=graph(m,u,fault)
   msg=`${u?'U':'E'}${m.r}   ·   ${by('fault').selectedOptions[0].text}   ·   ${['skip','damage'].includes(fault)?'refuse':fault==='both'?'accepts an unbound copy':fault==='stop'?'no query':'admit'}`
   extra='This diagram illustrates a contract for X = 21, Y = 4, Z = 8. A refused fixed body can still compute internal values. The external caller supplies both the command and the opportunity to run.'
 }
 by('fig').innerHTML=svg
 by('readout').textContent=msg
 by('extra').textContent=extra
 by('ledger').innerHTML='<tr>'+['Body','Rank','Path','Schedule','Direct','Pins','Prep','Aux','Turns','Read','Produce','Live','Assigned','Bytes'].map(c=>'<th>'+c+'</th>').join('')+'</tr>'+costs.map(c=>'<tr>'+[c.kind,c.n,titleOf[c.variant],timing[c.schedule],c.direct?'yes':'no',c.ports,c.prepared??'—',c.aux,c.turns,c.ops.read??0,c.produce,c.peak,c.assigned,c.bytes].map(v=>'<td>'+v+'</td>').join('')+'</tr>').join('')
}
show(0)

