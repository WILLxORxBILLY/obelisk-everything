const check=require('node:assert/strict'),eq=check.deepEqual
eq(H,inst.layouts[layout]);eq(F,cfg.form)
eq(cfg.calibration,inst.keys[layout])
for(const t of 'EU'){
 const v=install(t),p=inst.paths[t]
 eq(v.at(-1).v,p.bank)
 eq(p.slots.map(k=>p.bank[k]),H)
 eq(pos(v[0].v[0],v[0].v[1]),1);eq(pos(v[1].v[6],v[1].v[8]),0)
 for(const [[a,b],k] of p.path.map((x,k)=>[x,k]))eq(pos(v[k+2].v[a],v[k+2].v[b]),1)
}
for(const [i,s] of inst.layouts.entries()){
 eq(access(i).map(t=>t.z),inst.keys[i]);eq(access(i).at(-1).ids,[i])
 eq(access(i,true).at(-1).ids,[i]);check(access(i,true).length<=4)
}
eq(Math.max(...inst.layouts.map((_,i)=>access(i,true).length)),4)
const cuts=new Set()
for(const a of A)for(const y of nums(256)){
 const v=inst.layouts.map(h=>pos(h[a],y))
 if(counts(v)>1)cuts.add(v.map(b=>b^v[0]).join(''))
}
const allCuts=[...cuts],grid={}
function trialFixed(z,n){
 if(z.length===4){
  const m=counts(inst.layouts.map((_,i)=>z.map(c=>c[i]).join('')))
  grid[m]=(grid[m]||0)+1
  return
 }
 for(let k=n;k<allCuts.length;k++)trialFixed([...z,allCuts[k]],k+1)
}
trialFixed([],0);eq(grid,inst.oneLess);eq(Math.max(...Object.keys(grid).map(Number)),10)
console.log('Both installations and all 12 calibrations match. All '+allCuts.length+' comparison cuts and their four-element subsets checked.')
eq(R.map(r=>r.h),Array.from(new Set(cfg.cases.flatMap(h=>nums(h.length+1).map(k=>h.slice(0,k))))))
eq(R.length,231);eq(term.length,44);eq(roles,[[44,2],[150,56],[31,21],[6,6]])
eq(stable(classes(R.map(r=>[r.g,r.p]))),W)
eq(W.map(counts),[12,42,65,73,78,83,85]);eq(W.at(-1),R.map(r=>r.q))
eq(legal.map(counts),[1,16,51,55,57,59,60])
eq(thin.map(counts),[3,21,58,68,75,82,85])
eq(thin.at(-1),W.at(-1));eq(both.length,25)
eq(classes(ix.map(i=>[legalID[i],parity(i)])),W.at(-1))
for(const [k,[i,j]] of pairs.entries()){
 const s=separate(i,j);eq(s===null?-1:s.length,horizon[k])
 if(s===null){eq(R[i].q,R[j].q);continue}
 let l=i,r=j
 for(const a of s){eq(view(l),view(r));l=step(l,alphabet.indexOf(a));r=step(r,alphabet.indexOf(a))}
 check.notEqual(view(l),view(r))
}
eq(pairs.length,3739);eq(horizon.filter(t=>t===-1).length,860)
eq(pairs.filter((v,i)=>horizon[i]===6).map(v=>v.map(word)),[['ABC','CBA'],['ADC','CDA']])
console.log('All 3739 same-grade pairs checked by paired BFS. Exactly 860 share every signed future. All three closure sequences agree.')
for(const [k,t] of requirements.entries()){
 const targets=[R.map(r=>r.q),ix,legalID][k]
 const approved=nums(512).filter(m=>{
   const records=R.map(r=>JSON.stringify([r.g,...nums(9).filter(a=>bit(m,a)).map(a=>r.h[a])]))
   repair({...defaults(1),probe:m,target:k})
   return counts(records)===counts(records.map((s,i)=>s+'/'+targets[i]))
 })
 eq(approved,t.sufficient)
 eq([t.best,t.opts.length,t.opts[0],t.prime.length],[[7,8,223,21],[7,8,223,21],[5,3,181,11]][k])
}
eq(requirements[0].sufficient,requirements[1].sufficient)
eq(requirements[0].prime.slice().sort(),requirements[1].prime.slice().sort())
console.log('All 1536 probe plans verified. Minima 5 / 7 / 7 for legality, signed prediction and rollback.')
eq(states.length,85);eq(states.reduce((n,d)=>n+d.pred.length,0),116)
const issued=JSON.parse(require('node:fs').readFileSync('../generated/graph.json','utf8'))
eq(issued.length,states.length)
for(const q of states){
 const r=issued[q.q]
 eq([q.g,q.base,q.n,q.next],[r.g,r.base,r.n,r.delta])
 eq(q.pred.map(e=>[e.off,e.off+e.n,e.a,e.src]),r.intervals)
}
for(const [i,r] of R.entries()){
 const d=decode(r.g,r.c)
 eq([d.q.q,d.j],[r.q,r.j])
 eq(rowid(...key(i)),i)
 for(const a of A){
  const f=push(...key(i),a),z=r.next[a]
  eq(f,z<0?null:[...key(z),a])
  if(f){
   eq(guard(r.g,a),+(a!==4));eq(R[z].g,r.g^(H[a]*guard(r.g,a)))
   eq(parity(z),parity(i)^toggles(i,a));eq(pop(...key(z)),[...key(i),a])
  }
 }
 let p=key(i),s=''
 while(pop(...p)){const v=pop(...p);s=alphabet[v[2]]+s;p=v.slice(0,2);check(s.length<=9)}
 eq(p,root);eq(s,r.h)
}
eq(prices[0],[15,59,103])
const used=unfinished.map(i=>R[i].c)
for(const i of term)for(const u of [0,1]){
 eq(R[i].p,parity(i));used.push(pack(i,u))
 const [x,w]=faults(i,u)
 eq([u^R[i].p^x,u^w],[0,0])
}
eq(counts(used),103);check(Math.max(...used)<128)
console.log('All 85 generated classes and 116 incoming intervals match. Checked 1155 offers, 231 complete pop sequences and 103 protected codes.')

eq(factors.length,820)
for(const [n,name] of ['legal','signed','reversible'].entries()){
 const compiled=JSON.parse(require('node:fs').readFileSync('../generated/'+name+'Fragments.json','utf8'))
 eq(compiled.factors,factors)
 eq(classes([...compiled.factor_map,compiled.zero]),laws[n].cols)
 eq(counts(laws[n].cols),[328,453,821][n])
 eq(laws[n].starts,[61,86,232][n])
}
eq(slots('A','B','B')[2],id('ABB'))
eq(slots('A','D','B')[2],-1)
console.log('All 820 factor actions plus denial agree with all three generated two-sided quotients.')
eq(net.w,6);eq(net.k,10);eq(net.roots.length,47)
eq(net.ands,net.nodes.filter(([k])=>k==='change').length)
net.nodes.forEach(([t,a,b],k)=>check(['other','change'].includes(t)&&a<k+12&&b<k+12))
for(const [i,r] of R.entries()){
 const z=evaluate(r.g,r.c)
 eq([z.end,z.sign],[+(r.p!==null),r.p||0])
 eq(runCircuit(...key(i),null),pop(...key(i)))
 for(const a of A){
  const f=push(...key(i),a)
  eq(runCircuit(...key(i),a),f)
  eq(z.offers[a],[f?1:0,f?f[1]:r.c])
 }
}
console.log('Generated controller matched every forward and inverse result on all 231 acquired keys. '+net.nodes.length+' shared gates, '+net.roots.length+' outputs.')
