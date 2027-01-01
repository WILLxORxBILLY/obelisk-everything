const H=[36,67,96,99,100], standard=[36,96,67,99,100], names='ABCDE',
      rows=[22,41,73,134,97,146,148,104], range=n=>Array.from({length:n},(_,i)=>i),
      times=(n,f)=>range(n).map(f).join(''), equal=(a,b)=>JSON.stringify(a)===JSON.stringify(b),
      dot=(x,y)=>rows.reduce((p,r,i)=>p^((x>>i&1)*parity(y&r)),0),
      rule=(b,i,j)=>dot(b[i],b[j]), gram=b=>b.map(a=>b.map(t=>dot(a,t))),
      mask=(x,axes)=>axes.map(h=>dot(x,h)), wt=x=>mask(x,H).filter(Boolean).length,
      signed=p=>p?'−':'+', compareWord=arr=>arr.join(''),
      display=n=>n.toLocaleString('en-US');
function parity(x){x^=x>>8;x^=x>>4;x^=x>>2;return (x^(x>>1))&1}
function rank(bank){
  let basis=Array(8).fill(0)
  for(let x of bank)for(let j=7;j>=0&&x;j--)if(x>>j&1){
    if(!basis[j]){basis[j]=x;break}
    x^=basis[j]
  }
  return basis.filter(Boolean).length
}
function requireGate(q,msg){if(!q)throw Error(msg)}
const pairs=[[6,33],[9,18],[105,106],[151,255]]
function xz(v){return pairs.map(([p,q])=>2*dot(v,p)+dot(v,q))}
function cross(u,v){
  const a=xz(u),b=xz(v)
  return a.reduce((s,w,i)=>s^((w>>1)&b[i]),0)
}
function site(v,phase){return signed(phase)+xz(v).map(k=>'IXZJ'[k]).join('')}
// This JS reader independently checks the requested abstract binding contract.
// A designated delivery and its exclusive authority are external inputs.
function enumerate(){
  let histories=[]
  function walk(g=128,w='',sig=0,path=[128]){
    if(w.length===4&&dot(g,100))return
    if(w.length===8){
      requireGate(g===128,'open history')
      histories.push({w,sig,path,unique:new Set(w.slice(0,4)).size===4,
        cuts:[2,6].map(k=>dot(16,path[k])),abcd:[2,6].flatMap(k=>[36,96].map(t=>dot(t,path[k])))})
      return
    }
    for(let a of 'ABCD'){
      let v=standard[names.indexOf(a)]
      if(w.split(a).length>2||!dot(v,g))continue
      walk(g^v,w+a,sig^([...w].filter(b=>b>a).length%2),[...path,g^v])
    }
  }
  walk()
  return histories
}
const histories=enumerate(), distinct=histories.filter(h=>h.unique)
const first='ABCDDABC',otherRoute='ABCDDCBA', HN=standard
function kernel(v){
  let out=[]
  for(let b=1;b<1<<v.length;b++)
    if(!v.reduce((r,x,i)=>r^((b>>i&1)*x),0))out.push(b)
  return out
}
function dependency(v){
  let [k]=kernel(v),d=parity(k)
  for(let i=0;i<v.length;i++)if(k>>i&1)for(let j=0;j<i;j++)if(k>>j&1)d^=dot(v[i],v[j])
  return {k,d}
}
const ix=(a,i)=>a[i]??'·', role=j=>'R'+j,
      wordOf=h=>h.w.slice(0,4)+' (E) '+h.w.slice(4),
      each=(u,f)=>u.map(f).join(''),
      prod=([x,a],[y,b])=>[x^y,a^b^cross(x,y)],
      inv=([x,a])=>[x,a^cross(x,x)]
const scenarios=['Issued E','Omission','Wrong role','Equal copy','Old version','Twice'],
      repairKinds=['Central','H only']
