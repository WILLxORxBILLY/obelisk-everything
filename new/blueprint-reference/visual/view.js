const $=id=>document.getElementById(id),put=(id,v)=>$(id).innerHTML=v;
const fmt=n=>n.toLocaleString('en-US'),bitword=(n,w)=>n.toString(2).padStart(w,'0');
const block=rows=>'<div class="bar">'+rows.map(([x,y,c])=>'<div class="item '+(c||'')+'"><span>'+x+'</span><b>'+y+'</b></div>').join('')+'</div>';
const table=(head,rows,style=()=>null)=>'<table><thead><tr>'+head.map(x=>'<th scope="col">'+x+'</th>').join('')+'</tr></thead><tbody>'+rows.map((r,i)=>'<tr class="'+(style(r,i)||'')+'">'+r.map(x=>'<td>'+x+'</td>').join('')+'</tr>').join('')+'</tbody></table>';
let live,step=4,inspect,focusSite,routeTable,matching=false;
const stages=['Input','Open','Turn a','Turn b','Contact','Restore','Capture','Reuse','Inverse b','Inverse a'];
function apply(){
 try{
   const raw=$('packet').value.trim();
   need(/^\d{1,21}$/.test(raw),'Enter a decimal packet through 68 bits.');
   const bit=+$('response').value,occ=+$('ingress').value;
   const t=session(BigInt(raw),$('actorA').valueAsNumber,$('actorB').valueAsNumber,bit,occ,bit^(+$('readback').value),+$('represent').value);
   $('notice').hidden=true;
   live=t;inspect=t.j;focusSite=t.j;
   routeTable=routing(t.x);
   draw();
 }catch(err){
   $('notice').textContent='Input refused. '+err.message+' The panels retain the last accepted example.';
   $('notice').hidden=false;
 }
}
function draw(){
 const {c,o,j,first,bit,left}=live;
 const info=o.t?' Root split gives packets '+fmt(o.t.l)+' and '+fmt(o.t.r)+'.':'';
 put('path','<strong>Packet '+fmt(c)+'</strong> · '+o.n+' leaves'+info+'<br><code>'+o.trail.join(' → ')+'</code><br><small>Ordered actor tree</small> <code>'+o.shape+'</code>');
 const balance=left.balance?'The balancing bit at '+left.balance+' also changes to preserve calibration.':'The seven-tag calibration stays fixed.';
 put('balance','<strong>Installation.</strong> The private tag at site '+j+' is '+j+' + 64 × '+bit+' = '+first.answer+'. '+balance+' Reader f = 128 senses this extra coordinate. The address wiring, packet and route stay the same across a reply change.');
 drawStage();drawReuse();drawHistory();drawRoutes()
}
function drawStage(){
 const {c,o,x,u,j,a,b,first,bit,occ,receipt,replay}=live;
 const active=first.rows[j-1];
 const msg=[
   'Packet '+fmt(c)+' is held. The two actors are installed. No recipient has been contacted.',
   'Open gives start '+o.x+' and end '+x+'. The endpoint alone cannot recover the ordered internal junctions.',
   'B('+a+', '+x+') = '+hit(a,x)+'. The first turn gives '+u+'. The actor remains available for undo.',
   'B('+b+', '+u+') = '+hit(b,u)+'. The second turn gives J = '+j+'. A six-bit value identifies a site relative to this bank.',
   'Only occurrence '+occ+' at site '+j+' changes. The pulse '+active.g+' takes its tag from '+active.t+' to '+active.active+'. Every other lane misses.',
   'Repeating the pulse restores '+active.t+'. Its comparison with the changed tag is '+active.ack+'. This acknowledgment admits the response.',
   'The return difference is '+first.answer+'. A reads private bit '+bit+', captures receipt '+receipt+' and emits handle '+j+'.',
   'B consumes only the profile and its own installed names. Its first output tag is '+live.callback.answer+'. Inspect both issued calls below.',
   'Inverting the route, turn by b = '+b+' sends '+j+' to '+turn(b,j)+'. Keep the original actors available.',
   'Turn by a = '+a+' recovers '+replay+'. This is the route inverse. Full undo also reverses the scheduled writes and work. Retain the 68-bit packet, original environment and outputs for that operation.'
 ];
 $('step').value=step;
 $('progress').textContent=step+' / 9';
 $('back').disabled=step===0;$('forward').disabled=step===9;
 put('flow',stages.map((name,i)=>'<button data-step="'+i+'" aria-pressed="'+(i===step)+'" class="'+(i<step?'done':'')+'">'+i+' · '+name+'</button>').join(''));
 put('explain','<strong>'+stages[step]+'.</strong> '+msg[step]);
 $('target').textContent=step<3?'Waiting for route':step===4?'One changed · '+j:'J = '+j;
 drawLane()
}
function drawLane(){
 const {first,occ,j}=live;
 put('bank',names.map(i=>'<button aria-label="Inspect site '+i+'" data-id="'+i+'" aria-pressed="'+(inspect===i)+'" class="'+(i===j&&step>=3?'target':'')+(i===j&&step===4?' active':'')+'">'+i+'</button>').join(''));
 const lanes=first.lanes.map(u=>u[inspect-1]);
 put('lane',block([['Site',inspect],['Live value',step===4?lanes[occ].active:lanes[occ].t,step===4&&inspect===j?'proof':'live']])+
 '<p class="note spacing">Trace of two successive visits. The same installed recipient is restored between visits.</p><div class="scroll">'+
 table(['Slot','Source 0','Source 1'],[['Before','t'],['Pulse','g'],['Changed','active'],['Restored','restored'],['Ack bit','ack'],['Reply delta','reply']].map(([s,k])=>[s,...lanes.map(x=>x[k])]),(_,i)=>i===2&&inspect===j?'diff':null)+'</div>');
}
function jump(i){step=Math.max(0,Math.min(9,i));drawStage()}
$('flow').onclick=event=>{if(event.target.dataset.step!=null)jump(+event.target.dataset.step)};
$('bank').onclick=event=>{if(event.target.dataset.id){inspect=+event.target.dataset.id;drawLane()}};
$('step').oninput=()=>jump(+$('step').value);
$('begin').onclick=()=>jump(0);$('back').onclick=()=>jump(step-1);
$('forward').onclick=()=>jump(step+1);$('return').onclick=()=>jump(9);
$('input').onsubmit=event=>{event.preventDefault();apply()};
function send(c){$('packet').value=String(c);apply()}
function reset(c=11089n){
 for(const [key,value] of Object.entries({actorA:1,actorB:20,response:0,ingress:0,readback:0,represent:0}))$(key).value=value;
 step=4;matching=false;send(c)
}
$('reset').onclick=()=>reset();$('first').onclick=()=>send(11089n);
$('alternate').onclick=()=>send(11090n);$('long').onclick=()=>send(literal.limit-1n);$('bad').onclick=()=>send(literal.limit);
for(const id of ['ingress','response','readback','represent'])$(id).onchange=apply;

