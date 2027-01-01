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
// Load controller and derive the incoming tiling. Rollback takes only grade and code.
const data=table.trim().split('\n'),heading=data.shift().trim().split(/\s+/),
 nodes=data.map(line=>Object.fromEntries(line.trim().split(/\s+/).map((x,i)=>[heading[i],+x]))).sort((a,b)=>a.id-b.id),
 lookup={},byGrade={},Q=[],outEdges=new Map()
function findNode(grade,code){
  let n=lookup[grade+':'+code];requireGate(n,'invalid packed code');return n
}
for(let n of nodes){
  requireGate(!lookup[n.grade+':'+n.code],'duplicate')
  lookup[n.grade+':'+n.code]=n
  ;(byGrade[n.grade]??=[])[n.code]=n
  let q=Q[n.q]??={id:n.q,grade:n.grade,size:n.size,sub:[],prev:{},next:{}}
  requireGate(q.size===n.size&&q.grade===n.grade&&!q.sub[n.j],'inconsistent fibre')
  q.sub[n.j]=n
}
for(let n of nodes)if(n.parent>=0){
  let p=nodes[n.parent],q=Q[n.q],a=n.letter,edge={a,src:p.q,dst:q.id,offset:n.j-p.j,len:p.size,hit:n.hit}
  requireGate(!q.prev[a]||equal(q.prev[a],edge),'reverse collision')
  requireGate(!Q[p.q].next[a]||equal(Q[p.q].next[a],edge),'forward collision')
  q.prev[a]=Q[p.q].next[a]=edge
  outEdges.set([p.q,a].join('/'),edge)
}
function outgoing(grade,code,a){
  const u=findNode(grade,code),e=Q[u.q].next[a]
  return e?Q[e.dst].sub[e.offset+u.j]:null
}
function incoming(grade,code){
  let n=findNode(grade,code)
  if(!n.id)return null
  const active=Object.values(Q[n.q].prev).filter(e=>e.offset<=n.j&&n.j<e.offset+e.len)
  requireGate(active.length===1,'broken tiling')
  const edge=active[0],source=Q[edge.src].sub[n.j-edge.offset]
  return {edge,source}
}
function path(n){
  let str=''
  while(n.id){
    let x=incoming(n.grade,n.code)
    str=names[x.edge.a]+str;n=x.source
    if(str.length>9)throw Error('cycle')
  }
  return str
}
const level=range(10).map(i=>nodes.filter(n=>path(n).length===i)),codes=Object.values(byGrade).sort((a,b)=>b.length-a.length)
const faultNames=['Clean','Late X flip','W corruption','Both signs'],trials=['Genuine','Omission','Duplicate','Split','Equal copy','Full forgery']
function trace({tag,history,fault,initialX=0}){
  let held=tag==='U'?[14,13,11,7,16,32,64,128]:[1,2,4,8,16,32,64,128],
      install=tag==='U'?[[8,5],[5,3],[3,6],[0,1],[5,1]]:[[8,5],[0,1],[5,1],[1,2],[2,6]],
      h=histories.find(v=>v.w===history)
  let v=held.slice(),z=v.map(()=>0),versions=z.slice(),g=gram(v),steps=[],cost=0,repairs=0,read=0,code=nodes[0].code
  z[7]=initialX
  const word=j=>[v[j],z[j]],save=()=>({after:v.slice(),ph:z.slice(),versions:versions.slice(),graph:g.map(t=>t.slice()),cost,repairs,read,code})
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
  const slots=tag==='U'?[6,1,8,5,3]:[6,1,8,5,2],bank=()=>v.map((x,i)=>word(i))
  function turn(i,j,kind,back=false,l=-1,dest=null){
    const label=kind==='gate'?(back?'Undo ':'Send ')+names[l]:kind==='silent'?(back?'Undo silent':'Silent shear'):back?'Undo install':'Install'
    step(label,kind,i,j,s=>{
      s.back=back
      if(dest)code=dest.code
      if(kind==='silent')requireGate(!s.hit&&(dependency(v).k>>j&1),'silent support')
      else if(!s.hit){
        requireGate(l===4&&kind==='gate'&&dest.grade===v[j],'miss')
        return
      }
      let [x,u]=prod(word(j),back?inv(word(i)):word(i))
      if(dest)requireGate(dest.grade===x,'grade mismatch')
      v[j]=x;z[j]=u;versions[j]++
      for(let k=0;k<v.length;k++)if(k!==j){g[j][k]^=g[i][k];g[k][j]=g[j][k]}
      cost++
    },l)
  }
  open(0,1);turn(6,8,'silent')
  for(let [a,b] of install)turn(a,b,'install')
  requireGate(equal(slots.map(i=>v[i]),HN),'wrong residents')
  const actor=slots[0],X=word(7),A=word(actor)
  open(7,actor)
  const W=word(9),installed=bank()
  let early
  step('Sample X','read',7,7,()=>{early=z[7];read++})
  const start=steps.length,seq=h.w.slice(0,4)+'E'+h.w.slice(4)
  for(let c of seq){
    let l=names.indexOf(c),dest=outgoing(v[7],code,l)
    requireGate(dest&&g[slots[l]][7]===dest.hit,'denied')
    turn(slots[l],7,'gate',false,l,dest)
  }
  let gate=steps.slice(start),end=findNode(v[7],code),p=end.sign
  requireGate(p===h.sig&&v[7]===128,'terminal')
  step('Fault window','read',7,9,()=>{z[7]^=fault&1;z[9]^=fault>>1})
  let rel,time,tx,w
  const Y=word(7),R=word(9)
  step('Read X and W','read',7,9,()=>{
    const r=prod(prod(inv(R),Y),A);requireGate(!r[0],'central')
    rel=r[1];time=early^z[7];read+=2
    tx=p^time;w=rel^time
  })
  step('Apply repair','repair',7,9,()=>{z[7]^=tx;z[9]^=w;repairs+=tx+w})
  const mid=steps.length
  // The live return loop consumes no forward call list or saved snapshots.
  for(let pred;(pred=incoming(v[7],code));){
    const {source,edge}=pred
    let l=edge.a
    requireGate(g[slots[l]][7]===edge.hit,'bad inverse')
    turn(slots[l],7,'gate',true,l,source)
  }
  const undo=steps.slice(mid)
  requireGate(equal(bank(),installed),'return after ninth pop')
  close(7,actor)
  for(let [a,b] of install.slice().reverse())turn(a,b,'install',true)
  turn(6,8,'silent',true);close(0,1)
  requireGate(equal(held,v)&&equal(z,entry.ph)&&cost===32,'restore')
  return {tag,h,entry,steps,slots,gate,undo,start,mid,seq,p,tx,w,rel,time,X,Y,W,R,A,installed,restored:bank()}
}
function defaults(key=0){return {tag:'E',history:first,key,fault:key===5?2:0,at:[14,14,18,18,14,20,38,9][key],attack:1,pick:null,expanded:0}}
function current(o){
  let r=trace(o),at=o.at,s=r.steps[at-1]||{...r.entry,before:r.entry,kind:'start',label:'Eight residents'},
      focus=s.kind==='gate'?s:r.gate[Math.min(8,Math.max(0,at-r.start-1))],
      dest=focus.back?focus.before:focus,
      f=findNode(dest.after[7],dest.code),
      n=o.pick!=null?nodes[o.pick]:f
  return {...o,r,at,s,focus,n}
}
