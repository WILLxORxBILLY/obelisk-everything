const assert=require('node:assert/strict');
const pc=x=>{let n=0;while(x){x&=x-1;n++}return n};
function model(N){const star=N-1,id=[...Array(N).keys()];
 const eb=(a,b)=>1<<((Math.max(a,b)*(Math.max(a,b)-1))/2+Math.min(a,b));
 function apply(w){let at=[...id],k=0;for(const i of w){k^=eb(at[i],at[star]);[at[i],at[star]]=[at[star],at[i]]}return {at,k}}
 const edge=(a,b)=>[a,b];
 function pair(x,y){
  const common=x.find(a=>y.includes(a));if(common!==undefined){const A=x.find(v=>v!==common),B=y.find(v=>v!==common),C=common;return [A,B,A,C,A,B,A,C]}
  const t=[x[0],y[0]];return [...pair(x,t),...pair(t,y)]
 }
 function emit(ordinary){
  const adjacent=Array.from({length:star},()=>[]),tree=new Set(),parent=Array(star).fill(-2),order=[],roots=[],slots=Array.from({length:star},()=>[]);
  for(const [i,[a,b]] of ordinary.entries()){adjacent[a].push([b,i]);adjacent[b].push([a,i])}
  for(let u=0;u<star;u++)if(parent[u]===-2){parent[u]=-1;roots.push(u);let queue=[u];for(let i=0;i<queue.length;i++){let v=queue[i];order.push(v);for(const [x,j] of adjacent[v])if(parent[x]===-2){parent[x]=v;tree.add(j);queue.push(x)}}}
  for(const [j,e] of ordinary.entries())if(!tree.has(j))slots[e[0]].push(e);
  let pairs=[],left=[];
  for(const u of order.reverse()){
   let a=slots[u];while(a.length>=2)pairs.push([a.pop(),a.pop()]);
   if(parent[u]>=0){let e=[u,parent[u]];if(a.length)pairs.push([a.pop(),e]);else slots[parent[u]].push(e)}
   else if(a.length)left.push(a.pop())
  }
  assert.equal(left.length%2,0);const odd=left.length;
  while(left.length)pairs.push([left.pop(),left.pop()]);
  let k=0,w=[];for(const [a,b] of ordinary)k^=eb(a,b)^eb(a,star)^eb(b,star);
  for(const [a,b] of pairs)w.push(...pair(a,b));
  const check=apply(w);assert.equal(check.at.join(),id.join());assert.equal(check.k,k);assert.ok(w.length<=4*ordinary.length+4*odd);
  return {w,odd}
 }
 return {apply,emit,eb}
}
let cases=0,maxRatio=0;
for(let N=4;N<=7;N++){const m=model(N),edges=[];for(let a=0;a<N-1;a++)for(let b=a+1;b<N-1;b++)edges.push([a,b]);
 for(let x=0;x<1<<edges.length;x++)if(pc(x)%2===0){let g=edges.filter((_,i)=>x>>i&1),{w}=m.emit(g);cases++;if(g.length)maxRatio=Math.max(maxRatio,w.length/g.length)}
}
const m=model(5),root='0,1,2,3,4:0',dist=new Map([[root,0]]),q=[{at:[0,1,2,3,4],k:0,w:''}];let hist={},max=0,far=[];
for(let i=0;i<q.length;i++){let {at,k,w}=q[i];max=Math.max(max,w.length);
 if(at.join()==='0,1,2,3,4'){hist[w.length]=(hist[w.length]||0)+1;if(w.length===12)far.push({w,k})}
 for(let a=0;a<4;a++){let v=[...at],l=k^m.eb(v[a],v[4]);[v[a],v[4]]=[v[4],v[a]];let key=v.join()+':'+l;if(!dist.has(key)){dist.set(key,w.length+1);q.push({at:v,k:l,w:w+'ABCD'[a]})}}
}
assert.equal(q.length,3840);assert.equal(max,12);assert.equal(hist[8],12);assert.equal(hist[10],18);assert.equal(hist[12],1);
const example=m.apply([...('ABCABDCBDACD')].map(a=>'ABCD'.indexOf(a)));assert.equal(example.k,1023);assert.equal(example.at.join(),'0,1,2,3,4');
console.log(JSON.stringify({cases,maxRatio,states:q.length,diameter:max,identityDistances:hist,far,example},null,2))
