const el=n=>document.getElementById(n), value=n=>Number(el(n).value),
  choices=(values,f=String)=>values.map(v=>`<option value="${v}">${f(v)}</option>`).join(''),
  fmt=n=>n.toLocaleString('en-US'), metrics=(...pairs)=>'<div class="metrics">'+pairs.map(([k,v,c=''])=>`<div class="${c}"><small>${k}</small><b>${v}</b></div>`).join('')+'</div>';
const modes={live:"Real recipient",bypass:"Bypass",wrong:"Swap 26 & 27",shadow:"Copy as tap"};
let wide=false;
const wideSites=[0x57,0x33,0xab,0x86,0x80,0xf2,3,0x04];
function site(i,bit){
  if(wide&&i>=1&&i<=8)return wideSites[i-1];
  return i===0?0:i<=8?1<<(i-1):i===26?1+2*bit:i===27?1:37*i&255;
}
function scan(h,a,b,mode="live"){
  const w=mode==="wrong"&&(h===26||h===27)?53-h:h;
  const r=site(w,b),pulse=(mode!=="bypass"&&q(a)&&w)?a:0;
  const v=turn(pulse,r),delta=v^r,physical=mode==='shadow'?r:v;
  const z=code(w,delta>>4);
  const k=openReceipt(z).i,reply=site(k,b)>>1&1;
  return {h,w,r,physical,v,delta,z,k,reply,next:k^reply,changed:physical===r?0:w};
}
function run(h,a,b,m='live',issue=true){
  const p=scan(h,a,b,m),s=issue?scan(p.next,a,b):null;
  return {h,a,b,m,issue,p,s};
}
const label=n=>n||"Off";
let live;
function render(){
  live=run(value('site'),value('actor'),value('bit'),el('wiring').value,el('issue').checked);
  const {p,s,a,b,h,m}=live;
  const name=Object.keys(samples).find(matches);
  for(const n of el('fixtures').querySelectorAll('button'))n.className=n.textContent===name?'matched':'';
  el('install').textContent=(name?'Native example '+name+' · ':'Exploratory inputs · ')+(wide?'Wide loads sites 1–8 as profiles. Their eight basis ports are separate. Sites 9–63 keep their installed names.':'Sites 1–8 provide the basis. All 63 sites are named. Select Wide for independently loaded first sites.');
  el('path').innerHTML=metrics(['Request',label(h)],['Actual change',p.changed||'None','warm'],['Tap code',p.z,'blue'],['Site read',label(p.k)],['Answer',p.k?p.reply:'–','mint'],['Ready site',label(p.next),'mint'],['Second change',!s?'Held':s.changed||'None','warm']);
  el('history').innerHTML=Object.entries(modes).map(([u,title])=>{
    const r=scan(h,a,b,u);
    return `<tr class="${u===m?'selected':''}">${[title,r.changed||'None','Initial bank',r.z,label(r.k),r.k?r.reply:'–',label(r.next)].map(v=>'<td>'+v+'</td>').join('')}</tr>`;
  }).join('');
  const hit=scan(h,a,b).k;
  el('verdict').textContent=hit?"The real recipient and the copy report identical codes. Only the real recipient changes the installed site. A trusted connection to that site is necessary.":!h?"Address zero issues no pulse.":!q(a)?"The actor fails q = 1. Every contact is suppressed.":"The actor misses the requested site. Try the default example for a positive contact.";
  cut(); pick(p.z); tapePanel();
}
function cut(){
  const t=value('cursor'),{p,s,m,a,h}=live;
  const notes=[
    `Request ${h} · actor ${hex(a)} · q = ${q(a)}. The hardware has loaded the site profiles independently of this address.`,
    `${modes[m]} · site ${label(p.w)}. ${m==='shadow'?'The substitute copy alone receives the pulse. ':m==='bypass'?'The pulse is suppressed. ':''}The monitored path sees ${hex(p.r)} → ${hex(p.v)}.`,
    `The tap sees Δ = ${hex(p.delta)}, so y = ${p.delta>>4}. The site has already been restored. Receipt ${p.z} decodes to ${label(p.k)}.`,
    p.k?`The restored recipient at ${p.k} returns ${p.reply}. The low-bit XOR prepares ${p.next}. That address can persist without a further contact.`:"No contact is reported. The recovered reference and response rails are zero.",
    s?`A separate issued scan targets ${label(s.w)}. ${s.changed?'The second recipient changes.':'No second recipient changes.'}`:"The schedule stops before the next scan. The same reference is available. No second measurement is taken.",
    s?`Both sites are restored. The second capture gives ${s.z}. The two records now occupy twenty separate bits.`:"With no second scan there is no second capture. A blank register here does not witness an issued silent scan.",
    "Reverse all issued gates, including the receipt writes. The retained input and bank agree with their initial values. An observer’s exported copy would survive separately."
  ];
  el('phase').textContent=`${t+1} / 7 · ${['Inputs','Observe first slot','Restore and capture','Prepare next address','Follow-up opportunity','Output boundary','Reversed'][t]}`;
  el('desc').textContent=notes[t];
  const shown=s&&t===4?s:p;
  el('snapshot').innerHTML=metrics(['Changed sites now',((t===1&&p.changed)||(t===4&&s&&s.changed))||'None'],['Viewed slot',label(shown.w)],['Value in place',hex(t===1||(t===4&&s)?shown.physical:shown.r)],['First record',t>=2&&t<6?p.z:0],['Next address',t>=3&&t<6?p.next:0],['Second record',s&&t===5?s.z:0]);
  el('back').disabled=t===0;el('forward').disabled=t===6;
}
const sampleMode={Wrong:'wrong',Shadow:'shadow',Bypass:'bypass'};
function loadSample(name){
  const [h,a]=samples[name];
  wide=name==='Wide';el('site').value=h;el('actor').value=a;
  el('bit').value=name==='Twin0'?0:1;
  el('wiring').value=sampleMode[name]||'live';
  el('issue').checked=name!=='Unissued';el('cursor').value='3';
  render();
}
function matches(name){
  const {h,a,b,m,issue}=live;
  return (name==='Wide')===wide && h===samples[name][0]&&a===samples[name][1]&&b===+(name!=='Twin0')&&m===(sampleMode[name]||'live')&&issue===(name!=='Unissued');
}
function reset(bit){
  wide=false;
  for(const [id,v] of Object.entries({site:26,actor:83,bit,wiring:'live',cursor:3}))el(id).value=v;
  el('issue').checked=true;render();
}
function step(t){el('cursor').value=t;cut()}
el('site').innerHTML=choices(seq(64),i=>i||"0 · Off");
el('actor').innerHTML=choices([...actors,...seq(256).filter(i=>!q(i))],a=>hex(a)+" · ("+(a&15)+", "+(a>>4)+")"+(!q(a)?" · q = 0":""));
for(const k of ['site','actor','bit','wiring','issue'])el(k).onchange=()=>{el('cursor').value=k==='issue'?4:3;render()};
el('twin').onclick=()=>{el('bit').value=value('bit')^1;render()};
el('cursor').oninput=cut;
el('back').onclick=()=>step(value('cursor')-1);
el('forward').onclick=()=>step(value('cursor')+1);
el('undo').onclick=()=>step(6);
el('example').onclick=()=>reset(1);el('reset').onclick=()=>reset(0);
el('print').onclick=()=>window.print();
const grid=el('codeGrid'),nodes=[];
function drawCodes(){
  grid.innerHTML='<b>y</b>'+seq(64).map(j=>`<span>${j%4&&j!==63?'':j}</span>`).join("");
  for(const y of seq(16)){
    const label=document.createElement('span');label.textContent=y;grid.append(label);
    for(const m of seq(64)){
      const n=document.createElement('button'),z=y|(m<<4),{i,kind}=openReceipt(z);
      n.title=`${z} · ${i?"Site "+i:kind} · y ${y} · product ${m}`;
      n.setAttribute('aria-label',n.title);n.tabIndex=-1;n.onclick=()=>pick(z);
      n.onkeydown=e=>{
        const [dx,dy]=({ArrowUp:[0,-1],ArrowDown:[0,1],ArrowLeft:[-1,0],ArrowRight:[1,0]})[e.key]||[0,0];
        if(!dx&&!dy)return;
        e.preventDefault();const to=((m+dx+64)%64)*16+(y+dy+16)%16;
        pick(to);nodes[to].focus();
      };
      nodes[z]=n;grid.append(n);
    }
  }
}
let currentCode;
function pick(z){
  currentCode=z;
  const {i,y,m,kind}=openReceipt(z);
  el('bits').innerHTML=bin(z,10).split('').map((v,k)=>`<button aria-label="Toggle bit ${9-k}, now ${v}" data-bit="${9-k}">${v}</button>`).join("");
  for(const btn of el('bits').children)btn.onclick=()=>{const k=+btn.dataset.bit;pick(z^(1<<k));el('bits').children[9-k].focus()};
  el('decode').innerHTML=metrics(['Packed code',z],['Product · 6 bits',m,'blue'],['y · 4 bits',y,'mint'],['Decoded site',i||kind,'warm']);
  if(i){el('focus').value=i;el('weight').value=y}
  el('explain').textContent=i?`${m} · ${inv(y)} = ${i} in F₆₄. Eight choices of x give this y.`:z?"Exactly one field vanishes. This code cannot arise under the promise.":"Only zero is the idle code under the promise.";
  for(const [r,n] of nodes.entries()){
    const a=openReceipt(r);
    n.className=z===r?'gold':!r?'empty':!a.i?'absent':a.i===i?'same':'active';
    n.tabIndex=z===r?0:-1;
  }
}
el('focus').innerHTML=choices(sites);el('weight').innerHTML=choices(ys);
el('focus').onchange=el('weight').onchange=()=>pick(code(value('focus'),value('weight')));
el('record').onclick=()=>pick(live.p.z);el('idle').onclick=()=>pick(0);el('unused').onclick=()=>pick(16);
drawCodes();