function drawReuse(){
 const {callback:p,h,first,j,right}=live;
 const q=second(right.tag,j^(p.bit*p.y));
 put('handoff',block([['A · old bit',first.bit,'proof'],['Profile to B',h],['Recovered J',p.j,'live'],['B · current bit',p.bit,'live'],['B · second site',q.j],['B · second bit',q.bit,'live']]));
 put('triad','t'+j+' → t'+p.y+' → t'+p.z+'<br><small>Composed endpoints</small> t'+j+' → t'+p.z);
 const entries=names.filter(k=>p.at(k,j));
 put('screen','<div class="scroll">'+table(['Program B','Result'],[
  ['Signals, high bit first',bitword(j,6)],['Returned tag',p.answer],['Private bit × e',p.bit*64],['Next profile',p.z],['Active column',j],['Rows equal to one',entries.join(', ')]
 ])+'</div>');
 const ctx=$('map').getContext('2d');
 for(let k=1;k<=63;k++)for(let i=1;i<=63;i++){
   ctx.fillStyle=p.at(k,i)?'#006f60':i===j?'#afccd8':entries.includes(k)?'#c9e3db':'#eef2f5';
   ctx.fillRect((i-1)*7,(k-1)*7,6,6);
 }
 const msg=first.bit===p.bit?'The old and current bits agree.':'The old captured bit survives even though this separately supplied receiver has a different response.';
 const reverse=p.lines[p.z-1].r===j?'Here, reversing the input to '+p.z+' would put the same two rows in the other column.':'These two rows already identify this input.';
 put('reuseMsg',msg+' Profiles J and J ⊕ e resolve to the same name. The second call to B always runs. Its argument is J ⊕ (reply × y) = '+q.j+'. Only the data path depends on the first answer. Dropping the column index leaves 42 distinct row pairs among 63 sites. '+reverse);
}
function drawHistory(){
 const {j,occ,bit,receipt,callback}=live;
 put('receipt',block([['Occurrence · 1 bit',occ,'proof'],['Old reply · 1 bit',bit,'proof'],['Site · 6 bits',bitword(j,6),'live'],['Receipt byte',receipt]]));
 $('forge').textContent=matching?'Show protected path':'Submit a matching copy';
 const detail=matching?'The copied byte '+receipt+' has exactly the same bits as the recorded one. A value-only test accepts both or rejects both. No physical acknowledgment came from the copy.':'The actual response adds site and bit. Only the acknowledged source contributes the occurrence bit. R = '+j+' + 64 × '+bit+' + 128 × '+occ+' = '+receipt+'.';
 $('integrity').className='result'+(matching?' bad':'');
 put('integrity',detail+' The receiver now reads '+callback.bit+'.');
}
$('forge').onclick=()=>{matching=!matching;drawHistory()};
$('origin').onclick=()=>{$('ingress').value=1-live.occ;apply()};
$('oldBit').onclick=()=>{$('readback').value=1-(+$('readback').value);apply()};
const scenarios=twins(24);
function originView(){
 const {v,left,right}=scenarios,n=+$('prefix').value;
 $('numCalls').textContent=n+' / 24';
 const rows=left.slice(0,n).map(([a,b],i)=>[i+1,a+' → '+b,right[i].join(' → '),v[a]+', '+v[b]+' → '+v[i+2]]);
 put('twinTable',table(['Act','Served · identities','Omitting · identities','Shared receipt'],rows,r=>r[1]!==r[2]?'diff':''));
 $('twinTable').scrollTop=$('twinTable').scrollHeight;
 put('twinStory',n<3?'No identity ambiguity has appeared.':'Every ordered profile receipt still agrees. The left run has served 0 → 1. The right run has not. Origin 37 constructs an infinite continuation with this property.');
 const both=+$('partner').value;
 put('obligation','For z = a ⊕ b with B(w,a) = 1 and B(w,b) = '+both+', B(w,z) = '+(1^both)+'. The positive target for w is '+(both?'maker b.':'child z.'));
}
$('prefix').oninput=originView;$('partner').onchange=originView;
$('third').onclick=()=>{$('prefix').value=3;originView()};
const evidence=policyExperiment(TREES);
function disclosure(policy=false){
 const {labels,counts,kept}=evidence,n=+$('seen').value;
 $('kept').textContent=n+' / 5';
 $('policy').disabled=n!==5;
 put('hits',block(labels.map(([x,y],i)=>[i?'Hit '+(i+1):'Pivot',x+' · '+y,i<n?'live':''])));
 put('disclose',block([['Equations · laws',fmt(counts[n])],['Equations · pairs',fmt(counts[n]*36)],['Policy · laws',policy?'1':'—','live'],['Policy · pairs',policy?kept.length:'—','live']]));
 put('policyMsg',policy?'Reissuing the actual policy leaves law 16,897 with chart masks '+kept.map(r=>r[1]).join(', ')+'. One law still leaves several possible preparations.':'There are '+fmt(counts[n])+' nonsingular laws satisfying the displayed positive equations. Each law admits 36 compatible plus charts. No hidden policy information was used in this count.');
}
$('seen').oninput=()=>disclosure();$('policy').onclick=()=>disclosure(true);$('equations').onclick=()=>disclosure();
function drawRecovery(row){
 const x=live.x,j=focusSite,isCurrent=j===live.j;
 const [a,b]=isCurrent?[live.a,live.b]:row[0];
 const actual=routeFunction(a,b),number=possibleFunctions(row);
 const {queries,pair,d,s,U}=recoverFunction(x,j,actual);
 const checked=names.filter(v=>U(v)===actual(v)).length;
 need(checked===63,'Function reconstruction failed');
 put('probeStats',block([['Observed',x+' → '+j],['Actor pairs',fmt(row.length)],['Possible rules',number,'proof'],['Extra probes',queries.length,'live'],['Verified outputs',checked+'/63','live']]));
 const source=isCurrent?'Current route':'First example for this site';
 const transcript=queries.map(([v,u])=>v+' → '+u).join(' · ');
 const detail=pair?'d = '+d+'. The lowest axis hitting d is w = '+queries[0][0]+'. Then s = w ⊕ U(w) = '+s+'. The unordered pair {s, s ⊕ d} = {'+pair.join(', ')+'} gives U in either order.':'These five inputs and '+x+' form a basis. XOR extends the six outputs to every profile.';
 put('probeTrace','<strong>'+source+' · extra probes</strong><br><code>'+transcript+'</code><br>'+detail);
 const why=pair?'Eight rules fit before probing. Both turns fire on x and their actors commute. A probe hitting their sum meets exactly one actor, which the change reveals.':'Even adaptive probes need five in the worst case. Follow the answers of '+(j===x?'the identity':'the single turn by '+(x^j))+'. With x and at most four extra inputs, some nonzero actor is perpendicular to them all. Prepending its turn still fits every answer and changes the rule.';
 put('probeProof',why+' The 63 comparisons independently verify the recovered map. They supply no information to recovery. Knowing the map can leave the original actor order unresolved.');
}
function drawRoutes(){
 put('fibres',names.map(i=>'<button data-dest="'+i+'" aria-pressed="'+(i===focusSite)+'">'+i+'<small>'+fmt(routeTable[i].length)+'</small></button>').join(''));
 const row=routeTable[focusSite],p=row[0];drawRecovery(row);
 put('ambiguity','For end '+live.x+' and destination '+focusSite+', '+fmt(row.length)+' ordered pairs fit. Distinguishing them takes '+Math.ceil(Math.log2(row.length))+' bits given both labels. The first pair is ('+p.join(', ')+').');
}
$('fibres').onclick=ev=>{const k=ev.target.closest('button');if(k){focusSite=+k.dataset.dest;drawRoutes()}};
$('actual').onclick=()=>{focusSite=live.j;drawRoutes()};
$('fixedEnd').onclick=()=>{focusSite=live.x;drawRoutes()};
$('positiveEnd').onclick=()=>{focusSite=names.find(j=>hit(live.x,j));drawRoutes()};
$('silentEnd').onclick=()=>{focusSite=names.find(j=>live.x!==j&&!hit(live.x,j));drawRoutes()};
$('liveEnd').onclick=$('actual').onclick;
$('sample').onclick=()=>{
 const [a,b]=routeTable[focusSite][0];$('packet').value=live.c.toString();
 $('actorA').value=a;$('actorB').value=b;step=4;apply();$('run').scrollIntoView()
};
const treeExamples=[[[1,2],[1,15]],[[1,2],[4,9]],[1,2]];
function landing(){return translate(typed(treeExamples[+$('shape').value]))}
function bridge(){
 const {eqs,starts,rank}=landing();
 put('typedTable',table(['Leaf','Earlier XOR','Actor','Required comparison'],eqs.map(({v,before,rhs},i)=>[i+1,before,v,'B(s, '+v+') = '+rhs]),r=>!starts.length&&r[2]===1?'diff':''));
 $('bridge').className='result'+(starts.length?'':' bad');
 put('bridge',starts.length?'Leaf span rank '+rank+' gives 2⁶⁻ʳ = '+starts.length+' possible starts. All survive the literal internal checks.':'No start is possible. The repeated actor 1 needs two opposite answers from the same start.');
 $('landing').innerHTML=starts.map(i=>'<option value="'+i+'">Site '+i+'</option>').join('')||'<option>None</option>';
 $('landing').disabled=$('emit').disabled=!starts.length;
}
$('emit').onclick=()=>{reset(landing().build(+$('landing').value));$('run').scrollIntoView()};
$('shape').onchange=bridge;
put('pricing',table(['Resource','Amount','Why it is needed'],BILL));
reset();bridge();originView();disclosure();
