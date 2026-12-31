const t=c=>JSON.stringify(c)
let n=0,s=0
for(let r of traces){
 const eq=(u,v)=>ok(t(u)===t(v),'difference '+t([u,v]))
 const product=(x,y)=>xor(r.frame.map(v=>dot(x,v)*dot(y,v)*v))
 eq(r.answer,r.frame.slice().sort((a,b)=>a-b))
 for(let st of r.steps){
   s++
   const {basis,x,columns,left,right,complement,queries}=st
   const m=r.noise?basisMasks(complement.length):range(complement.length).map(i=>1<<i)
   eq(queries.length,choose2(m.length));eq(left.length+right.length,basis.length)
   for(let [i,j] of pairs(m.length)){
      const q=queries[pairs(m.length).findIndex(([u,v])=>u===i&&v===j)]
      eq(q.slice(0,3),[x,select(complement,m[i]),select(complement,m[j])])
      contact(r,q);n++
   }
   columns.forEach((v,i)=>eq(product(x,basis[i]),v))
   for(let v of left)eq(product(x,v),v)
   for(let v of right)eq(product(x,v),0)
   const cells=left.concat(right)
   for(let [i,v] of cells.entries())for(let [j,u] of cells.entries())eq(dot(u,v),+(i===j))
 }
}
const observed=r6.steps[0].queries
const b=rowBoard(1,preset)
for(let [k,W] of [[3,b.A],[4,b.R]]) ok(observed.map(a=>a[k]^dot(a[0]&a[1],a[2])).join('')===word(W),'triangle replay')
const tie=rowBoard(1,witness.slice(0,4))
ok(tie.best===4&&tie.count>=2,'tie')
const bad=rowBoard(1,witness.slice(0,5))
ok(bad.best===3&&word(bad.A)!==word(bad.at),'wrong result')
const patterns=pairs(7).length
let tested=0
for(let i=0;i<patterns;i++)for(let j=0;j<i;j++)for(let k=0;k<j;k++){
 const v=rowBoard(1,[i,j,k])
 ok(v.best===3&&v.count===1&&word(v.A)===word(v.at),'radius')
 tested++
}
for(let k=2;k<=6;k++){
 let d=Infinity
 for(let v=1;v<2**choose2(k);v++)d=Math.min(d,word(makeSquare(k,v)).split('1').length-1)
 ok(d===8,'upper distance '+k)
}
ok(walk.queries===45*walk.events.length,'walk count')
for(let [i,e] of walk.events.entries()){
 const old=i===0?0:walk.events[i-1].depth
 ok(e.depth===old+({push:1,pop:-1,hold:0,tail:1})[e.action]&&e.step===i+1,'stack')
}
for(let i=4;i<=256;i++)ok(series.F[i]>=series.info[i]-1e-9&&series.F[i]<series.P[i]&&series.P[i]<=i*(i-1),'curves')
for(let a of reference.expectations)ok(Math.abs(series.P[a.r]-a.expected)<1e-8,'recurrence')
console.log(`${n} scalar calls on ${s} splits, ${tested} triple errors, upper distance 8 for k=2..6, ${walk.events.length} walk steps, 253 recurrence points`)
const repeated=traces.flatMap(r=>r.steps.flatMap(st=>st.queries))
ok(t(repeated)===t(native.slice(0,n)),'native response prefix')
for(let [i,e] of walk.events.entries()){
 let qs=native.slice(n+i*45,n+(i+1)*45)
 ok(qs.length===45&&qs.filter(q=>q[3]!==q[4]).length===e.flips,'walk flips')
 for(let q of qs)contact(walk,q)
}
ok(t(native.slice(n,n+walk.queries))===t(more[0]),'walk records')
ok(t(native.slice(n+walk.queries))===t(more[1])&&more[1].length===433,'third run')
for(const q of more[1])contact({frame:more[2].frame,n:6},q)
ok(more[1].slice(49).filter(q=>q[3]!==q[4]).length===6,'validation')
ok(native.length===n+walk.queries+433,'native count')
console.log(native.length+' native scalar records matched')
for(let i=4;i<=256;i++)ok(series.H[i]>=series.info[i]-1e-8&&series.H[i]<=choose2(i)+1e-8,'paired bound')
for(const a of paired)for(const q of a.requests)contact(a,q.slice(1))
console.log('30 paired-column calls, 253 paired cost points')
