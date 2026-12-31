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

// All 56-bit wire values, subtree sizes, additions and comparisons use BigInt.
const LIMIT=1n<<56n;
function run(code,actor,undo){
  if(typeof code!=='bigint'||code<0n||code>=LIMIT||!Number.isInteger(actor)||actor<0||actor>63)return null;
  const {first,length,gates,taps,inputs}=net,wires=new Uint8Array(length);
  wires[1]=1;
  function put(field,v){
    for(const id of inputs[field]){wires[id]=Number(v&1n);v>>=1n}
    ensure(v===0n,'Input width exceeded');
  }
  put('code',code);put('actor',BigInt(actor));put('undo',BigInt(undo));
  for(let k=first;k<length;k++){
    const x=gates[k*2],a=wires[x>>>1],b=wires[gates[k*2+1]];
    wires[k]=(x&1)?a&b:a^b;
  }
  function out(key,k=0,w=taps[key].length){
    let y=0n;
    for(let i=w-1;i>=0;i--)y=2n*y+BigInt(wires[taps[key][k*w+i]]);
    return w>6?y:Number(y);
  }
  if(!out('valid'))return null;
  const vector=(key,n,w)=>Array.from({length:n},(_,k)=>out(key,k,w));
  return {code:out('outcode'),actor:out('outactor'),depth:out('depth'),rank:out('rank'),
          shift:out('shift'),mu:out('mu'),basis:vector('basis',6,6),side:vector('side',10,1),
          digit:vector('digit',10,6),letter:vector('letter',10,6),rest:vector('rest',10,56)};
}
const pop=c=>run(c,0,1),push=(c,a)=>run(c,a,0);
function view(c){return c===0n?push(c,1):pop(c)}
const inside=r=>(1<<r)>>1,outside=r=>64-(1<<r);
const G=[Array(7).fill(1n)];
for(let h=1;h<=10;h++){
  const v=G[h-1];
  G.push(v.map((x,r)=>1n+BigInt(inside(r))*x+BigInt(outside(r))*(v[r+1]||0n)));
}
const END=G[10][0];
const all=Array.from({length:63},(_,i)=>i+1);
function dot(x,y){
  let v=x&y;v^=v>>4;v^=v>>2;
  return (v^(v>>1))&1;
}
function pair(x,y){return dot((x&21)<<1|(x&42)>>1,y)}
const effect=q=>all.filter(x=>q.basis.slice(0,q.rank).every((b,i)=>pair(x^q.shift,b)===(q.mu>>i&1)));
function breakdown(q){
  let r=0;
  const rows=[];
  for(let i=0;i<q.depth;i++){
    const h=9-i,side=q.side[i],digit=q.digit[i],actor=q.letter[i];
    const step=G[h][r+side],skip=side?BigInt(inside(r))*G[h][r]:0n;
    const delta=1n+skip+BigInt(digit)*step;
    const before=q.rest[i],after=q.rest[i+1]||0n;
    ensure(digit<(side?outside(r):inside(r))&&delta+after===before&&after<step,'Incorrect subdivision');
    rows.push({r,h,side,digit,actor,step,skip,delta,before,after});
    r+=side;
  }
  ensure(r===q.rank,'Incorrect span');
  return rows;
}
function match(x,y){
  if(!x||!y)return x===y;
  return x.code===BigInt(y.code)&&['actor','depth','rank','mu','shift'].every(k=>x[k]===y[k])&&
    ['basis','side','digit','letter'].every(k=>arrayEq(x[k],y[k]))&&arrayEq(x.rest,y.rest.map(BigInt));
}
function verify(){
  let live=0,refused=0;
  for(const op of ['push','pop'])for(const row of data[op]){
    row.inputs.forEach(({code,actor,undo},i)=>{
      const x=run(BigInt(code),actor,+undo);
      ensure(match(x,row.outputs[i]),'Saved result disagrees with gate evaluation');
      if(x){breakdown(x);live++}else refused++;
    });
  }
  data.names.forEach(([,word],i)=>{
    let c=0n;
    for(const a of word)c=push(c,a).code;
    ensure(c===BigInt(data.pop[0].inputs[i].code),'Final code mismatch');
    for(let k=word.length-1;k>=0;k--){
      const x=pop(c);
      ensure(x.actor===word[k]&&x.code===BigInt(data.push[k].inputs[i].code),'Lost order or prefix');
      c=x.code;
    }
    ensure(c===0n,'Root mismatch');
  });
  return {live,refused};
}

