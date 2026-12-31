
const by=id=>document.getElementById(id)
let tab=0,o=defaults()
const modes=['Capture','Transport','Lifetime','Entropy','Cost','Access']
const kv=(...args)=>Object.fromEntries(args)
const set=(id,k)=>by(id).innerHTML=k
const comments=[
 'The parallel reversible monitor needs a deadline of r + 3 with modulus four. Four extras fool this counter beyond the deadline. The sticky monitor refuses repeats permanently.',
 'Violet marks the full lifted state. Erasing X’s high coordinates affects only the inverse. The term column forms the scalar by XOR. Q is the product reconstructed for this illustration.',
 'This toy issuer counts attempts against a chosen limit. The source switch tests the meaning of a snapshot. An undetected change breaches a stability promise. A fresh check detects drift, refuses and closes the episode.',
 'At lag zero enable damaged return. All scalar payloads of the zero-reader experiment are zero. The status by itself changes the sign balance. These 512 starts are separate cases.',
 'The schedule selector changes the ingress and live routes. The sealed dual route uses stored lifts directly. Each explicit produce is charged once. Full operation counts appear below.',
 'The lower strip is a separate experiment on two versions of a genuine hit. A resident compares its own first change again before pooling. A retained value alone provides no fresh event.']
function view(){
 let {r,q,u,fault,damage,lag,keep,refusal,choice,schedule,metric}=o
 set('fig',figs[tab](o))
 set('heading',tab===4&&choice!=='matched'?'One setup and one request':titles[tab])
 let a=capture(r,u,fault),e=compute(r,u,q,damage),x=lifetime(o),z=entropyData(phases.map(p=>p[1]),keep,refusal,lag),y=bill(schedule,metric,choice)
 let descriptions=[
  bank(o)+' · '+faults[fault]+' · '+(!a.end?'No END, no release':a.violation?'Numerical pass, invalid source evidence':a.ok?'Accepted':'Refused')+' · '+(a.count>r+3?'Counter outside deadline':'Within r + 3 deadline'),
  bank(o)+' · X, Y, Z enter as '+q.join(', ')+' and return as '+e.back.join(', ')+' · '+(e.ok?'Released':'Return failure')+' · '+actors[r].length*6+' transport turns',
  bank(o)+' at entry · '+sum(x.map(t=>t.contacts))+' new root visits after setup · '+x.filter(t=>t.ok).length+' replies · '+x.filter(t=>!t.ok).length+' refusals',
  'Lag '+lag+' · Cell 1 total '+sum(z.counts[1])+' · signed excess '+z.sums[lag]+' · '+(z.sums[lag]?'Unequal sign counts':'Equal sign counts')+(sum(z.release)%512===0?' · constant release':''),
  metrics[metric]+' · '+y.map(v=>v.title+' '+fmt(v.overall)).join(' / '),
  bank(o)+' · '+faults[fault]+' · '+(a.ok&&e.ok?'Release permitted by value checks':'No reply')+' · '+(a.violation?'Evidence compromised':'Protected boundary required')
 ]
 by('readout').textContent=descriptions[tab]
 if(tab===3)set('flips',refusal?'':seq(16).map(i=>'<button aria-label="Include tag '+i+'" aria-pressed="'+!!bit(keep,i)+'" onclick="flip('+i+')">'+i+'</button>').join(''))
 let heads=['Route','Register order','Rank','Mode',...Object.values(metrics)]
 let rows=costs.map(v=>[v.name,v.schedule,v.n,v.mode,...Object.keys(metrics).map(k=>fmt(v[k]))])
 set('ledger','<thead><tr>'+heads.map(k=>'<th>'+k+'</th>').join('')+'</tr></thead><tbody>'+rows.map(r=>'<tr>'+r.map(u=>'<td>'+u+'</td>').join('')+'</tr>').join('')+'</tbody>')
}
function flip(i){o.keep^=1<<i;view()}
function scaleView(){
 let block=+by('block').value
 by('blockCount').textContent=block+' per block'
 let rows=seq(8).map(i=>{
   let r=4<<i,q=r*(r-2)/8,blocks=Math.ceil(q/block)
   return '<tr>'+[r,q,r*q,r*blocks,r].map(v=>'<td>'+fmt(v)+'</td>').join('')+'</tr>'
 })
 set('scalebill','<thead><tr><th>Rank</th><th>Q</th><th>Fresh every call</th><th>Block capture</th><th>Open once</th></tr></thead><tbody>'+rows.join('')+'</tbody>')
}
by('block').oninput=scaleView
scaleView()
function show(idx){
 by('scaling').hidden=idx!==4
 tab=idx
 for(let j=0;j<6;j++)by('tab'+j).setAttribute('aria-pressed',j===tab)
 set('sub',subs[tab]);set('explain',notes[tab]);set('extra',comments[tab])
 set('controls','');set('flips','')
 let controls=by('controls')
 function add(tag,id,name){
   let d=document.createElement('label'),s=document.createElement(tag)
   d.append(name+' ',s);s.id=id;controls.append(d);return s
 }
 function sel(id,title,options){
  let el=add('select',id,title)
  for(let [key,name] of Object.entries(options))el.add(new Option(name,key))
  el.value=o[id]
  el.onchange=()=>{
    o[id]=typeof o[id]==='number'?+el.value:el.value
    if(id==='r'){o.q=o.q.map(v=>v&msk(o.r));o.damage=false;show(tab)}
    else view()
  }
 }
 function check(id,title){
   let el=add('input',id,title);el.type='checkbox';el.checked=o[id]
   el.onchange=()=>{o[id]=el.checked;view()}
 }
 function num(id,title,max,i=-1){
   let el=add('input',id,title);el.type='number';el.min=0;el.max=max;el.value=i<0?o[id]:o.q[i]
   el.onchange=()=>{
    let n=Math.max(0,Math.min(max,Math.round(+el.value)));el.value=n
    if(i<0)o[id]=n;else o.q[i]=n
    view()
   }
 }
 function but(id,title,action){
   let s=document.createElement('button');s.id=id;s.textContent=title;s.onclick=action;controls.append(s)
 }
 if(![3,4].includes(tab)){sel('r','Rank',{6:'6',8:'8'});check('u','Frame U')}
 if([0,5].includes(tab))sel('fault','Episode',faults)
 if(tab===1){
    ;['X','Y','Z'].forEach((k,i)=>num('q'+i,k,msk(o.r),i))
    if(o.r===6)check('damage','Erase residual')
    but('dark','Zero reader',()=>{o.q=[21,msk(o.r),0];show(tab)})
 }
 if(tab===2){num('budget','Permits',8);num('breakAt','Fail at (0 = off)',8);check('changed','Switch at 4');check('fresh','New visits')}
 if(tab===3){num('lag','Lag',15);check('refusal','Damaged return')
    but('now','Lag zero',()=>{o.lag=0;show(tab)})
    but('fifth','Lag four',()=>{o.lag=4;show(tab)})
    controls.append('Select tags for cell 1 below.')
 }
 if(tab===4){sel('choice','Scope',{matched:'1,761 calls',6:'One at six',8:'One at eight'})
  sel('metric','Unit',metrics);sel('schedule','Order',{stagger:'Staggered',serial:'Serial',parallel:'Parallel'})}
 but('reset','Reset all',()=>{o=defaults();by("block").value=16;scaleView();show(tab)})
 view()
}
set('nav',modes.map((k,i)=>'<button id="tab'+i+'" onclick="show('+i+')"><span>0'+(i+1)+'</span>'+k+'</button>').join(''))
show(0)

