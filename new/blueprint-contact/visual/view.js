const $=id=>document.getElementById(id);
const put=(id,s)=>{$(id).innerHTML=s};
const fmt=n=>n.toLocaleString('en-US');
const parseAddress=id=>{
 const s=$(id).value.trim();
 ensure(/^\d{1,26}$/.test(s),'Enter an unsigned decimal address.');
 return BigInt(s)
};
const choose=(id,opts,value)=>{
 put(id,opts.map(i=>'<option value="'+i+'">'+i+'</option>').join(''));
 $(id).value=String(value)
};
function table(labels,rows,active=-1){
 return '<table><thead><tr>'+labels.map(v=>'<th>'+v+'</th>').join('')+'</tr></thead><tbody>'+rows.map((r,i)=>'<tr class="'+(i===active?'focus':'')+'">'+r.map(v=>'<td>'+v+'</td>').join('')+'</tr>').join('')+'</tbody></table>';
}
let A,draftLaw,draftChart,phase=0,tree,request,bankLaw;
function drawDraft(){
 const headings=['·',...axes].map(v=>'<span>'+v+'</span>');
 const bit=(id,v,k,l)=>'<button aria-pressed="'+!!(v>>k&1)+'" aria-label="'+l+'" data-'+id+'="'+k+'">'+(v>>k&1)+'</button>';
 for(const x of axes){
  headings.push('<b>'+x+'</b>');
  for(const y of axes){
   const k=pairs.findIndex(([a,b])=>Math.min(x,y)===a&&Math.max(x,y)===b);
   headings.push(y>x?bit('law',draftLaw,k,'B of '+x+' and '+y):'<span>'+(x===y?'0':(draftLaw>>k&1))+'</span>')
  }
 }
 put('matrix',headings.join(''));
 put('roles',axes.map((x,i)=>'<div>'+x+'<br>'+bit('role',draftChart,i,'Q of '+x)+'</div>').join(''));
 const warn=()=>{drawDraft();$('acquired').className='result mt';put('acquired','Trial edits pending. The previously acquired answers remain in use.')};
 for(const e of document.querySelectorAll('[data-law]'))e.onclick=()=>{draftLaw^=1<<Number(e.dataset.law);warn()};
 for(const e of document.querySelectorAll('[data-role]'))e.onclick=()=>{draftChart^=1<<Number(e.dataset.role);warn()};
}
function starView(){
 const z=+$('starA').value,w=+$('starB').value,candidates=stars(A,z,w);
 const maker=A.maker(z,0).filter(x=>x<(x^z));
 put('makers',maker.map(x=>'<span>'+x+' ⊕ '+(x^z)+'</span>').join(''));
 put('residual','First star at '+z+' → <strong>'+candidates.length+' compatible laws with charts</strong>. After the star at '+w+' → <strong>'+candidates.filter(k=>k.ok).length+' remaining</strong>. '+(z===w?'Repeating evidence adds no constraint.':'The second output is distinct.'));
}
$('starA').onchange=$('starB').onchange=starView;
$('repeat').onclick=()=>{$('starB').value=$('starA').value;starView()};
function moveView(){
 const z=+$('payload').value,a=+$('actor').value,rows=move(A,z,a);
 put('timeline',table(['Stage','Payload tag','Reader','z','d','t','Role'],rows.map(r=>[r.label,r.p,r.reader,r.z,r.d,r.t,r.q?'Marked':'Fresh']),phase));
 const changed=rows[1].q!==rows[0].q;
 const facts=['Actor '+a+' on payload '+z+'. '+(changed?'The first turn alone changes the reading.':'This choice leaves the reading unchanged at the intermediate step.'),changed?'Reading between the two calls would give a different role.':'The intermediate role happens to agree in this trial.','Both recipients have moved or taken a silent step. The initial role is preserved.','The reader is restored. One inverse turn remains.','Both exact recipients are back at their initial values.'];
 put('readout',facts[phase]);$('carry').disabled=phase===4;
}
function eraser(){
 const z=A.Y[0],a=A.maker(z,0)[0];
 choose('payload',names,z);choose('actor',names,a);phase=0;moveView()
}
$('carry').onclick=()=>{phase=Math.min(4,phase+1);moveView()};
$('rewind').onclick=$('actor').onchange=$('payload').onchange=()=>{phase=0;moveView()};
$('eraser').onclick=eraser;