function trace({tag,history,iface,fault,mode,fix}){
  let held=tag==='U'?[14,13,11,7,16,32,64,128]:[1,2,4,8,16,32,64,128],
      install=tag==='U'?[[8,5],[5,3],[3,6],[0,1],[5,1]]:[[8,5],[0,1],[5,1],[1,2],[2,6]],
      h=histories.find(v=>v.w===history),terminal=iface===10
  let v=held.slice(),z=v.map(()=>0),versions=z.slice(),g=gram(v),steps=[],cost=0,repairs=0,read=0
  const word=j=>[v[j],z[j]], save=()=>({after:v.slice(),ph:z.slice(),versions:versions.slice(),graph:g.map(t=>t.slice()),cost,repairs,read})
  const entry=save()
  function step(label,kind,i,j,action,l=-1,m=null){
    let s={label,kind,i,j,l,m,before:save(),hit:g[i]?.[j]}
    action(s)
    requireGate(rank(v)===8&&equal(g,gram(v)),'drifting graph')
    steps.push({...save(),...s})
  }
  function open(a,b){
    const child=v.length,kind=child===8?'Open junction':'Hold witness'
    step(kind,'open',a,b,s=>{
      requireGate(s.hit===1,'positive opening')
      let [x,u]=prod(word(a),word(b))
      let row=g[a].map((r,i)=>r^g[b][i])
      g.forEach((r,k)=>r.push(row[k]));row.push(0);g.push(row)
      v.push(x);z.push(u);versions.push(1);cost++
    })
  }
  function close(a,b){
    let idx=v.length-1
    step(idx===8?'Close junction':'Close witness','close',a,b,()=>{
      requireGate(equal(prod(word(a),word(b)),word(idx)),'live parents')
      v.pop();z.pop();versions.pop();g.pop();g.forEach(r=>r.pop());cost++
    })
  }
  function turn(i,j,kind,back=false,l=-1,m=null){
    const label=kind==='gate'?(l===4?'E request':'Gate '+names[l]):kind==='silent'?(back?'Undo silent':'Silent shear'):kind==='repair'?'Repair '+names[l]:back?'Inverse install':'Install'
    step(label,kind,i,j,s=>{
      let a=word(i)
      if(back)a=inv(a)
      if(kind==='silent'){
        requireGate(!s.hit&&(dependency(v).k>>j&1),'silent support')
      }else if(!s.hit){
        requireGate(l===4&&kind==='gate','miss')
        s.alternate=v.findIndex((x,k)=>k!==j&&k!==i&&!dot(x,v[j]))
        requireGate(s.alternate>=0,'substitute')
        return
      }
      if(kind==='gate'&&fault===m)a[1]^=1
      const [x,u]=prod(word(j),a)
      v[j]=x;z[j]=u;versions[j]++
      for(let k=0;k<v.length;k++)if(k!==j){g[j][k]^=g[i][k];g[k][j]=g[j][k]}
      if(kind==='repair')repairs++;else cost++
    },l,m)
  }
  open(0,1);turn(6,8,'silent')
  for(let [a,b] of install)turn(a,b,'install')
  let bank=save(),slots=HN.map(x=>v.indexOf(x))
  requireGate(slots.every(i=>i>=0)&&v[7]===128&&v[4]===16,'setup')
  const actor=slots[0], X=word(7), A=word(actor)
  if(terminal)open(7,actor)
  else step('Sample X','read',7,null,()=>{read++})
  const W=terminal?word(9):null,start=steps.length
  const seq=h.w.slice(0,4)+'E'+h.w.slice(4)
  for(let [k,a] of [...seq].entries()){
    let l=names.indexOf(a)
    turn(slots[l],7,'gate',false,l,l===4?null:k<4?k+1:k)
  }
  const gate=steps.slice(start)
  const packed=encoded(held,gate,tag)
  requireGate(gate.length===9&&equal(gate.map(s=>s.after[7]),[...h.path.slice(1,5),h.path[4],...h.path.slice(5)]),'gate path')
  const Y=word(7), rel=terminal?prod(prod(inv(W),Y),A):[0,X[1]^Y[1]]
  requireGate(rel[0]===0&&rel[1]===(h.sig^+(fault>0)),'sign check')
  requireGate((packed.order^packed.defect)===rel[1]&&packed.order===h.sig,"implicit read")
  step(terminal?'Read W⁻¹ X′ A':'Sample X′','read',7,null,()=>{read++})
  if(rel[1]){
    if(fix===0)step('Central repair','repair',7,7,()=>{z[7]^=1;repairs++})
    else for(let l of [0,1,2,0,1,2])turn(slots[l],7,'repair',false,l)
  }
  requireGate(equal(X,word(7)),'repair')
  if(terminal)close(7,actor)
  for(let [a,b] of install.slice().reverse())turn(a,b,'install',true)
  turn(6,8,'silent',true);close(0,1)
  requireGate(equal(held,v)&&z.every(b=>!b)&&cost===(terminal?24:22),'restore')
  return {tag,h,packed,entry,steps,start,bank,slots,X,Y,A,W,rel,read,cost,repairs,gate,seq,
    committed:mode===0, eventCount:[1,0,1,1,1,2][mode],terminal}
}
function defaults(key=0){
  return {key,history:first,tag:'E',iface:10,at:[2,2,13,13,18,17,18,7][key],mode:key===3?1:0,
          fault:key===4?6:0,fix:0,group:key===5?44:16,flow:2}
}
function current(o){
  const r=trace(o),at=Math.min(r.steps.length,o.at)
  return {...o,r,at,s:r.steps[at-1]||{...r.entry,before:r.entry,kind:'start',label:'Eight original roles'}}
}

