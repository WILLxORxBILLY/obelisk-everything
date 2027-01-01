// Offline audit of the path contracts. The only route input is the label,
// roster, extra grade and installation instructions. No target lookup table.
const H=[36,67,96,99,100], standard=[36,96,67,99,100], names='ABCDE',
      rows=[22,41,73,134,97,146,148,104], range=n=>Array.from({length:n},(_,i)=>i),
      times=(n,f)=>range(n).map(f).join(''), equal=(a,b)=>JSON.stringify(a)===JSON.stringify(b),
      dot=(x,y)=>rows.reduce((p,r,i)=>p^((x>>i&1)*parity(y&r)),0),
      rule=(b,i,j)=>dot(b[i],b[j]), gram=b=>b.map(a=>b.map(t=>dot(a,t))),
      mask=(x,axes)=>axes.map(h=>dot(x,h)), wt=x=>mask(x,H).filter(Boolean).length,
      signed=p=>p?'−':'+', compareWord=arr=>arr.join(''),
      display=n=>n.toLocaleString('en-US');
function parity(x){x^=x>>4;x^=x>>2;return (x^(x>>1))&1}
function rank(bank){
  let basis=Array(8).fill(0)
  for(let x of bank)for(let j=7;j>=0&&x;j--)if(x>>j&1){
    if(!basis[j]){basis[j]=x;break}
    x^=basis[j]
  }
  return basis.filter(Boolean).length
}
function requireGate(q,msg){if(!q)throw Error(msg)}
function trace(p,reverse=false){
  let [tag,seed,ops,fixed]=p, init=tag==='E'?[1,2,4,8]:[14,13,11,7]
  init.push(16,32,64,128,seed)
  let g=gram(init), v=init.slice(), ver=init.map(()=>0), steps=[],actors=[],counts=H.map(()=>0),inversions=0,
      entry={after:v.slice(),version:ver.slice(),rank:rank(v)}, w=[]
  function act(i,j,kind,l=-1){
    const before=v.slice(), oldver=ver.slice(), beforeG=g.map(row=>row.slice()), q=g[i][j]
    requireGate(i!==j&&q===rule(v,i,j),'edge')
    if(q){
      for(let k=0;k<9;k++)if(k!==j&&k!==i&&g[i][k]){g[j][k]^=1;g[k][j]^=1}
      v[j]^=v[i];ver[j]++
    }
    const n=rank(v),staticBit=rule(init,i,j)
    requireGate(n===8&&equal(g,gram(v)),'rank or graph drift')
    let delta=0
    if(l>=0&&q){
      delta=w.filter(x=>x>l).length
      inversions+=delta
      w.push(l);counts[l]++
    }
    steps.push({step:steps.length+1,i,j,q,staticBit,before,oldver,after:v.slice(),version:ver.slice(),
      graph:beforeG,rank:n,kind,l,delta,inversions,counts:counts.slice()})
  }
  for(const [a,b] of ops)act(a,b,'Install')
  const held=v.slice(), outside=range(9).filter(j=>!H.includes(v[j]))
  let target=outside.find(j=>j===7&&wt(v[j])===2)??outside.find(j=>wt(v[j])===2)
  const prep=target===undefined
  if(prep){
    target=outside.find(j=>wt(v[j])===4)
    const h=H.find(x=>dot(v[target],x))
    act(v.indexOf(h),target,'Prepare')
  }
  const ready=v.slice(), base=v[target], start=steps.length,
        hits=H.filter(h=>dot(base,h)), miss=H.filter(h=>!dot(base,h)),
        order=fixed?standard.slice():[hits[0],miss[0],hits[1],miss[1],miss[2]],
        slots=order.map(h=>v.indexOf(h))
  requireGate(new Set(slots).size===5&&!slots.includes(target)&&equal(mask(base,order),[1,0,1,0,0]),'placement')
  for(const a of [0,1,2,3,4,3,...(reverse?[2,1,0]:[0,1,2])]) act(slots[a],target,'Gate',a)
  const test=steps.slice(start), path=[base,...test.map(s=>s.after[target])]
  requireGate(equal(ready,v)&&equal(counts,[2,2,2,2,0])&&test[4].q===0&&inversions%2===1-(+reverse),'gate')
  if(prep)act(steps[start-1].i,target,'Undo prep')
  for(const [a,b] of ops.slice().reverse())act(a,b,'Restore')
  const stale=steps.filter(s=>s.q!==s.staticBit)
  requireGate(equal(v,init)&&steps.filter(s=>!s.q).length===1,'closure')
  return {tag,seed,ops,fixed,init,steps,entry,held,outside,target,prep,ready,base,start,order,slots,stale,
          test,path,counts,inversions,reverse,sign:inversions%2,writes:steps.length-1,word:w.map(l=>names[l]).join('')}
}
function shift(z){
  const axes=standard.map(h=>h^z), path=[128], bits=[]
  for(let h of axes){
    const x=path.at(-1),q=dot(x,h)
    bits.push(q);path.push(q?x^h:x)
    if(!q)break
  }
  return {z,axes,path,bits,read:dot(128,z)}
}
const shifted=range(256).filter(z=>[3,35,4,68].every(w=>!dot(w,z))).map(shift)
function census(rows){
  const classes=[{},{}],summary={preps:[],classes,stale:0,events:0,steps:0}
  for(let p of rows)if(!p[3]){
    for(let s of [false,true]){
      const r=trace(p,s)
      summary.stale+=r.stale.length
      summary.events+=r.writes
      summary.steps+=r.steps.length
      if(!s){
        let table=classes[+(r.tag==='U')]
        table[r.writes]=(table[r.writes]||0)+1
        if(r.prep)summary.preps.push(r.tag+' '+r.seed)
      }
    }
  }
  return summary
}
const find=(tag,seed,fixed=0)=>records.findIndex(r=>r[0]===tag&&r[1]===seed&&r[3]===fixed)
function defaults(key=0){
  const index=key===4?find('E',191):find('E',36,1),r=trace(records[index])
  return {key,index,reverse:false,at:r.start+5,z:63,flow:0}
}
function current(o){
  const p=records[o.index], neg=trace(p), pos=trace(p,true), r=o.reverse?pos:neg
  return {...o,p,r,neg,pos,s:r.steps[o.at-1]||r.entry}
}
// The sign displayed is the real sign of a formal four-cell word, with
// (+) canonical sections at input. Graph arithmetic does not itself read it.
const pairs=[[6,33],[9,18],[105,106],[151,255]]
function xz(v){return pairs.map(([p,q])=>2*dot(v,p)+dot(v,q))}
function cross(u,v){
  const a=xz(u),b=xz(v)
  return a.reduce((s,w,i)=>s^((w>>1)&b[i]),0)
}
function site(v,phase){return signed(phase)+xz(v).map(k=>'IXZJ'[k]).join('')}
function signedTrace(r){
  let signs=r.init.map(()=>0), target=r.target, e,ex,repair
  for(let s of r.steps){
    if(s.step===r.start+1)e=signs[target]
    const a=s.before[s.i],x=s.before[s.j], undo=s.step>r.start+9
    s.actorsign=signs[s.i];s.inSign=signs[s.j]
    if(s.q)signs[s.j]^=signs[s.i]^cross(x,a)^(undo?cross(a,a):0)
    s.outSign=signs[s.j]
    if(s.step===r.start+9){
      ex=signs[target]
      repair=e^ex
      signs[target]^=repair
    }
  }
  // Extra check of the emitted three-probe prediction, independent of exchange counting.
  let z=0
  for(let s of r.test)if(s.q&&s.l>=2)z^=dot(s.before[target],r.order[0]^r.order[[3,4,2][s.l-2]])
  requireGate(z===repair,'one-bit predictor')
  requireGate(signs.every(x=>!x)&&repair===r.sign,'signed restoration')
  return {e,ex,repair,before:site(r.base,e),after:site(r.base,ex)}
}