function treeSvg(p){
 const n=Math.max(1,2*p.n);
 let i=0,maxY=0,lines='',nodes='';
 function locate(z,d){
  const y=d*55+26;maxY=Math.max(y,maxY);
  let x;
  if(z.n){
   const a=locate(z.l,d+1),b=locate(z.b,d+1);
   x=(a+b)/2;
   for(const u of [a,b])lines+='<line x1="'+x+'" y1="'+y+'" x2="'+u+'" y2="'+(y+55)+'" stroke="#90a6b0"/>';
  }else x=(++i-.5)*840/n;
  nodes+='<circle cx="'+x+'" cy="'+y+'" r="19" fill="'+(z.n?'#006e61':'#142937')+'"/><text x="'+x+'" y="'+(y+5)+'" text-anchor="middle" fill="white">'+z.z+'</text>';
  return x
 }
 locate(p,0);
 return '<svg role="img" aria-label="Fresh leaves in navy, marked branches in green" viewBox="0 0 840 '+(maxY+30)+'">'+lines+nodes+'</svg>'
}
function bridge(){
 const support=starts(A,tree);
 let msg='<strong>'+support.length+' of 63 possible starts</strong> admit every literal hit under the installed law. ';
 if(support.length){
  const r=support[0];
  msg+='First path <span class="num">'+r.join(' → ')+'</span>. ';
  if(A.law===canonical){
   const c=lineCode(tree,r[0]);
   msg+='Dense line packet <span class="num">'+c+'</span>. <button id="lineout">Request its end ↓</button>'
  }else msg+='The historical Dense line codec uses the adjacent-pair law, so this path is shown as a witness only.';
 }else msg+='The typed tree still has a well-defined root and may request it directly.';
 put('bridge',msg);
 if($('lineout'))$('lineout').onclick=()=>{literalRequest(lineCode(tree,support[0][0]));$('response').scrollIntoView()};
}
function showTree(c){
 tree=recover(A,c);
 const p=tree;
 $('addr').value=c.toString();$('tree').value=p.word;
 $('treeerror').textContent='';
 put('packet','<strong>'+(p.n?'Mark ':'Fresh ')+p.z+'</strong> · '+Math.max(1,2*p.n)+' leaves · address <span class="num">'+p.c+'</span>. '+(p.n?'Both children were decoded and rejoined using this packet and the installed answers.':'Only a leaf name is present.'));
 put('codebits',c.toString(2).padStart(45,'0').match(/.{5}/g).map(v=>'<span>'+v+'</span>').join(''));
 put('treeview',treeSvg(p));
 $('left').value=p.l?p.l.c.toString():'';$('right').value=p.b?p.b.c.toString():'';
 if(p.n){
  const half=(u,left)=>'<div class="node '+(left?'':'right')+'"><strong>'+(left?'Left':'Right')+' · '+u.c+'</strong><br>'+u.word+'<br><button id="'+(left?'useL':'useR')+'">Open this child</button></div>';
  put('children',half(p.l,true)+half(p.b,false));
  $('useL').onclick=()=>showTree(p.l.c);$('useR').onclick=()=>showTree(p.b.c)
 }else put('children','');
 const woven=p.wide.map((v,i)=>'<div class="slot '+(v?(i%2?'filled odd':'filled'):'')+'">'+i+'<b>'+(v||'–')+'</b></div>').join('');
 put('weave',woven);
 const k=p.wide.filter(Boolean).length;
 put('wideResult',k+' occupied and '+(32-k)+' empty slots. '+(p.n?'Splitting even and odd slots restored both exact child banks.':'A fresh value occupies only slot zero.'));
 bridge()
}
function attempt(fn){
 try{showTree(fn())}catch(e){$('treeerror').textContent='Refused. '+e.message+' The last accepted packet is shown below.'}
}
$('treeform').onsubmit=e=>{e.preventDefault();attempt(()=>parseTree(A,$('tree').value))};
$('pairform').onsubmit=e=>{e.preventDefault();attempt(()=>join(A,parseAddress('left'),parseAddress('right')))};
$('packetform').onsubmit=e=>{e.preventDefault();attempt(()=>parseAddress('addr'))};
$('first').onclick=()=>showTree(36n);$('second').onclick=()=>showTree(38n);
$('four').onclick=()=>showTree((A.law===canonical&&A.chart===0)?parseTree(A,'((1 2) (4 9))'):pack(A,A.Y[0],2,0n));
$('ten').onclick=()=>showTree(BigInt(DATA.ten));
$('same').onclick=()=>{
 if(A.law===canonical&&A.chart===0)acquire(...DATA.alt);
 else acquire(canonical,0);
 $('ten').click();fromTree()
};
$('mixed').onclick=()=>{
 const x=A.maker(A.Y[0],0)[0];$('left').value=String(pack(A,x,0,0n));$('right').value='36';$('pairform').requestSubmit()
};
$('padding').onclick=()=>{$('addr').value=String(total);$('packetform').requestSubmit()};
$('link').onclick=()=>{$('bridge').scrollIntoView({block:'center'})};
$('trap').onclick=()=>{acquire(canonical,0);showTree(parseTree(A,'((1 2) (1 15))'));$('bridge').scrollIntoView({block:'center'})};

