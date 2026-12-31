// Each compiled gate stores two earlier wire references and one operation bit.
// JS reads the original input columns by name. No lookup by test row or ordinal.
const $=id=>document.getElementById(id),write=(id,x)=>$(id).textContent=x;
const number=x=>x.toLocaleString('en-US'),arrayEq=(a,b)=>a.length===b.length&&a.every((v,i)=>v===b[i]);
const on=(id,fn,event='click')=>$(id).addEventListener(event,fn);
function ensure(ok,msg){if(!ok)throw Error(msg)}
const tableRow=(cols,cls='')=>'<tr class="'+cls+'">'+cols.map(c=>'<td>'+c+'</td>').join('')+'</tr>';
const button=(attr,x,picked=false)=>'<button '+attr+' aria-pressed="'+picked+'">'+x+'</button>';
function unpackNet(net){
  const bytes=atob(net.stream);
  const gates=new Uint32Array(2*net.length);
  let pos=0;
  function read(){
    let v=0,b=0;
    while(true){
      ensure(pos<bytes.length&&b<32,'Malformed gate reference');
      const t=bytes.charCodeAt(pos++);v|=(t&127)<<b;if(t<128)return v;b+=7;
    }
  }
  const first=2+Object.values(net.inputs).flat().length;
  for(let k=first;k<net.length;k++){
    const x=read(),y=read();
    const i=k-(x>>>1),j=k-y;
    ensure(i>=0&&i<k&&j>=0&&j<k,'Wire order');
    gates[k*2]=i*2+(x&1);gates[k*2+1]=j;
  }
  ensure(pos===bytes.length,'Extra gate records');
  net.gates=gates;net.first=first;
}
// Values on multi-bit pins never exceed 44 bits. Bitwise operators are used
// only for individual gates, short coordinates and addresses.
function run(op,z,actor){
  const {gates,inputs,taps,length,first}=nets[op];
  const fwd=op==='push',t=z.t+(fwd?1:0);
  if(op==='pop'||fwd){
    if(t<1||t>10||z.j<0||z.j>=2**44||!Number.isSafeInteger(z.j))return null;
    if(fwd&&(!Number.isInteger(actor)||actor<0||actor>63))return null;
  }
  const wires=new Uint8Array(length);
  wires[1]=1;
  function load(key,v,start=0,n=inputs[key].length){
    for(let i=0;i<n;i++){wires[inputs[key][start+i]]=v%2;v=Math.floor(v/2)}
    ensure(v===0,'Input outside '+key);
  }
  if(op==='load')load('key',z.key);
  else {
    z.rows.forEach((x,i)=>load('row',x,7*i,7));
    load('shift',z.shift);
  }
  if(fwd||op==='pop'){load('time',t);load('j',z.j)}
  if(fwd)load('actor',actor);
  for(let k=first;k<length;k++){
    const x=gates[k*2],a=wires[x>>>1],b=wires[gates[k*2+1]];
    wires[k]=(x&1)?a&b:a^b;
  }
  function out(key,start=0,n=taps[key].length){
    let v=0;
    for(let i=n-1;i>=0;i--)v=2*v+wires[taps[key][start+i]];
    return v;
  }
  if(!out('valid'))return null;
  if(op==='store')return out('outkey');
  if(op==='load')return {rows:Array.from({length:6},(_,i)=>out('outrow',7*i,7)),shift:out('outshift')};
  const width=out('width'),total=out('total');
  const to={t:fwd?t:t-1,j:out('outj'),rows:Array.from({length:6},(_,i)=>out('outrow',7*i,7)),
            shift:out('outshift'),count:fwd?total:width};
  const target={...(fwd?to:z),count:total,r:out('rank'),m:out('m'),l:out('l'),d:out('d')};
  const prior={...(fwd?z:to),count:width};
  return {t,actor:fwd?actor:out('outactor'),prior,target,to,width,
    bits:taps.route.map(i=>wires[i]).join(''),left:Array.from({length:12},(_,k)=>out('left',k*44,44))};
}
function packet(z){
  const key=run('store',z);
  ensure(key!==null,'Effect was rejected by Store');
  return BigInt(key)*2n**44n+BigInt(z.j);
}
function restore(b,t){
  if(b<0n||b>=2n**63n||!Number.isInteger(t)||t<0||t>10)return null;
  const input=run('load',{key:Number(b>>44n)});
  if(!input)return null;
  const q={...input,j:Number(b%(2n**44n)),t};
  if(!t)return q.j===0&&q.shift===0&&q.rows.every(x=>x===0)?{...q,count:1}:null;
  const step=run('pop',q);
  return step?step.target:null;
}
function showPacket(){
  const b=packet(z);
  write('key',number(b>>44n));write('packet',number(b));
  $('wire').value=b.toString();$('clock').value=z.t;
  write('port','The packet carries the current register. Enter a packet and duration to test a new one.');
}
function acceptPacket(s,t){
  const x=/^[0-9]{1,19}$/.test(s)?restore(BigInt(s),t):null;
  if(!x){write('port','Rejected. The current register is unchanged.');return}
  z=x;display('pop','Restored a register from the 63-bit packet and supplied duration.');
  write('port','Accepted. Store reproduced the same packet.');
}
function equal(x,y){return x.j===y.j&&x.shift===y.shift&&x.count===y.count&&arrayEq(x.rows,y.rows)}
function verify(){
  let count=0;
  for(const line of data.lanes){
    ensure(line.push.length===10&&line.pop.length===10,'Duration');
    let state={...line.push[0].prior,t:0};
    for(const dir of ['push','pop'])for(const row of line[dir]){
      const x=run(dir,state,dir==='push'?row.actor:undefined);
      ensure(x&&x.t===row.t&&x.actor===row.actor&&x.width===row.width,'Recovered actor or width');
      ensure(x.bits===row.bits&&arrayEq(x.left,row.left),'Route pins');
      ensure(equal(x.prior,row.prior)&&equal(x.target,row.target),'Register pins');
      ensure(['r','m','l','d'].every(k=>x.target[k]===row.target[k]),'Geometry pins');
      state=x.to;ensure(equal(restore(packet(state),state.t),state),'Storage round trip');count++;
    }
    ensure(state.t===0&&state.j===0&&state.shift===0&&state.rows.every(x=>!x),'Return to root');
  }
  return count;
}
function starts(z){
  // Independent readout of the current equations for the viewer.
  return Array.from({length:63},(_,j)=>j+1).filter(x=>z.rows.every(y=>{
    let v=((x&21)<<1|(x&42)>>1)&y;
    v^=v>>4;v^=v>>2;return ((v^(v>>1))&1)===(y>>6);
  }));
}
function decode(z){
  const word=[];
  while(z.t>0){
    const v=run('pop',z);
    ensure(v,'Could not undo an occupied state');
    word.unshift(v.actor);z=v.to;
  }
  return {word,z};
}
function pricing(){
  const {push:p,pop:q}=data.gates;
  function row(k,a,b,c){return tableRow([k,...[a,b,a+b].map(number),c?number(c):'—'])}
  $('prices').innerHTML=row('Push',p.and,p.xor,p.bytes)+row('Pop',q.and,q.xor,q.bytes)+
    row('Both stored once',p.and+q.and,p.xor+q.xor,p.bytes+q.bytes)+
    row('Ten pushes and ten pops',10*(p.and+q.and),10*(p.xor+q.xor),0);
  for(const op of ['store','load']){
    const g=nets[op].stats;
    $('prices').insertAdjacentHTML('beforeend',row('Optional '+op,g.and,g.xor,g.bytes));
  }
  for(const op of Object.keys(nets))write(op+'Hash',nets[op].sha);
}
function receipts(){
  const lane=data.lanes[+$('receipt').value];
  $('history').innerHTML=lane.push.map((x,i)=>{
    const y=lane.pop[9-i];
    return tableRow([x.t,x.actor,number(x.prior.j),number(x.target.j),y.actor,number(y.prior.j)]);
  }).join('');
}
function show(id,msg,warn=false){
  $(id).classList.toggle('warn',warn);write(id,msg);
}
function options(){
  for(const id of ['preset','receipt']){
    data.lanes.forEach((lane,i)=>$(id).add(new Option(lane.name,i)));
    $(id).selectedIndex=data.lanes.reduce((best,lane,i)=>lane.push[9].target.j>data.lanes[best].push[9].target.j?i:best,0);
  }
  pricing();receipts();
  on('receipt',receipts,'change');
  on('save',()=>{
    const i=+$('receipt').value;
    const url=URL.createObjectURL(new Blob([JSON.stringify(data.lanes[i],null,2)],{type:'application/json'}));
    const a=document.createElement('a');a.href=url;a.download='rank6-'+(i+1)+'.json';a.click();
    setTimeout(()=>URL.revokeObjectURL(url),2000);
  });
  for(const fig of document.querySelectorAll('figure')){
    fig.tabIndex=0;fig.setAttribute('role','button');
    fig.setAttribute('aria-label','Enlarge '+fig.querySelector('title').textContent);
    const open=()=>{$('zoom').innerHTML=fig.innerHTML;$('large').showModal()};
    fig.addEventListener('click',open);
    fig.addEventListener('keydown',e=>{if(['Enter',' '].includes(e.key)){e.preventDefault();open()}});
  }
  on('close',()=>$('large').close());
}