let events=[];
const termText=terms=>terms.map(([i,y])=>`site ${i} (y = ${y})`).join(' + ')||'no net change';
function fill(terms,t){
  events=terms;el('limit').value=t;
  el('entries').innerHTML=events.map(([i,y],k)=>`<div class="row"><label>Site <select>${choices(sites)}</select></label><label>y <select>${choices(ys)}</select></label><button aria-label="Remove term ${k+1}">−</button></div>`).join('');
  for(const [k,node] of [...el('entries').children].entries()){
    for(const [c,n] of [...node.querySelectorAll('select')].entries()){
      n.value=events[k][c];n.onchange=()=>{events[k][c]=+n.value;solveView()}
    }
    node.querySelector('button').onclick=()=>fill(events.filter((v,j)=>j!==k),value('limit'));
  }
  el('add').disabled=events.length>=4;solveView();
}
function solveView(){
  const t=value('limit'),M=moments(events,2*t),r=decode(M);
  const truth=sites.map(i=>[i,sum(events.filter(([j])=>j===i).map(v=>v[1]))]).filter(a=>a[1]);
  el('syndrome').innerHTML=M.map((m,j)=>`<span>M<sub>${j}</sub><b>${m}</b></span>`).join('');
  el('coeff').textContent=r?`Locator coefficients from constant term upward · ${r.P.join(' · ')}`:'No valid locator with the requested support bound.';
  el('reconstruction').textContent=r?'Recovered '+termText(r.terms):'Rejected';
  el('momentNote').textContent=`The bank keeps ${6*2*t-2} coordinate bits, omitting two known zeros in M₀. ${truth.length>t?'The true support exceeds t. '+(r?'A different sparse input has identical measurements.':'The decoder detects inconsistency here.')+' Actual input after combining terms gives '+termText(truth)+'.':events.length>truth.length?'Same-site differences combine by XOR. All ordering and every cancelling pair disappear.':'The net support satisfies the bound. All '+2*t+' moments agree with the recovered terms.'}`;
}
el('limit').innerHTML=choices(seq(4,1));el('limit').onchange=solveView;
el('duo').onclick=()=>fill([[26,5],[27,5]],2);
el('cancel').onclick=()=>fill([[26,5],[26,5]],2);
el('overflow').onclick=()=>fill([[26,5],[27,6]],1);
el('add').onclick=()=>fill([...events,[events.length+1,3]],value('limit'));
el('duo').click();

