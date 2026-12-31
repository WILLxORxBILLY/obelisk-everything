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


const data=JSON.parse($('payload').textContent);
const {nets,growth,receipts}=data;
for(const net of Object.values(nets))unpackNet(net);
const LIMIT=1n<<69n;
function run(name,pins){
  const {first,length,gates,taps,inputs}=nets[name],wires=new Uint8Array(length);
  wires[1]=1;
  for(const [field,col] of Object.entries(inputs)){
    let v=BigInt(pins[field]);
    if(v<0n||v>=1n<<BigInt(col.length))return null;
    for(const i of col){wires[i]=Number(v&1n);v>>=1n}
  }
  for(let k=first;k<length;k++){
    const x=gates[k*2],a=wires[x>>>1],b=wires[gates[k*2+1]];
    wires[k]=(x&1)?a&b:a^b;
  }
  if(!wires[taps.valid[0]])return null;
  const result={};
  for(const [key,col] of Object.entries(taps)){
    if(key==='valid')continue;
    let x=0n;
    for(let j=col.length-1;j>=0;j--)x=2n*x+BigInt(wires[col[j]]);
    result[key]=x;
  }
  return result;
}
const load=(mode,start,actor)=>run('Load',{mode,start,actor})?.out??null,
  join=(mode,left,right)=>run('Join',{mode,left,right})?.out??null,
  split=(mode,code)=>run('Split',{mode,code}),openPacket=(mode,code)=>run('Open',{mode,code});
const all=Array.from({length:63},(_,i)=>i+1);
function hit(x,y){
  let v=((x&21)<<1|(x&42)>>1)&y;
  v^=v>>4;v^=v>>2;return (v^(v>>1))&1;
}
const feasible=word=>all.filter(x=>word.reduce((y,a)=>hit(y,a)?y^a:0,x)!==0);
const cat=growth.map(r=>r[1]);
const base=[0];for(const t of cat)base.push(base.at(-1)+t);
// Build a specimen from user choices. The reverse never reads it.
function branch(n,k){
  for(let i=1;i<n;i++){
    const radix=cat[n-i],size=cat[i]*radix;
    if(k<size)return [i,Math.floor(k/radix),k%radix];
    k-=size;
  }
  throw Error('No tree at this ordinal.');
}
function balanced(n){
  if(n<2)return 0;
  const i=Math.floor(n/2);
  let k=0;for(let j=1;j<i;j++)k+=cat[j]*cat[n-j];
  return k+balanced(i)*cat[n-i]+balanced(n-i);
}
function make(m,word,x,k){
  const n=word.length;
  ensure(Number.isInteger(k)&&k>=0&&k<cat[n],'Choose an ordinal in the indicated range.');
  if(m)ensure(Number.isInteger(x)&&x>0&&x<64,'Choose an actual start between 1 and 63.');
  let y=x;
  const bank=word.map((a,i)=>{
    const z=load(m,m?y:0,a);
    ensure(z!=null,'Load refused the actor at call '+(i+1)+'.');
    if(m)y^=a;
    return z;
  });
  function combine(start,size,rank){
    if(size===0)return load(m,m?x:0,0);
    if(size===1)return bank[start];
    const [i,l,r]=branch(size,rank);
    const a=combine(start,i,l),b=combine(start+i,size-i,r);
    const v=join(m,a,b);
    ensure(v!=null,'Join refused the block from call '+(start+1)+' to '+(start+size)+'. No start satisfies its hits.');
    return v;
  }
  const v=combine(0,n,k);
  ensure(v!==null&&Number(v>>56n)===base[n]+k,'Unexpected shape rank.');
  return v;
}
function inspect(m,code){
  const raw=openPacket(m,code);
  ensure(raw,'Open refused the packet. Check the mode, start, shape and unused digits.');
  const n=Number(raw.length),tag=Number(code>>56n);
  const word=Array.from({length:n},(_,i)=>Number((raw.word>>BigInt(6*i))&63n));
  const out={mode:m,code,n,tag,word,start:Number(raw.start),end:Number(raw.end)};
  const part=split(m,code);
  if(n<=1){
    ensure(!part,'Leaf or load unexpectedly split.');
    out.path=n?String(word[0]):'∅';
    return out;
  }
  ensure(part,'Expected a valid split.');
  ensure(join(m,part.left,part.right)===code,'Split did not rejoin.');
  const l=inspect(m,part.left),r=inspect(m,part.right);
  ensure(arrayEq(l.word.concat(r.word),word),'Changed chronological word.');
  ensure(!m||(l.start===out.start&&l.end===r.start&&r.end===out.end),'Incompatible profile endpoints.');
  return {...out,l,r,path:'('+l.path+' '+r.path+')'};
}
let mode=1,last=null;
const examples=[
 ['10 calls · balanced',[38,38,38,38,38,47,44,52,43,63],1,balanced(10)],
 ['10 calls · first shape',[47,62,62,62,57,44,39,58,49,45],1,0],
 ['10 calls · last shape',[1,1,1,1,1,1,1,1,1,1],2,4861],
 ['Three calls · (AA)A',[1,1,1],2,1],
 ['Three calls · A(AA)',[1,1,1],2,0],
 ['Five calls · two subtrees',[1,4,16,1,4],42,balanced(5)],
 ['One call · 32 possible starts',[1],2,0],
 ['No calls · empty load',[],2,0]
];