function show(id,msg,warn=false){
  $(id).classList.toggle('warn',warn);write(id,msg);
}
function download(i){
  const copy={name:data.names[i][0],word:data.names[i][1]};
  for(const op of ['push','pop'])copy[op]=data[op].map(row=>({input:row.inputs[i],output:row.outputs[i]}));
  const url=URL.createObjectURL(new Blob([JSON.stringify(copy,null,2)],{type:'application/json'}));
  const a=document.createElement('a');a.href=url;a.download='joint-'+(i+1)+'.json';a.click();
  setTimeout(()=>URL.revokeObjectURL(url),1000);
}
function receipt(){
  const i=+$('receipt').value;
  $('history').innerHTML=data.push.map((p,k)=>{
    const x=p.outputs[i],y=data.pop[9-k].outputs[i];
    return tableRow([k+1,x.actor,number(BigInt(p.inputs[i].code)),number(BigInt(x.code)),
                     y.actor,number(BigInt(y.code))]);
  }).join('');
}
function compare(){
  const t=+$('twins').value;
  const ids=['Commuting A','Commuting B'].map(label=>data.names.findIndex(([name])=>name===label));
  const lanes=ids.map(i=>{
    const code=BigInt(data.push[t-1].outputs[i].code),x=pop(code);
    return {code,x,i};
  });
  const [a,b]=lanes.map(v=>v.x);
  const starts=effect(a);
  ensure(a.shift===b.shift&&arrayEq(starts,effect(b))&&lanes[0].code!==lanes[1].code,'Commuting witness failed');
  write('common','Both have '+starts.length+' surviving starts and displacement '+a.shift+'.');
  $('comparison').innerHTML=lanes.map(({code,x,i})=>
    '<div class="callout"><div class="tag">'+data.names[i][0]+'</div>'+
    '<p class="gap mono">'+x.letter.slice(0,t).join(' · ')+'</p>'+
    '<div class="pair"><span>Code</span><strong>'+number(code)+'</strong></div>'+
    '<div class="pair"><span>Actor returned</span><strong>'+x.actor+'</strong></div>'+
    '<div class="pair"><span>Prior code</span><strong>'+number(x.code)+'</strong></div>'+
    '<button class="gap" data-lane="'+i+'">Load '+data.names[i][0]+'</button></div>'
  ).join('');
}
function options(){
  for(const id of ['preset','receipt']){
    data.names.forEach(([name],i)=>$(id).add(new Option(name,i)));
  }
  receipt();on('receipt',receipt,'change');on('save',()=>download(+$('receipt').value));
  write('digest',net.sha);
  const {and,xor,bytes}=net.stats;
  write('sourceSize',number(bytes)+' bytes');
  write('perGate',number(and+xor));
  write('roundGates',number(20*(and+xor)));
  write('perAnd',number(and));
  write('padding',number(LIMIT-END));
  $('growth').innerHTML=G.map((v,h)=>tableRow([h,number(v[0]-(h?G[h-1][0]:0n)),number(v[0]),
      (v[0]-1n===0n?0:(v[0]-1n).toString(2).length)],h===10?'active':'')).join('');
  for(const fig of document.querySelectorAll('figure')){
    fig.tabIndex=0;fig.setAttribute('role','button');
    fig.setAttribute('aria-label','Enlarge '+fig.querySelector('title').textContent);
    const open=()=>{$('zoom').innerHTML=fig.innerHTML;$('large').showModal()};
    fig.addEventListener('click',open);
    fig.addEventListener('keydown',e=>{if(['Enter',' '].includes(e.key)){e.preventDefault();open()}});
  }
  on('close',()=>$('large').close());
}
let z=0n,active,mode='pop',preview,trail=[],cursor=0;
function stepAt(i){
  cursor=i;
  const row=trail[i];
  $('path').innerHTML=trail.map((u,k)=>button('data-i="'+k+'" aria-label="Call '+(k+1)+', actor '+u.actor+'"','<small>'+ (k+1) +'</small>'+u.actor,k===i)).join('');
  $('trace').innerHTML=trail.map((v,k)=>tableRow([k+1,number(v.before),v.side?'Out':'In',v.digit,v.actor,number(v.after)],k===i?'active':'')).join('');
  write('stepName','Call '+(i+1)+' / '+(row.side?'Outside':'Inside'));
  write('transition',row.r+' → '+(row.r+row.side));
  write('skip',number(row.skip));write('stride',number(row.step));write('digit',row.digit);write('delta',number(row.delta));
  write('formula',number(row.before)+' − '+number(row.delta)+' = '+number(row.after));
  write('why',row.side?'Outside actor. Pass every inside subtree first, then skip the earlier outside actors.':'Inside actor. Skip only the earlier actors in the same span.');
  write('prefix','Restore '+i+' calls');
  $('prev').disabled=!i;$('nextBit').disabled=i===trail.length-1;
}
function modeAt(op){
  mode=op;
  const forward=op==='push';
  for(const dir of ['push','pop'])$(dir).setAttribute('aria-pressed',dir===mode);
  $('actor').disabled=!forward;
  if(forward)preview=push(z,$('actor').valueAsNumber);
  else preview=pop(z);
  $('commit').disabled=!preview;
  write('commit',forward?'Apply push':'Apply pop');
  write('actorTitle',forward?'Supplied actor':'Recovered actor');
  write('call',preview?preview.actor:'—');
  write('next',preview?number(preview.code):'—');
  write('difference',preview?(forward?'+ ':'− ')+number(forward?preview.code-z:z-preview.code):'—');
  if(preview)show('status',forward?'Push accepted. Apply it to store the new code.':'Pop accepted. The actor input is zero.');
  else if(!forward)show('status','The empty word has no actor to remove.',true);
  else show('status',active.depth===10?'Ten calls are already stored. Pop first.':'Choose an effective actor between 1 and 63.',true);
}
function display(c,op,msg){
  const q=view(c);
  if(!q){show('note','Code refused. The register is unchanged.',true);$('address').value=z;return}
  z=c;active=q;
  const bits=z.toString(2).padStart(56,'0').match(/.{4}/g);
  $('digits').innerHTML=bits.map(s=>'<div><div>'+[...s].map(x=>'<i class="'+(+x?'set':'')+'"></i>').join('')+'</div><small>'+s+'</small></div>').join('');
  $('address').value=z;
  write('value',number(z));write('duration',q.depth+' / 10');write('rank',q.rank+' / 6');
  write('decoded',q.letter.slice(0,q.depth).join(' · ')||'Empty word');
  write('shift',q.shift);
  const starts=effect(q);
  write('starts',starts.length+' / 63');
  write('maps',starts.map(x=>x+'→'+(x^q.shift)).join('  '));
  const choices=q.depth===10?[]:all.filter(a=>starts.some(x=>pair(x^q.shift,a)));
  write('allowed',choices.length+' / 63');
  $('choose').innerHTML=choices.map(a=>button('data-a="'+a+'"',a)).join('')||'<p>Pop once to open another slot.</p>';
  $('frame').innerHTML=q.basis.map((a,k)=>'<div class="'+(k<q.rank?'live':'')+'"><small>E'+k+'</small><b>'+a+'</b><span>'+(k<q.rank?(q.mu>>k)&1:'–')+'</span></div>').join('');
  const lane=+$('preset').value;
  $('times').innerHTML=Array.from({length:11},(_,i)=>button('data-t="'+i+'"',i,z===(i?BigInt(data.push[i-1].outputs[lane].code):0n))).join('');
  $('all').disabled=!q.depth;
  trail=breakdown(q);
  $('emptyRoute').hidden=!!trail.length;
  $('detail').hidden=!trail.length;
  if(trail.length)stepAt(trail.length-1);
  show('note',msg);modeAt(op);
}
function load(t){
  const lane=+$('preset').value;
  $('actor').value=data.names[lane][1][Math.min(t,9)];
  display(t?BigInt(data.push[t-1].outputs[lane].code):0n,t?'pop':'push','Loaded the saved code at depth '+t+'. The circuit reads the duration from the code.');
}
function controls(){
  for(let t=2;t<=10;t++)$('twins').add(new Option(t,t));
  compare();on('twins',compare,'change');
  on('comparison',e=>{
    const b=e.target.closest('[data-lane]');
    if(b){$('preset').value=b.dataset.lane;load(+$('twins').value);$('preset').focus()}
  });
  on('preset',()=>load(10),'change');
  on('times',e=>{const b=e.target.closest('[data-t]');if(b)load(+b.dataset.t)});
  on('choose',e=>{const b=e.target.closest('[data-a]');if(b){$('actor').value=b.dataset.a;modeAt('push')}});
  on('set',()=>{
    const s=$('address').value.trim();
    if(!/^[0-9]{1,17}$/.test(s)){show('note','Enter up to 17 decimal digits.',true);return}
    display(BigInt(s),BigInt(s)?'pop':'push','Loaded from a single decimal code.');
  });
  on('address',e=>{if(e.key==='Enter')$('set').click()},'keydown');
  on('actor',()=>{if(mode==='push')modeAt(mode)},'input');
  on('reject',()=>display(END,'pop','Accepted padding'));
  on('low',()=>display(0n,'push','The root has code zero.'));
  on('high',()=>display(END-1n,'pop','Loaded the highest occupied code.'));
  on('pop',()=>modeAt('pop'));on('push',()=>modeAt('push'));
  on('all',()=>{
    const word=[];
    let c=z;
    while(c){const v=pop(c);ensure(v&&v.code<c,'Undo failed');word.unshift(v.actor);c=v.code}
    $('actor').value=word[0];
    display(c,'push','Recovered sequence · '+word.join(' · '));
  });
  on('commit',()=>{
    if(!preview)return;
    const a=preview.actor;
    if(mode==='pop')$('actor').value=a;
    display(preview.code,mode,mode==='pop'?'Recovered actor '+a+'. Reuse that value with Push.':'Applied actor '+a+'.');
  });
  on('prev',()=>stepAt(cursor-1));on('nextBit',()=>stepAt(cursor+1));
  on('path',e=>{
    const b=e.target.closest('[data-i]');
    if(b){const i=+b.dataset.i;stepAt(i);$('path').children[i].focus({preventScroll:true})}
  });
  on('prefix',()=>{
    let c=z;
    for(let k=active.depth;k>cursor;k--)c=pop(c).code;
    ensure(c===z-trail[cursor].before,'Wrong prefix');
    $('actor').value=trail[cursor].actor;
    display(c,'push','Restored this prefix by repeated pop. Push can replay its next actor.');
  });
  load(10);
}
function boot(){
  options();
  try{
    unpackNet(net);
    const check=verify();
    controls();
    for(const id of ['liveBox','routeBox'])$(id).inert=false;
    show('boot',check.live+' legal operations and '+check.refused+' refusals agree with native receipts. All controls run offline.');
    return true;
  }catch(e){
    console.error(e);
    show('boot','Gate verification failed. Native receipts remain below. '+e.message,true);
    return false;
  }
}
const ready=boot();
