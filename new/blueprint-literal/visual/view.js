const $=id=>document.getElementById(id);
const fmt=x=>x.toLocaleString('en-US');
const table=(head,rows)=>'<table><thead><tr>'+head.map(v=>`<th>${v}</th>`).join('')+'</tr></thead><tbody>'+rows.map(r=>'<tr>'+r.map(v=>`<td>${v}</td>`).join('')+'</tr>').join('')+'</tbody></table>';
function button(where,name,fn){
  const e=document.createElement('button');
  e.textContent=name;e.onclick=fn;$(where).append(e);
  return e;
}
function middle(y){
  const l=load(10,10^y),r=load(y,y^15),c=join(l,r);
  $('choice').innerHTML=`<strong>p10 → p${y} → p15</strong> · actor order ${10^y}, ${15^y}<br>Join(${l}, ${r}) gives packet <b>${c}</b>. The fixed right line p11 → p15 ${y===11?'accepts this left arm.':'fails with this left arm.'}`;
  for(const b of $('junctions').children)b.setAttribute('aria-pressed',Number(b.textContent)===y);
  $('shown').oninput=()=>{
    const k=Number($('shown').value),names=fibre(10,1,15,1),cell=names.indexOf(y)>>(4-k);
    const visible=names.filter((_,i)=>i>>(4-k)===cell);
    const verdict=visible.includes(11)?(visible.length===1?'yes':'undetermined'):'no';
    $('revealed').value=String(k);
    $('posterior').textContent=visible.length+' possible contacts · '+visible.join(', ')+
      '. Is the junction p11? '+verdict+'. Trace plus one on raw bits = '+(1+k)+
      ', on centered cell indicators = '+2**k+'.';
  };
  $('shown').oninput();
  $('inspect').onclick=()=>{request(()=>c);$('packet').scrollIntoView()}
}
for(const y of fibre(10,1,15,1))button('junctions',y,()=>middle(y));
middle(11);
for(const [title,form] of samples)button('sample',title,()=>{
  $('form').value=form;$('start').value=10;request(()=>compose(10,form))
});
let trail=[];
function request(fn,inside=false){
  if(!inside)trail=[];
  try{
    const c=fn(),p=decode(c);
    $('addr').value=String(c);$('form').value=p.word;$('start').value=p.x;
    $('detail').hidden=false;$('alert').className='result';
    $('alert').innerHTML=`<strong>${p.n>1?'Pair':p.n?'Leaf':'Empty start'} · ${p.c}</strong> &nbsp; p${p.x} → p${p.z} &nbsp; · &nbsp; ${p.n} ${p.n===1?'leaf':'leaves'} · B = ${p.t}`;
    $('codebits').innerHTML=c.toString(2).padStart(68,'0').match(/.{4}/g).map(a=>`<span>${a}</span>`).join('');
    $('path').innerHTML=`${p.word}<br>${p.route.join(' → ')}`;
    $('back').hidden=trail.length===0;$('back').onclick=()=>request(()=>trail.pop(),true);
    const node=(q,name)=>`<div class="node ${name}">${name} · ${q.c}<br>p${q.x} → p${q.z} · ${q.n} ${q.n===1?'leaf':'leaves'}<br>${q.word}<br><button id="go${name}">Open ${name}</button></div>`;
    if(p.s){
      const {y,d,b}=p.s;
      $('lc').value=String(p.l.c);$('rc').value=String(p.r.c);
      $('children').innerHTML=`<h3>Split · actual root junction p${y}</h3><div class="grid">${node(p.l,'left')}${node(p.r,'right')}</div>
        <details><summary>How the packet determines the cut</summary>
        <p>At this length and these endpoints the local rank is ${fmt(openCode(c).r)}. It lies in the block [${fmt(b.lo)}, ${fmt(b.hi)}) with left length ${b.i} and comparison bits ${b.u}, ${b.v}.</p>
        <p>Subtract the block start and divide by ${fmt(b.step)}. The quotient ${d} selects p${y} in this block. Divide the remainder by ${fmt(b.R)} to recover child ranks ${fmt(openCode(p.l.c).r)} and ${fmt(openCode(p.r.c).r)}. Rejoining yields ${c}.</p></details>`;
      for(const [name,q] of [['left',p.l],['right',p.r]])$('go'+name).onclick=()=>{trail.push(c);request(()=>q.c,true)};
    }else{
      $('lc').value='';$('rc').value='';
      $('children').textContent=p.n?`Actor ${p.a} loaded at p${p.x}. Split refuses a leaf.`:'This empty start cannot join or split.';
    }
    const [stride,wide]=alternatives(p);
    $('children').insertAdjacentHTML('beforeend',`<details><summary>Same tree on the other layouts</summary><div class="num">Stride · 68 bits · ${stride}<br>Wide &nbsp; · 69 bits · ${wide}</div><p>These layouts place the shorter child first in the local product, with left first on ties. The decimal input above accepts Dense packets only.</p></details>`)
  }catch(e){
    $('detail').hidden=true;$('alert').className='result bad';$('alert').textContent='Refused · '+e.message+' No new packet was produced.';
  }
}
function read(id){
  const s=$(id).value.trim();check(/^\d+$/.test(s),'Enter an unsigned decimal packet.');
  return BigInt(s);
}
$('builder').onsubmit=e=>{e.preventDefault();request(()=>compose(Number($('start').value),$('form').value))};
$('decoder').onsubmit=e=>{e.preventDefault();request(()=>read('addr'))};
$('joiner').onsubmit=e=>{e.preventDefault();request(()=>join(read('lc'),read('rc')))};
$('padding').onclick=()=>{$('addr').value=String(limit);request(()=>limit)};
request(()=>compose(10,word10(1,4)));
const square=[];
for(const x of [10,2])for(const z of [15,9]){
  const l=load(x,x^11),r=load(11,11^z);
  square.push([`${x} → 11 → ${z}`,l,r,join(l,r)])
}
$('rectangle').innerHTML=table(['Actual path','Left','Right','Parent'],square);
$('op').innerHTML=Object.keys(library).map(k=>`<option>${k}</option>`).join('');
function step(k){
  const op=$('op').value,w=library[op],len=w.length,seq=w+w.split('').reverse().join('');
  const player=$('player');
  player.max=2*len;player.value=k; k=Number(player.value);
  const rows=[];
  for(const x of types)for(const y of types){
    const v=trace(op,x,y);
    rows.push([x,y,v[0],v[k],v[len],v[2*len]])
  }
  const widths=Array.from({length:2*len+1},(_,i)=>new Set([0,1,2,3].map(j=>trace(op,j>>1,j&1)[i])).size);
  const set=[...new Set(rows.map(r=>r[3]))].sort((x,y)=>x-y);
  $('range').innerHTML='Current profiles '+set.map(a=>`<b>${a}</b>`).join('')+` &nbsp;·&nbsp; peak ${Math.max(...widths)} across this word`;
  $('trace').innerHTML=table(['x','y','Start','Now','Result','Restored'],rows);
  $('turn').textContent=`${k<=len?'Forward':'Inverse'} · step ${k} of ${2*len}`;
  $('explanation').textContent=(k?`Last actor ${seq[k-1]}. `:'Prepared target. ')+`The first ${len} turns write the result. The next ${len} restore the initial target.`;
  $('prev').disabled=!k;$('next').disabled=k===2*len;
  $('steps').innerHTML='';
  for(let i=0;i<=2*len;i++){
    const el=button('steps',i?seq[i-1]:'•',()=>step(i));
    el.setAttribute('aria-label',`Step ${i}, ${i?'actor '+seq[i-1]:'start'}`);
    el.className=i===k?'on':'';el.setAttribute('aria-pressed',i===k)
  }
}
$('player').oninput=e=>step(e.target.value);
$('next').onclick=()=>step(+$('player').value+1);
$('prev').onclick=()=>step(+$('player').value-1);
$('image').onclick=()=>step(library[$('op').value].length);
$('reset').onclick=()=>step(2*library[$('op').value].length);
$('op').onchange=()=>step(0);
step(5);
function update(){
  const mode=$('mode').value,names=['Dense','Stride','Wide'];
  const machine=names.map(s=>DATA.ledger.find(v=>v.scheme===s&&v.operation===mode));
  const raw=names.map(s=>DATA.cost.find(v=>v.module===(s==='Dense'?'':s)+mode));
  const show=(cols,defs)=>table(['Measure',...names],Object.entries(defs).map(([k,v])=>[v,...cols.map(col=>fmt(col[k]))]));
  $('machineData').innerHTML=show(machine,{bits:'Record bits',pins:'Input pins',outputs:'Output pins',slots:'Slots',scratch:'Scratch',turns:'Direct turns',fixed:'Fixed uses',live:'Live uses',swaps:'Line swaps',rom:'Program bits',pc:'Counter bits'});
  $('raw').innerHTML=show(raw,{products:'Products',xors:'XORs',pins:'Inputs',taps:'Taps',peak:'Peak live',bytes:'Source bytes'});
}
$('mode').onchange=update;update();
function choose(){
  const top=Number($('budget').value),width=Number($('cap').value),price=Number($('route').value);
  const options=DATA.schedules.filter(v=>v.bits<=width&&v.slots<=top);
  const total=v=>v.turns+v.swaps*price;
  const panel=$('winner');
  if(!Number.isInteger(top)||top<1||top>1000000){
    panel.className='result bad';panel.textContent='Enter a whole number between 1 and 1,000,000.';return
  }
  if(!options.length){
    panel.className='result bad';panel.textContent='None of these measured Join schedules fits this budget.';return
  }
  const w=options.sort((a,b)=>total(a)-total(b)||a.slots-b.slots)[0];
  panel.className='result';
  panel.innerHTML=`<strong>${w.scheme} · ${w.bits} bits · ${w.block===-1?'minimum interval scratch':w.block?'blocks of '+fmt(w.block):'full pass'}</strong><br>${fmt(w.slots)} installed slots · ${fmt(w.scratch)} clean scratch · ${fmt(total(w))} turns<br>${fmt(w.turns)} direct turns${price?' + 42 × '+fmt(w.swaps)+' adjacent swaps':''} · ${options.length} feasible schedules`;
}
for(const id of ['budget','cap','route'])$(id).oninput=choose;
choose();