function draw(t){
  if(!t.n)return '<p class="note">Empty load. No operands exist.</p>';
  function height(t){return t.l?1+Math.max(height(t.l),height(t.r)):0}
  const d=height(t),W=740,H=70+38*d,total=t.n;
  let lines='',nodes='',i=0;
  function layout(t,depth,col){
    const y=30+38*depth;
    if(!t.l){
      const x=(i++ + .5)*W/total;
      nodes+=`<circle cx="${x}" cy="${y}" r="19" fill="${col}"/><text x="${x}" y="${y+6}" text-anchor="middle" fill="white" font-size="17" font-weight="700">${t.word[0]}</text>`;
      return [x,y];
    }
    const a=depth?col:'#006253',b=depth?col:'#a33b13';
    const [lx,ly]=layout(t.l,depth+1,a),[rx,ry]=layout(t.r,depth+1,b);
    const x=(lx+rx)/2;
    for(const [cx,cy,c] of [[lx,ly,a],[rx,ry,b]])lines+=`<path d="M${x} ${y}L${cx} ${cy}" fill="none" stroke="${c}" stroke-width="2.7"/>`;
    nodes+=`<circle cx="${x}" cy="${y}" r="${depth?7:10}" fill="${col}"/>`;
    return [x,y];
  }
  layout(t,0,'#142f35');
  return `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ${W} ${H}" role="img" aria-label="Tree ${t.path}">${lines}${nodes}</svg>`;
}
function contract(){
  for(const [k,v] of [['word',0],['pointed',1]])$(k).setAttribute('aria-pressed',mode===v);
  $('start').disabled=!mode;
  write('contract',mode?'The first output must match the second start. Each leaf receives its own actual input.':'The gates recompute one canonical witness for each word. That value supplies no physical starting port.');
}
function msg(s,bad=false){write('feedback',s);write('joinFeedback','');$('feedback').classList.toggle('warn',bad)}
function safe(fn){try{fn()}catch(e){msg(e.message,true)}}
function wordInput(){
  const v=$('actors').value.trim();
  if(!v)return [];
  const a=v.split(/[ ,]+/);
  ensure(a.length<=10&&a.every(x=>/^\d+$/.test(x)&&Number(x)>=1&&Number(x)<=63),'Enter up to ten actor numbers, each from 1 to 63.');
  return a.map(Number);
}
function limits(w,ord){
  const n=w.length,max=cat[n]-1;
  for(const k of ['shape','ordinal']){$(k).max=max;$(k).value=ord}
  write('countShapes',n?number(cat[n])+(max?' shapes':' shape')+' · 0 through '+number(max):'Empty load');
  const total=feasible(w).length;write('survivors',total+(total===1?' possible start':' possible starts'));
}
function refresh(t,why){
  last=t;mode=t.mode;contract();
  const {word,n,code,tag,l,r}=t;
  const choice=examples.findIndex(([,w,x,k])=>arrayEq(w,word)&&tag===base[n]+k&&(!mode||x===t.start));
  $('preset').value=String(choice);
  $('actors').value=word.join(' ');$('start').value=mode?t.start:'';
  limits(word,tag-base[n]);
  write('address',number(code));
  const bits=code.toString(2).padStart(69,'0');
  $('rails').setAttribute('aria-label',bits);
  $('rails').innerHTML=[...bits].map((b,i)=>`<i class="${i<13?'shape':i<63?'hit':'initial'} ${b==='1'?'':'off'}"></i>`).join('');
  write('modeRead',mode?'Word + tree + start':'Word + tree');
  write('tagRead',number(tag));
  write('lenRead',n);
  write('sourceRead',mode?'Actual start → end':'Internal witness');
  write('profileRead',mode?t.start+' → '+t.end:n?Number(code&63n)+' · internal only':'No witness');
  write('cutRead',l?l.n+' + '+r.n:'Unavailable');
  write('path',t.path);$('raw').value=String(code);
  $('tree').innerHTML=draw(t);$('parts').hidden=!l;
  if(l)for(const [key,child] of [['left',l],['right',r]]){
    write(key+'Code',number(child.code));$(key+'In').value=String(child.code);
    write(key+'Text',child.path+' · '+(mode?child.start+' → '+child.end:'word only'));
  }
  if(!l){$('leftIn').value=String(code);$('rightIn').value=''}
  let y=Number(code&63n);
  $('steps').innerHTML=word.map((a,i)=>{
    const prior=y;y^=a;
    const digit=Number((code>>BigInt(6+5*i))&31n);
    return tableRow([i+1,a,prior,y,digit],l&&l.n===i?'active':'');
  }).join('');
  write('flowNote',n?(mode?'Before and after are actual supplied-path profiles.':'The path here uses a computed witness. Open exports no physical profile in this mode.')+(l?' The highlighted row begins the right subtree.':''):'No calls.');
  msg(why+(l?' Split recovered both operands. Rejoining them returned this packet exactly.':' Split refused because there is no internal node.'));
}
function build(){
  const w=wordInput(),k=Number($('ordinal').value);
  refresh(inspect(mode,make(mode,w,Number($('start').value),k)),'Built the selected tree.');
}
function preset(i){
  const [,w,x,k]=examples[i];$('preset').value=i;
  $('start').value=x;$('actors').value=w.join(' ');limits(w,k);build();
}
function packet(id){
  const s=$(id).value.trim().replaceAll(',','');
  ensure(/^\d{1,21}$/.test(s)&&BigInt(s)<LIMIT,'Enter an unsigned 69-bit decimal packet.');
  return BigInt(s);
}
function doJoin(){
  const a=packet('leftIn'),b=packet('rightIn'),z=join(mode,a,b);
  ensure(z!==null,'Join refused. Check both packets, the ten-call limit and '+(mode?'equality of actual endpoints.':'joint feasibility of the word.'));
  const t=inspect(mode,z);
  ensure(t.l.code===a&&t.r.code===b,'Restored operands differ.');
  refresh(t,'Join accepted the two typed operands.');
}
function tryLeaves(bad){
  let a=load(mode,mode?2:0,1),b=load(mode,mode?(bad?2:3):0,1);
  if(bad&&!mode){a=join(0,a,load(0,0,4));b=load(0,0,5)}
  $('leftIn').value=a;$('rightIn').value=b;doJoin();
}
function download(name,d){
  const link=document.createElement('a');
  const blob=new Blob([JSON.stringify(d,(_,x)=>typeof x==='bigint'?String(x):x,2)],{type:'application/json'});
  link.href=URL.createObjectURL(blob);link.download=name;link.click();
  setTimeout(()=>URL.revokeObjectURL(link.href),2000);
}

