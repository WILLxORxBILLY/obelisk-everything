const test=require('assert').deepStrictEqual
test([histories.length,distinct.length,nodes.length,Q.length,outEdges.size,codes[0].length],[44,16,231,85,116,59])
test([...outEdges.values()].filter(e=>e.a===4).length,18)
const prefix=new Map(),all=new Map(),refs=new Map()
if(process.argv[2]){
  for(let row of require('fs').readFileSync(process.argv[2],'utf8').trim().split('\n')){
    let v=JSON.parse(row)
    refs.set(v.bank+v.word+v.tx+v.w,v)
  }
  test(refs.size,352)
}
const edge=s=>[s.l,s.i,s.after[s.i],s.ph[s.i],s.hit,s.before.after[7],s.before.ph[7],s.before.code,s.after[7],s.ph[7],s.code,s.after[9],s.ph[9]]
for(let h of histories){
  const seq=h.w.slice(0,4)+'E'+h.w.slice(4)
  for(let i=0;i<=seq.length;i++){
    const w=seq.slice(0,i)
    if(!prefix.has(w))prefix.set(w,[])
    prefix.get(w).push([seq.slice(i),h.sig])
  }
  for(let tag of ['E','U'])for(let fault=0;fault<4;fault++){
    let r=trace({tag,history:h.w,fault})
    test([r.tx,r.w],[fault&1,fault>>1]);test(r.steps.length,38)
    test(r.gate.map(s=>s.l).reverse(),r.undo.map(s=>s.l))
    test(r.undo.length,9);test(r.gate[4].hit,0)
    for(let [i,s] of r.gate.entries()){
      let t=r.undo[8-i]
      test([s.after,s.ph,s.code],[t.before.after,t.before.ph,t.before.code])
      test([s.before.after,s.before.ph,s.before.code],[t.after,t.ph,t.code])
    }
    if(refs.size){
      let z=refs.get(tag+seq+r.tx+r.w)
      test([z.p,z.rel,z.time,z.installed,z.forward,z.inverse,z.restored],[r.p,r.rel,r.time,r.installed,r.gate.map(edge),r.undo.map(edge),r.restored])
    }
  }
}
for(let n of nodes){
  let w=path(n)
  requireGate(prefix.has(w)&&!all.has(w),'prefix collision')
  all.set(w,n)
  let s=w.replace('E','')
  test(n.sign,[...s].reduce((k,a,i)=>k^([...s.slice(i+1)].filter(b=>b<a).length&1),0))
}
test(prefix.size,all.size)
const keys=new Map()
for(let [w,n] of all){
  let key=JSON.stringify([n.grade,prefix.get(w)])
  if(keys.has(key))test(n.q,keys.get(key))
  keys.set(key,n.q)
  for(let a of range(5)){
    let t=outgoing(n.grade,n.code,a)
    test(t,all.get(w+names[a])??null)
  }
}
test(keys.size,85)
console.log('JS checks passed · 352 signed executions, 85 residuals, 116 accepted edges, 231 unique decodes, 1155 offered letters')
if(refs.size)console.log('Rust cross-check passed · 6336 actual edges plus signs, installations and restored residents')

// The 103-way collision omits the cut, versions and any exposed audit record.
for(let tag of ['E','U']){
  const at128=new Map(),full=byGrade[128],base=trace({...defaults(),tag}).installed
  for(let n of full){
    const w=path(n),end=w.length===9,h=histories.find(h=>wordOf(h).replace(' (E) ','E').startsWith(w))
    for(let u of end?[0,1]:[0]){
      const r=trace({tag,history:h.w,initialX:u,fault:end?(u^n.sign)+2*u:0}),
            s=r.steps[(end?r.start+10:r.start+w.length)-1]
      test(s.after.map((v,i)=>[v,s.ph[i]]),base)
      test(r.restored[7],[128,u])
      at128.set(n.code*2+u,w)
    }
  }
  test(at128.size,103)
}
console.log('Joint lower bound checked · 103 distinguishable obligations above one signed bank on E and U')