// Independently map the same gate to the eight immutable native slot names.
// Current rail comparisons are used for each update and checked against
// the nine- or ten-role register model. No born grade becomes a named Port.
function encoded(held,gate,tag){
  const u=tag==='U',image=u?[2,0,5,3,6]:[3,2,5,1,6],
        enc=u?[[1,0],[4,2],[2,6],[6,3],[3,0],[3,5]]:
              [[0,1],[1,3],[4,3],[3,6],[6,2],[2,1],[1,5]],
        rail=held.slice(),join=js=>js.reduce((w,i)=>w^rail[i],0)
  function move([i,j]){
    requireGate(dot(rail[i],rail[j]),'rail hit')
    rail[j]^=rail[i]
  }
  enc.forEach(move)
  const s=join(image),d=join(u?[1,4,5]:[0,2]),decode=y=>y^(dot(d,y)*s)
  requireGate(dot(s,d)&&image.every((i,l)=>(rail[i]^s)===standard[l]),'rail decode')
  let link=[0,0],order=0
  for(let t of gate){
    const i=image[t.l],old=rail[7],p=t.before.after[7],
          X=[p,t.before.ph[7]],Y=[t.after[7],t.ph[7]],factor=t.hit?[t.after[t.i],t.ph[t.i]]:[0,0]
    requireGate(decode(old)===p&&dot(rail[i],old)===t.hit,'rail version')
    if(t.hit)move([i,7])
    requireGate(decode(rail[7])===Y[0],'rail output')
    // Compare each actual signed output to its expected incoming product.
    const defect=prod(prod(inv(Y),X),factor)
    requireGate(!defect[0],'central defect')
    link=prod(link,defect)
    if(t.hit&&t.l>=2)order^=dot(p,standard[0]^standard[t.l===4?2:t.l+1])
    Object.assign(t,{rail:rail[7],railActor:i,raw:old,link:link[1],order})
  }
  enc.reverse().forEach(move)
  requireGate(equal(rail,held),'rail return')
  return {s,d,order,defect:link[1],moves:enc.length*2+8}
}