let z,dir,preview,cursor=0,trace=[];
function branchRows(x,op){
  let size=x.target.count,before=op==='push'?x.prior.j:x.target.j;
  const labels=[];
  for(let i=0;i<6;i+=2){
    if(i<x.target.m)labels.push('a'+(i+1),'a'+i,'ν'+(i+1),'ν'+i);
    else for(let k=i;k<i+2;k++)labels.push(...(k<x.target.r?['a'+k,'ν'+k]:['·','·']));
  }
  const rows=[];
  for(let i=0;i<12;i++){
    const bit=+x.bits[i],left=x.left[i],right=size-left;
    ensure(left>=0&&right>=0,'Inconsistent subtree sizes');
    if(op==='pop')ensure(bit===+(before>=left),'Branch threshold');
    const after=before+bit*(op==='push'?left:-left);
    rows.push({label:labels[i],size,before,left,right,bit,after});
    before=after;size=bit?right:left;
  }
  ensure(size===x.width&&before===x.to.j,'Prefix result');
  return rows;
}
function bitAt(i){
  cursor=i;
  const b=trace[i],name=b.label==='·'?'padding':b.label;
  write('bitTitle','Bit '+(i+1)+' / '+name);
  $('prev').disabled=i===0;$('nextBit').disabled=i===11;
  $('path').innerHTML=trace.map((row,k)=>button('data-i="'+k+'" aria-label="Bit '+(k+1)+', '+row.label+', '+row.bit+'"','<small>'+row.label+'</small>'+row.bit,k===i)).join('');
  $('trace').innerHTML=trace.map((row,k)=>tableRow([k+1,number(row.before),number(row.left),row.bit,number(row.after)],k===i?'active':'')).join('');
  const selected=$('trace').children[i],sc=$('trace').closest('.scroll');
  sc.scrollTop=selected.offsetTop-selected.parentElement.children[0].offsetTop-sc.clientHeight/2+52;
  write('formula',number(b.before)+(dir==='pop'?' − ':' + ')+number(b.bit*b.left)+' = '+number(b.after));
  $('tree').children[0].style.width=100*b.left/b.size+'%';$('tree').children[1].style.width=100*b.right/b.size+'%';
  write('leftCount',number(b.left));write('rightCount',number(b.right));
  const why=dir==='pop'?(b.bit?'The index reaches the right subtree. Subtract the full left count.':'The index sits inside the left subtree. Carry it through unchanged.'):(b.bit?'Take the right branch and add the left count.':'Take the left branch and carry the partial index through unchanged.');
  write('why',name==='padding'?'No coordinate remains here. Only the zero branch has histories.':why);
}
function setMode(mode){
  dir=mode;
  const forward=dir==='push';
  $('pop').disabled=z.t===0;$('push').disabled=z.t===10;
  for(const op of ['push','pop'])$(op).setAttribute('aria-pressed',op===dir);
  $('actor').disabled=!forward;
  preview=run(dir,z,forward?$('actor').valueAsNumber:undefined);
  const phase=z.t+(forward?1:0);
  $('commit').disabled=!preview;
  write('phase',phase+'  /  '+phase.toString(2).padStart(4,'0'));
  write('actorTitle',forward?'Supplied actor':'Recovered actor');
  write('commit',forward?'Apply push':'Apply pop');
  $('validRoute').hidden=!preview;
  if(!preview){
    show('status','Refused. Supply a nonzero six-bit actor that hits a surviving image.',true);
    for(const id of ['call','next','nextTime'])write(id,'—');
    write('routeSummary','No route is valid for the proposed call.');
    trace=[];
    return;
  }
  show('status',(forward?'Push':'Pop')+' accepted. The current register stays in place until you apply it.');
  write('call',preview.actor);write('next',number(preview.to.j));write('nextTime',preview.to.t);
  const e=preview.target;
  write('routeSummary',(forward?'Push at ':'Pop at ')+phase+' · actor '+preview.actor+' · '+number(e.count)+' orders in the target effect. Select a bit to inspect it.');
  write('geo','Span r = '+e.r+' · paired rank m = '+e.m+' · λ = '+e.l+' · d = '+e.d);
  trace=branchRows(preview,dir);bitAt(0);
}
function display(mode,note){
  showPacket();
  const w=decode(z).word;
  const binary=z.j.toString(2).padStart(44,'0').match(/.{4}/g);
  const valid=starts(z);
  const lane=data.lanes[+$('preset').value];
  $('times').innerHTML=Array.from({length:11},(_,t)=>button('data-t="'+t+'"',t,t===z.t&&equal(z,t?lane.push[t-1].target:lane.push[0].prior))).join('');
  write('duration',z.t+' / 10');write('count',number(z.count));
  write('required',z.count===1?0:(z.count-1).toString(2).length);
  write('value',number(z.j));write('decoded',w.length?w.join(' · '):'Empty word');
  $('digits').innerHTML=binary.map(s=>'<div>'+[...s].map(b=>'<i class="'+(+b?'set':'')+'"></i>').join('')+'</div>').join('');
  $('digitlabel').innerHTML=binary.map(s=>'<span>'+s+'</span>').join('');
  write('starts',valid.length+' / 63');write('shift',z.shift);
  write('survive',valid.map(v=>v+'→'+(v^z.shift)).join('  '));
  $('rows').innerHTML=[0,1,2,3,4,5,'','λ'].map(x=>'<small>'+x+'</small>').join('')+z.rows.map(v=>Array.from({length:8},(_,j)=>{
    if(j===6)return '<small>=</small>';
    const bit=v>>(j===7?6:j)&1;
    return '<i class="'+(bit?(j===7?'rhs':'on'):'')+'">'+bit+'</i>';
  }).join('')).join('');
  $('ord').value=z.j;$('all').disabled=!z.t;
  show('note',note);
  setMode(z.t===10?'pop':z.t===0?'push':mode);
}
function load(t){
  const line=data.lanes[+$('preset').value];
  z={...(t?line.push[t-1].target:line.push[0].prior),t};
  $('actor').value=line.word[Math.min(t,9)];
  display('pop','Loaded native checkpoint '+t+'. Push uses the supplied actor field.');
}
function tryIndex(j){
  const q={...z,j};
  const fits=Number.isSafeInteger(j)&&j>=0&&j<2**44;
  if(!fits||(z.t?!run('pop',q):j!==0)){
    $('ord').value=z.j;
    show('note',!fits?'Enter a whole number from 0 through 17,592,186,044,415.':'Index '+number(j)+' refused. This effect has '+number(z.count)+' possible orders. Register unchanged.',true);
    return;
  }
  z=q;display('pop','Loaded index '+number(z.j)+' with the effect unchanged.');
}
function controls(){
  on('restore',()=>acceptPacket($('wire').value.trim(),$('clock').valueAsNumber));
  on('badKey',()=>acceptPacket((524287n<<44n).toString(),z.t));
  on('preset',()=>load(10),'change');
  on('times',e=>{const b=e.target.closest('[data-t]');if(b)load(+b.dataset.t)});
  on('set',()=>tryIndex($('ord').valueAsNumber));
  on('ord',e=>{if(e.key==='Enter')tryIndex($('ord').valueAsNumber)},'keydown');
  on('actor',()=>{if(dir==='push')setMode(dir)},'input');
  on('reject',()=>tryIndex(z.count));on('low',()=>tryIndex(0));on('high',()=>tryIndex(z.count-1));
  on('pop',()=>setMode('pop'));on('push',()=>setMode('push'));
  on('all',()=>{
    const r=decode(z);z=r.z;$('actor').value=r.word[0];
    display('push','Returned to the root. Recovered sequence · '+r.word.join(' · ')+'.');
  });
  on('commit',()=>{
    if(!preview)return;
    const actor=preview.actor;
    z=preview.to;
    if(dir==='pop')$('actor').value=actor;
    display(dir,dir==='pop'?'Recovered actor '+actor+'. Its value is available in the push field.':'Applied actor '+actor+'.');
  });
  on('prev',()=>bitAt(cursor-1));on('nextBit',()=>bitAt(cursor+1));
  on('path',e=>{
    const b=e.target.closest('[data-i]');
    if(b){const i=+b.dataset.i;bitAt(i);$('path').children[i].focus({preventScroll:true})}
  });
  load(10);
}
async function boot(){
  options();
  try{
    for(const net of Object.values(nets))unpackNet(net);
    const n=verify();
    controls();
    $('controls').inert=false;$('storage').inert=false;
    show('boot',number(n)+' native operations matched by the embedded gate interpreter. All controls run offline.');
    return true;
  }catch(e){
    console.error(e);
    show('boot','Gate verification failed. Native receipts remain below. '+e.message,true);
    return false;
  }
}
const ready=boot();
