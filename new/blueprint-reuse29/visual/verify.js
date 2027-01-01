'use strict'
const fs=require('fs'),assert=require('assert').strict
const html=fs.readFileSync('index.html','utf8'),d=JSON.parse(html.split('const D=')[1].split(';\n')[0])
const {closed,W,E,U,Travel,menu,options,adj,rank,action,active,policy,test,interval}=require('./atlas.js').model(d)
assert.equal(W.length,81)
assert.equal(E.filter(e=>e.raw.length===1).length,402)
assert.equal(E.filter(e=>e.raw.length===3).length,180)
assert.equal(adj.flat().length,1164)
const seen=new Set([0]),q=[[0,0]]
for(let [x,r] of q)for(let id of adj[x]){
  let e=E[id]
  if(e.raw.length>1)continue
  let y=e.x===x?e.y:e.x,b=r^action(e,[0,0,0]),k=2**24*y+b
  if(!seen.has(k)){q.push([y,b]);seen.add(k)}
}
assert.equal(seen.size,d.lift)
assert.equal(d.lift,162)
let returns=[],num=0
for(let [k,v] of menu.entries()){
 let w=new Travel()
 for(let [i,t] of v.steps.entries()){
  w.append(t.id,t.c)
  assert.equal(w.v,v.vertices[i+1]);num++
  if(k<24)assert.equal(w.fresh,d.a.witnesses.find(x=>x.bit===k).trace[i+1])
 }
 if(k<24){assert.equal(w.bound,0);assert.equal(w.fresh,1<<k);returns.push(w.fresh)}
 if(k>=24&&k<=26)assert.equal(w.fresh,d.examples[k-24].raw)
 if(k===27)assert.equal(w.fresh,0)
 if(k>=28){
   let delta=d.alts.reduce((z,alt,j)=>z|(v.steps.reduce((b,s)=>b^Number(alt.includes(s.id)),0)<<j),0)
   assert.equal(delta,d.defects[k-28].differences)
 }
 while(w.hist.length)w.undo()
 assert.deepEqual([w.bound,w.fresh,w.v,w.saved.size,w.work],[0,0,0,0,v.steps.length*12])
}
assert.equal(rank(returns),24)
let pairCount=0
for(let e of E.filter(t=>t.raw.length===3)){
 let pre=d.paths[e.x]
 for(let c of options)for(let f of options){
   let w=new Travel()
   for(let i=1;i<pre.length;i++){
     let a=adj[pre[i-1]].find(id=>[E[id].x,E[id].y].includes(pre[i]))
     w.append(a,[0,0,0])
   }
   const orig=w.fresh
   w.append(e.id,c);w.append(e.id,f)
   assert.equal(w.bound,orig);assert.equal(w.fresh,orig^action(e,c)^action(e,f))
   w.undo();assert.deepEqual(w.saved.get(e.id),c);w.undo()
   assert.deepEqual([w.bound,w.fresh,w.saved.size],[orig,orig,0]);pairCount++
 }
 for(let [level,k] of [['all',27],['a',9],['full',1]]){
   let {rows,n}=test(e.id,options.at(-1),level)
   assert.equal(n,k)
   assert.equal(rows.reduce((z,a)=>z+a.fresh,0),27*n)
   assert.equal(rows.reduce((z,a)=>z+a.same,0),n)
   assert.equal(rows[0].same,n);assert.equal(rows[0].mask,0)
 }
}
for(let p of d.a.profiles)assert.equal(active(p.mask),p.fresh)
d.a.policy_path.forEach((p,i)=>assert.equal(policy(i),p.rank))
assert.deepEqual(d.levels,[[3,577,1,268,268],[4,2904,18,51,319],[5,19206,738,3,322]])
for(let x=1;x<=8;x++)for(let u=0;u<=1;u++)for(let v=0;v<=1;v++){
 let t=interval(u,v,x)
 assert.equal(t.retained.length,1-u*v)
 if(t.retained.length)assert.equal(t.retained[0],1-u+v)
 assert.equal(t.fresh,(u?1:2)*(v?1:2))
}
console.log('Unique lift 162, 31 routes, '+num+' forward actions and inverses, 24 unit returns')
console.log(pairCount+' ordered pairs across 180 optional links, 540 conditioned distributions')
console.log('16 family ranks, 29 policy ranks, cumulative ranks 268, 319, 322, 3 separating pentagons')
console.log('32 shifted interval cases and independent-stop controls')


for(let j of [0,1,2]){
  let e=closed(j)
  assert.equal(e.mask,[0xC0C0C0,0xC0C080,0xC0C000][j])
  assert.equal(e.back,0)
}
for(let i=0;i<3;i++)for(let j=0;j<3;j++)for(let k=0;k<3;k++){
  let a=closed(i).mask,b=closed(j).mask,c=closed(k).mask
  // Left second tap pinned to zero and right first tap pinned to one after baseline removal
  let pass=!!(a>>7&1)&&!(b>>6&1)
  pass=pass&&!!((a^c)>>6&1)&&!((b^c)>>7&1)
  assert.equal(pass,i<=1&&j>=1&&i*(j-1)===0&&k===j-i)
}
console.log('27 graph-to-interval triples, all four-link returns and inverse checks')