const privateBits=[0,...names.map(x=>Number(0x17586a59b3a9n>>BigInt(x-1)&1n))];
function bankView(){
 renderEcho();
 const i=+$('bus').value,run=respond(bankLaw,request,i);
 const labels=['Prepared','Act','Acknowledge','Undo'];
 put('bank',run.map(u=>'<button title="Name '+u.x+', recipient '+u.v+'" class="'+(u.changed?'changed':'')+'" aria-pressed="'+!!u.s+'" data-address="'+u.x+'">'+u.x+'</button>').join(''));
 for(const e of document.querySelectorAll('[data-address]')){
  e.onclick=()=>{const x=+e.dataset.address;issue(bankLaw,x,'Direct named request '+x+' under comparison mask '+bankLaw.law+'.')}
 }
 const one=run[request-1];
 const details=!request?'No actor is enabled.':i===0?'Site '+request+' is requested.':i===1?'Only site '+request+' changed.':i===2?'The original tag reads '+one.ack+' against its new value at site '+request+'.':'All recipients restored. The request is retained for reversal.';
 put('bankout','<strong>'+labels[i]+' · '+run.filter(u=>u.changed).length+' changed</strong><br>'+details);
 let note='';
 if(i===2&&request){
   const reply=run.reduce((a,b)=>a^b.reply,0);
   ensure(reply===one.start,'Reply failed to recover the tag.');
   const r=move(bankLaw,1,request);
   note='The reverse orientation returns tag <strong>'+reply+'</strong> by XORing the 63 differences T(tᵢ, gᵢ) ⊕ gᵢ. It acts on the tag of 1 and the reader. Their values change as follows.<br><span class="num">('+r[0].p+', 128) → ('+r[2].p+', '+r[2].reader+') → ('+r[4].p+', 128)</span>.'
 }
 put('carryback',note);
 const start=Math.max(0,Math.min(60,request-2));
 put('stimulus',table(['Site','Axis','Actor','Before','Now','Ack'],run.slice(start,start+3).map(u=>[u.x,u.y,u.a,u.start,u.v,i===2?u.ack:'–']),request-1-start))
}
function issue(law,x,description){
 request=x;bankLaw=law;
 $('bankerror').textContent='';put('origin',description);$('bus').value='2';bankView()
}
function fromTree(){
 issue(A,tree.z,'<strong>Typed root '+tree.z+'</strong> from 45-bit address <span class="num">'+tree.c+'</span> under comparison mask '+A.law+' and chart mask '+A.chart+'.')
}
function literalRequest(c){
 const q=literal.openCode(c);
 $('literal').value=String(c);
 let s='<strong>Literal end '+q.z+'</strong> · 68-bit Dense packet <span class="num">'+c+'</span> · adjacent pairs and chart zero. ';
 if(q.n>1)s+='The actual junction is '+literal.split(c).y+'. ';
 s+='Only the end address is requested.';
 issue(buildLaw(canonical,0),q.z,s)
}
$('takeTyped').onclick=fromTree;
$('takeLiteral').onclick=()=>literalRequest(11089n);
$('otherLiteral').onclick=()=>literalRequest(11090n);
$('literalform').onsubmit=e=>{
 e.preventDefault();
 try{literalRequest(parseAddress('literal'))}catch(error){
  issue(buildLaw(canonical,0),0,'Unauthenticated address. All responders idle.');$('bankerror').textContent=error.message
 }
};
$('cancel').onclick=()=>issue(bankLaw,0,'Request bus cleared. No address selected.');
$('emit').onclick=()=>{fromTree();$('response').scrollIntoView()};
$('bus').oninput=bankView;
for(const [id,v] of [['go',1],['ack',2],['undo',3]])$(id).onclick=()=>{$('bus').value=String(v);bankView()};