function replay(tape,h,a,b){
  const state=new Uint8Array(ledger.width);
  for(let i=1;i<=8;i++)state[i]=1<<(i-1);
  for(const i of sites)state[8+i]=site(i,b);
  state[72]=a;state[73]=h;
  const boot=state.slice(),{p,s}=run(h,a,b);
  const {capture,respond,follow,undo}=ledger.cuts;
  let tapped=0;
  const receipts=i=>sum(seq(10).map(k=>state[i+k]<<k));
  for(let m=1;m<=undo;m++){
    const n=5*(m-1),t=tape[n]|tape[n+1]<<8,u=tape[n+2]|tape[n+3]<<8,kind=tape[n+4];
    state[t]=kind?turn(state[u],state[t]):state[t]^state[u];
    if(tapped<ledger.trace.length&&m===ledger.trace[tapped][0]){
      const [,i,slot]=ledger.trace[tapped];
      const obs=m<=capture?p:s;
      demand(state[slot]===(obs.w===i?obs.v:boot[slot]),"Tap mismatch "+m);
      tapped++;
    }
    if(m===capture||m===respond||m===follow){
      demand(receipts(74)===p.z,'First receipt');
      demand(sites.every(i=>state[8+i]===boot[8+i]),"Bank restoration");
      demand(!state.subarray(97+ledger.constants).some(Boolean),"Work not cleared");
    }
    if(m===respond||m===follow)demand(state[84]===p.k&&state[85]===p.reply&&state[86]===p.next,'Private response');
    if(m===follow)demand(receipts(87)===s.z,'Follow receipt');
  }
  demand(tapped===126&&state.every((w,i)=>boot[i]===w),'Undo mismatch');
  return {tapped,p,s};
}
function tapePanel(){
  const {h,a,b,m,issue}=live,allowed=m==='live'&&issue;
  el('tapeControls').innerHTML=`<div class="row tools"><button id="verify" class="primary">${allowed?'Replay current inputs':'Replay live wiring with follow-up'}</button> Site ${h} · actor ${hex(a)} · site 26 = ${hex(site(26,b))}</div><p id="tapeNote" aria-live="polite">${allowed?'Run the same packed instructions used by the fixed producer.':'This replay always uses live wiring and an issued follow-up. Alternative schedules above are model comparisons.'}</p>`;
  el('verify').onclick=()=>{
    try {
      const result=replay(bytes,h,a,b);
      el('tapeNote').textContent=`Passed · ${fmt(ledger.gates)} commands, ${result.tapped} monitored turns, receipts ${result.p.z} and ${result.s.z}. All ${fmt(ledger.width)} slots restored.`;
    } catch(e) {
      el('tapeNote').textContent="Replay failed · "+e.message;
      throw e;
    }
  };
}
function price(){
  el('prices').innerHTML=metrics(['Bits per record',10,'mint'],['Both records',20],['Profile slots',fmt(ledger.width)],['Directed pairs',fmt(ledger.directed)],['Commands',fmt(ledger.gates),'blue'],['Program bytes',fmt(bytes.length)]);
  el('ledger').innerHTML=`<div class="scroll"><table><thead><tr><th>Phase</th><th>Turns</th><th>Sums</th><th>Commands</th><th>Share of tape</th></tr></thead><tbody>${ledger.groups.map(([phase,end,t,u])=>`<tr><td>${phase}</td><td>${fmt(t)}</td><td>${fmt(u)}</td><td>${fmt(t+u)}</td><td><span class="meter"><i style="width:${100*(t+u)/ledger.gates}%"></i></span></td></tr>`).join('')}</tbody></table></div>`+
    '<p>Each capture uses four projections before and four after the opportunity at each of 63 sites. That costs 504 functional probes, another 504 for clearing, and '+fmt(ledger.writes)+' accumulator writes per capture, before the final inverse. Command totals include the arithmetic behind these counts. The tape starts on loaded registers with a supplied basis and separate profile data for each site. Storage for input loading, monitoring, control and external copies is extra.</p>';
}
el('fixtures').innerHTML='<span class="over">Native examples</span>'+Object.keys(samples).map(n=>'<button>'+n+'</button>').join('');
for(const n of el('fixtures').querySelectorAll('button'))n.onclick=()=>loadSample(n.textContent);
price();reset(0);
