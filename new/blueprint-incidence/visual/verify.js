
'use strict'
const assert=require('node:assert/strict')
const e=require('./engine.js')
const data=require('../evidence/local.json')
const {words,table,weights}=data
const range=e.range
function xor(mask){
 let x=0
 while(mask){x^=1; mask&=mask-1}
 return x
}
// Independent expansion using the measured entry and Gram law.
const read=(word,h)=>Array.from(word).reduce((r,j)=>r^+(j!==h&&j!=='E'),+('AC'.includes(h)))
let frontier=['']
const sizes=[1]
for(let t=0;t<9;t++){
 const menu=t===4?'E':'ABCD'
 frontier=frontier.flatMap(w=>Array.from(menu).filter(h=>
   [...w].filter(a=>a===h).length<2&&read(w,h)===+(h!=='E')).map(h=>w+h))
 sizes.push(frontier.length)
}
assert.deepEqual(frontier.sort(),words.map(w=>w.word).sort())
for(const w of words)assert.deepEqual(w.taps,data.taps.map(([t,H])=>
 [...H].reduce((r,h)=>r^read(w.word.slice(0,t),h),0)))
console.log('Admission widths',sizes.join(' / '),'and seven native taps agree')
const wts=range(4).map(()=>Array(4).fill(0))
assert.equal(new Set(words.map(w=>w.word)).size,44)
for(const w of words){
 const letters=[]
 const phase=[0]
 let q=0
 for(const letter of w.word){
  if(letter!=='E'){
   for(const earlier of letters)q^=+(earlier>letter)
   letters.push(letter)
  }
  phase.push(q)
 }
 assert.equal(letters.sort().join(''),'AABBCCDD')
 assert.equal(w.word[4],'E')
 assert.deepEqual(phase,w.phase)
 assert.equal(q,w.q)
 assert.equal(2*w.taps[1]+w.taps[3],w.x)
 assert.equal(2*w.taps[5]+w.taps[6],w.y)
 assert.equal(q,table[w.x][w.y])
 wts[w.x][w.y]++
}
assert.deepEqual(wts,weights)
console.log('44 independent sign paths and 16 spelling populations OK')

// Independently compute all local relations by propagating equality supersets.
const obs=(w,d)=>[...w.taps,...w.phase.map(p=>p^d)].reduce((a,b,j)=>a+b*(2**j),0)
const z=new Uint8Array(1<<17)
for(const a of words)for(const b of words)for(const d of [0,1]){
 z[z.length-1-(obs(a,0)^obs(b,d))]|=1<<(d*2+(d^a.q^b.q))
}
for(let stride=1;stride<z.length;stride*=2)
 for(let m=0;m<z.length;m++)if(!(m&stride))z[m]|=z[m+stride]
const reps=new Map()
z.forEach((v,m)=>{if(!reps.has(v))reps.set(v,m)})
const cfg=m=>({t:m&127,s:m>>7})
for(const [v,m] of reps)assert.equal(e.measure(words,cfg(m)).mask,v)
console.log('All',z.length,'local masks, relation types',Array.from(reps.keys()).sort((a,b)=>a-b).join(', '))

function schedules(n,options,f,row=[]){
 if(n===0){f(row);return}
 for(const opt of options)schedules(n-1,options,f,[...row,opt])
}
// Direct equality of raw readings and final signs, without difference states.
let examined=0,panels=0
for(const n of [1,2])schedules(n,[...reps.values()],schedule=>{
 const record=new Map(),failed=new Set()
 function loop(depth,phase,s,q){
  if(depth===n){
   examined++
   const k=s+phase
   if(!record.has(k))record.set(k,q)
   const diff=q^record.get(k)
   if(diff)for(let r=0;r<(1<<n);r++)if(xor(diff&r))failed.add(r)
   return
  }
  for(const w of words)loop(depth+1,phase^w.q,s+(obs(w,phase)&schedule[depth])+'/',q+(w.q<<depth))
 }
 loop(0,0,'',0)
 for(let r=0;r<(1<<n);r++)assert.equal(!!e.solve(data,schedule.map(cfg),r).route,failed.has(r))
 panels++
})
console.log(panels,'representative panels of size 1–2,',examined,'direct record evaluations OK')

// Enumerate boundary histories instead of using propagation. Test all relations
// that include 00, even if unreachable from this particular grammar.
let requests=0
const distinct=new Map()
for(const n of [1,2,3,4])schedules(n,range(8).map(i=>2*i+1),masks=>{
 const z=e.prune(masks),live=Array(n).fill(0),diffs=[]
 if(n<=3)distinct.set(JSON.stringify(z.groups),z)
 for(let j=0;j<1<<(n-1);j++){
  const d=[0,...range(n-1).map(i=>(j>>i)&1),0]
  const path=range(n).map(i=>2*d[i]+d[i+1])
  if(!path.every((edge,i)=>masks[i]&(1<<edge)))continue
  path.forEach((edge,i)=>live[i]|=1<<edge)
  diffs.push((j<<1)^j)
 }
 assert.deepEqual(z.live,live)
 for(let r=0;r<(1<<n);r++){
  const valid=diffs.every(diff=>!xor(diff&r))
  assert.equal(valid,e.allowed(z.groups,r))
  assert.equal(valid,e.path(live,r)===null)
  requests++
 }
})
console.log(requests,'requests on all zero-preserving panels through 4 gates OK')

// Brute-force row functions and fixed-late witness populations.
for(const {groups,N,C} of distinct.values()){
 const n=groups.flat().length
 const tuples=[]
 schedules(n,range(4),xs=>tuples.push(xs))
 const rows=new Map()
 for(const x of tuples){
  const key=tuples.map(y=>groups.map(g=>g.reduce((u,i)=>u^table[x[i]][y[i]],0)).join('')).join('/')
  if(!rows.has(key))rows.set(key,new Array(tuples.length).fill(0))
  const row=rows.get(key)
  tuples.forEach((y,j)=>row[j]+=x.reduce((u,b,i)=>u*weights[b][y[i]],1))
 }
 assert.equal(BigInt(rows.size),N)
 assert.equal(BigInt(Math.max(...[...rows.values()].flat())),C)
}
console.log(distinct.size,'groupings through 3 gates, direct N and C OK')
const g=e.solve(data,e.fixture('mixed'),1)
console.log('Plate groups',g.groups.map(b=>b.map(i=>i+1).join(',')).join(' / '),'N',g.N.toString(),'C',g.C.toString())