function acquire(law,chart){
 draftLaw=law;draftChart=chart;drawDraft();
 let a;
 try{
   const obs=install(buildLaw(law,chart));
   a=buildLaw(obs.law,obs.chart)
 }catch(e){$('acquired').className='result bad mt';$('acquired').textContent=e.message;return}
 A=a;
 const h=encodeContext(A);
 ensure(String(decodeContext(h))===String([law,chart]),'Context mismatch');
 $('ctx').value=String(h);
 put('ctxmsg','Packed context <span class="num">'+h.toString(2).padStart(19,'0')+'</span>. Expanding the 19 bits restores the 21 answers.');
 $('acquired').className='result mt';
 put('acquired','<strong>Installed · rank 6 · plus chart</strong><br>Law mask '+A.law+' · chart mask '+A.chart+'<br>35 fresh · 28 marked · 1 extra reader');
 choose('starA',A.Y,A.Y[0]);choose('starB',A.Y,A.Y[1]);starView();eraser();
 $('four').click();fromTree()
}
$('contextForm').onsubmit=e=>{
 e.preventDefault();
 try{acquire(...decodeContext(Number(parseAddress('ctx'))))}
 catch(e){$('ctxmsg').textContent=e.message}
};
$('apply').onclick=()=>acquire(draftLaw,draftChart);
$('reset').onclick=()=>{draftLaw=A.law;draftChart=A.chart;drawDraft();$('acquired').className='result mt';put('acquired','Current law mask '+A.law+' and chart mask '+A.chart+' restored in editor.')};
$('std').onclick=()=>acquire(canonical,0);
$('shift').onclick=()=>acquire(canonical,2);
$('shear').onclick=()=>acquire(...DATA.alt);
$('bad').onclick=()=>acquire(0,0);
acquire(canonical,0);literalRequest(11089n);
function price(id,data,keys,labels){
 put(id,table(labels,data.map(row=>keys.map(k=>fmt(row[k])))))
}
price('billing',DATA.ledger.concat(DATA.context,DATA.compact.map(r=>({...r,operation:'Compact '+r.operation}))),['operation','bits','pins','outputs','slots','scratch','turns','fixed','live','swaps','rom','pc'],['Service','Bits','Input','Output','Slots','Scratch','Turns','Fixed','Live','Swaps','ROM bits','PC bits']);
price('costs',DATA.costs,['module','pins','taps','products','xors','peak','bytes'],['Circuit','Input','Output','Products','XOR','Peak wires','Bytes']);

function renderEcho(){
 const issued=echo(bankLaw,request,privateBits);
 const row=issued[(request||15)-1];
 const answer=issued.reduce((a,r)=>a^r.out,0);
 $('flipEcho').disabled=!request;
 $('flipEcho').textContent=request?'Toggle site '+request+' reply':'Select a site above';
 put('echoInfo','<strong>Reply '+answer+'</strong> · '+(request?'Site '+request+' stores '+row.local+'.':'All off. Showing site 15.')+' Addresses and prepared keys stay fixed. Changed sites · '+issued.filter(r=>r.t!==r.active).length+'. All 63 are restored.');
 put('echoState',table(['Step','Actor','Recipient','After'],[
 ['1 · Prepare pulse',row.k,row.h,row.g],['2 · Deliver',row.g,row.t,row.active],['3 · Restore',row.g,row.active,row.site],['4 · Receive',row.site,row.g,row.back],['5 · Return',row.k,row.back,install(bankLaw).turn(row.k,row.back)],['6 · Decode',row.v,install(bankLaw).turn(row.k,row.back),row.ack]]));
 put('echoMiss','With step 4 omitted, the returned signal would be '+row.bypass+' instead of '+row.ack+'. '+(request?'The difference is detectable at this site.':'The inactive site is indifferent.'));
}
$('flipEcho').onclick=()=>{if(request)privateBits[request]^=1;renderEcho()};
renderEcho();