function setup(){
  $('preset').innerHTML='<option disabled value="-1">Current custom record</option>'+examples.map(([name],i)=>`<option value="${i}">${name}</option>`).join('');
  for(const [id,m] of [['word',0],['pointed',1]])on(id,()=>safe(()=>{
    if(mode===m)return;
    if(m){
      $('startChoices').innerHTML=feasible(last.word).map(x=>'<option>'+x+'</option>').join('');
      $('install').showModal();return;
    }
    mode=0;contract();$('start').value='';
    $('actors').value=last.word.join(' ');limits(last.word,last.tag-base[last.n]);build();
  }));
  on('cancelStart',()=>$('install').close());
  on('confirmStart',()=>safe(()=>{
    $('install').close();
    mode=1;contract();$('start').value=$('startChoices').value;
    $('actors').value=last.word.join(' ');limits(last.word,last.tag-base[last.n]);build();
    msg('Installed the selected fresh input. The previous word-only packet carried no actual start.');
  }));
  on('actors',()=>safe(()=>{const w=wordInput();limits(w,balanced(w.length))}),'input');
  on('shape',()=>{$('ordinal').value=$('shape').value;safe(build)},'input');
  on('ordinal',()=>safe(build),'change');
  on('preset',()=>safe(()=>preset(Number($('preset').value))),'change');
  on('make',()=>safe(build));
  on('clear',()=>safe(()=>preset(7)));
  on('balance',()=>safe(()=>{const w=wordInput();limits(w,balanced(w.length));build()}));
  on('split',()=>safe(()=>refresh(inspect(mode,packet('raw')),'Read the typed packet.')));
  on('padding',()=>{$('raw').value=String(LIMIT-1n);$('split').click()});
  on('join',()=>{safe(doJoin);write('joinFeedback',$('feedback').textContent)})
  on('match',()=>{safe(()=>tryLeaves(false));write('joinFeedback',$('feedback').textContent)})
  on('reject',()=>{safe(()=>tryLeaves(true));write('joinFeedback',$('feedback').textContent)})
  for(const [k,child] of [['left','l'],['right','r']])on(k+'Take',()=>safe(()=>refresh(inspect(mode,last[child].code),'Read the '+k+' child.')));
  on('save',()=>download('obelisk-tree.json',last));
  preset(0);
}
// On Origin 21's plane K has zero diagonal and off-diagonal 3.
// Use the tree obtained through actual splits to calculate the two columns.
function plane(t,u){
  let h=[3,0,3];
  function visit(b){
    if(b.l){visit(b.l);visit(b.r)}
    const a=(b.l?b.end:b.word[0])-1,c=b.l?u*u*(u-1):u;
    h=h.map((v,i)=>v+(i===a?0:3*c*h[a]));
  }
  visit(t);
  return h;
}
function peel(h){
  const types=[];
  while(Math.min(...h)>0){
    const v=Math.min(...h),c=v%2?3:18;
    ensure(h.filter(x=>x===v).length===1&&types.length<6,'Invalid pivot');
    h=h.map(x=>x===v?v:x-3*c*v);
    types.push(v%2?'L':'J');
  }
  ensure(arrayEq(h,[3,0,3]),'Could not restore the plane start');
  return types;
}
function collisions(){
  let side=1,junction='q',show=false;
  function aa(k){
    side=k;
    $('aaL').setAttribute('aria-pressed',k===1);$('aaR').setAttribute('aria-pressed',k===0);
    const t=inspect(1,make(1,[1,1,1],2,k)),h=plane(t,3);
    write('aCut',t.l.n+' + '+t.r.n);write('aPacket',number(t.code));
    write('t1',plane(t,1).join(' · '));write('t3',h.join(' · '));
    write('peeled',peel(h).join(' '));
  }
  function ports(){
    for(const id of ['q','s'])$(id).setAttribute('aria-pressed',id===junction);
    $('reveal').setAttribute('aria-pressed',show);write('reveal',show?'Hide junction':'Expose junction');
    write('lines','p→'+junction+'  /  '+junction+'→r');
    write('reading','p→r'+(show?'  +  '+junction:''));
    write('actual',junction==='q'?'Yes':'No');
    write('forced',show?(junction==='q'?'Yes':'No'):'Undetermined');
  }
  on('aaL',()=>aa(1));on('aaR',()=>aa(0));
  on('sendAA',()=>{mode=1;contract();preset(side?3:4);$('register').scrollIntoView()});
  for(const id of ['q','s'])on(id,()=>{junction=id;ports()});
  on('reveal',()=>{show=!show;ports()});
  aa(1);ports();
}
function costs(){
  $('lengthBtns').innerHTML=growth.map(([i])=>button('id="depth'+i+'"',i)).join('');
  $('allCounts').innerHTML=growth.map(([n,c,u,p,a,b])=>tableRow([n,c,number(BigInt(u)),a,number(BigInt(p)),b])).join('');
  function show(n){
    const [,c,u,p,a,b]=growth[n];
    write('cats',n?number(c):'Empty');
    write('u',number(BigInt(u))+' · '+a+' bits');
    write('p',number(BigInt(p))+' · '+b+' bits');
    for(let j=0;j<=10;j++){
      $('depth'+j).setAttribute('aria-pressed',j===n);
      $('allCounts').children[j].classList.toggle('active',j===n);
    }
  }
  for(let j=0;j<=10;j++)on('depth'+j,()=>show(j));
  $('costRows').innerHTML=Object.entries(nets).map(([key,{stats:s}])=>tableRow([key,...[s.pins,s.outputs,s.peak,s.and,s.xor,s.bytes].map(number)])).join('');
  show(10);
}
const turns='x5x538x358y5x853y835y5y';
function trace(x,y,z,seq){
  const line=[z];
  for(const c of seq){
    const a=c==='x'?x:c==='y'?y:Number(c);
    if(hit(z,a))z^=a;
    line.push(z);
  }
  return line;
}
function toggle(){
  let settings={x:1,y:1,z:0,reverse:0};
  function show(){
    const i=Number($('turn').value),{x,y,z,reverse}=settings;
    const seq=reverse?[...turns].reverse().join(''):turns;
    const line=trace(1+x,1+y,1+z,seq);
    const set=new Set();
    for(let a=1;a<3;a++)for(let b=1;b<3;b++)for(let c=1;c<3;c++)set.add(trace(a,b,c,seq)[i]);
    write('issued',i?seq[i-1]+(seq[i-1] in settings?' = '+(1+settings[seq[i-1]]):''):'No turn yet');
    write('recipient',line[i]);write('peak',set.size+' · '+[...set].sort((a,b)=>a-b).join(', '));
    write('final',line.at(-1)-1);
    write('turnLabel','Turn '+i+' of '+seq.length);
    write('letters',seq.slice(0,i)+' | '+seq.slice(i));
    for(const k of ['x','y','z','reverse']){
      $(k).setAttribute('aria-pressed',settings[k]===1);
      write(k,k==='reverse'?(reverse?'Reverse order':'Forward order'):(k==='z'?'Target':k.toUpperCase())+' = '+settings[k]);
    }
  }
  for(const k in settings)on(k,()=>{settings[k]^=1;show()});
  on('turn',show,'input');show();
}
function audit(){
  let ok=0,bad=0;
  for(const q of receipts){
    ensure(q.inputs.length===q.outputs.length,'Missing outputs');
    q.inputs.forEach((p,i)=>{
      const y=run(q.op,p),v=q.outputs[i];
      ensure(y?!!v&&Object.keys(y).length===Object.keys(v).length&&Object.keys(y).every(k=>y[k]===BigInt(v[k])):v===null,'Native mismatch '+q.op+' lane '+i);
      if(y)ok++;else bad++;
    });
  }
  ensure(ok&&bad,'Missing receipts');
  write('boot',number(ok)+' successful operations and '+number(bad)+' refusals agree with native execution. All controls run offline.');
  $('batch').innerHTML=receipts.map((q,i)=>`<option value="${i}">Batch ${i+1} · ${q.op} · ${q.inputs.length} lanes</option>`).join('');
  $('hashes').innerHTML=Object.entries(nets).map(([key,v])=>`<p class="gap">${key}.obl SHA-256<br><code>${v.sha}</code></p>`).join('');
  function display(){
    const q=receipts[Number($('batch').value)];
    const fmt=x=>x?Object.entries(x).filter(([k])=>k!=='mode').map(([k,v])=>k+' '+number(BigInt(v))).join(' · '):'Refused';
    write('summary',q.op+' · '+q.outputs.filter(Boolean).length+' accepted · '+q.outputs.filter(x=>!x).length+' refused. Read a successful '+(['Open','Split'].includes(q.op)?'input':'output')+' packet in the register above.');
    $('receiptRows').innerHTML=q.inputs.map((p,i)=>tableRow([i+1,p.mode==='1'?'With start':'Word',fmt(p),fmt(q.outputs[i]),'Match',
      q.outputs[i]?'<button data-lane="'+i+'">Read packet ↑</button>':'—'])).join('');
  }
  on('receiptRows',e=>{
    const btn=e.target.closest('button[data-lane]');
    if(!btn)return;
    const row=receipts[Number($('batch').value)],i=Number(btn.dataset.lane);
    // Join and Load produce the packet. Split and Open consume it.
    const code=BigInt(row.inputs[i].code??row.outputs[i].out);
    refresh(inspect(Number(row.inputs[i].mode),code),'Read native '+row.op+' packet from lane '+(i+1)+'.');
    $('register').scrollIntoView();
  });
  on('batch',display,'change');on('export',()=>download('native-batch.json',receipts[Number($('batch').value)]));
  display();
}
function plates(){
  for(const f of document.querySelectorAll('.plate')){
    f.tabIndex=0;f.setAttribute('role','button');f.setAttribute('aria-label','Enlarge '+f.querySelector('title').textContent);
    f.onclick=()=>{$('zoom').innerHTML=f.innerHTML;$('large').showModal()};
    f.onkeydown=e=>{if(e.key==='Enter'||e.key===' '){e.preventDefault();f.click()}};
  }
  on('close',()=>$('large').close());
}
try{audit();setup();collisions();costs();toggle();plates()}
catch(e){write('boot','Replay stopped. '+e.message);$('boot').classList.add('warn');throw e}
