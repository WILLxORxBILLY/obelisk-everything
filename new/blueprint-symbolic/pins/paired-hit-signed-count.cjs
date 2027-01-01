
const assert=require('node:assert/strict');
// Counts of labeled prefixes by inversion parity. Counts 0,1,2; P=true initially hitting.
// All active pairs have bilinear comparison 1 except self. A single stationary E at even cut m is optional in model.
const sum=c=>c.reduce((a,b)=>a+b,0);
const can=(c,P,i)=>c[i]<2&&((+P[i])^(sum(c)%2)^(c[i]%2))===1;
const flip=(pair,b)=>b?[pair[1],pair[0]]:pair;
function planner(P,m) {
 const np=P.filter(Boolean).length,nn=P.length-np, memo=new Map();
 function groups(c,T){const z=[0,0,0,0];for(let i=0;i<c.length;i++)if(c[i]<2)z[(T[i]?0:2)+c[i]]++;return z}
 function countByProfile(c,e,T=P){
  // Sort P before N; invert only pairs of odd counts that cross.
  let neg=0,b=0;for(let i=0;i<c.length;i++)if(c[i]===1){if(T[i])b^=neg%2;else neg++}
  return flip(agg(groups(c,T),e),b);
 }
 function agg(z,e){
  const key=z.join(',')+':'+e;if(memo.has(key))return memo.get(key);
  const [u,o,v,w]=z;
  const c=[...Array(u).fill(0),...Array(o).fill(1),...Array(np-u-o).fill(2),...Array(v).fill(0),...Array(w).fill(1),...Array(nn-v-w).fill(2)], T=c.map((_,i)=>i<np);
  const k=sum(c);let out=[0n,0n];
  function phase(k,e){return m===null?e===0:e===0?k<=m:k>=m}
  function add(x){out[0]+=x[0];out[1]+=x[1]}
  if(phase(k,e)){
   if(k===0&&e===0)out=[1n,0n];
   if(m!==null&&k===m&&e===1)add(countByProfile(c,0,T));
   // active predecessor cannot cross the reserved position without E
   if(k>0&&!(m!==null&&e===1&&k===m)){
    for(let j=0;j<c.length;j++)if(c[j]){
     const d=c.map((x,i)=>x-(i===j));if(!phase(k-1,e)||!can(d,T,j))continue;
     add(flip(countByProfile(d,e,T),sum(d.slice(j+1))%2));
    }
   }
  }
  memo.set(key,out);return out
 }
 return {countByProfile,memo};
}
function exact(P,m){
 const memo=new Map();
 function count(c,e){let key=c.join('')+':'+e;if(memo.has(key))return memo.get(key);let k=sum(c),out=[0n,0n];
  function phase(k,e){return m===null?e===0:e===0?k<=m:k>=m}
  function add(x){out[0]+=x[0];out[1]+=x[1]}
  if(phase(k,e)){
   if(k===0&&e===0)out=[1n,0n];
   if(m!==null&&k===m&&e===1)add(count(c,0));
   if(k>0&&!(m!==null&&e===1&&k===m))for(let j=0;j<c.length;j++)if(c[j]){
    const d=c.map((v,i)=>v-(i===j));if(!phase(k-1,e)||!can(d,P,j))continue;
    add(flip(count(d,e),sum(d.slice(j+1))%2));
   }
  }
  memo.set(key,out);return out
 }
 return count
}
let tested=0,aggStates=0;
for(let n=1;n<=8;n++)for(let np=0;np<=n;np++){
 // interleave both classes; exercise noncanonical order
 let P=Array.from({length:np},()=>true).concat(Array(n-np).fill(false));
 P.sort((a,b)=>0);let pat=[];for(let i=0,j=0;i<np||j<n-np;){if(i<np){pat.push(true);i++}if(j<n-np){pat.push(false);j++}}P=pat;
 for(const m of [null,2*Math.floor(n/2)]){
  const g=planner(P,m), native=exact(P,m);
  for(let i=0;i<3**n;i++){let v=i,c=P.map(()=>{let x=v%3;v=Math.floor(v/3);return x});for(const e of m===null?[0]:[0,1]){
   let x=g.countByProfile(c,e),y=native(c,e);assert.deepEqual(x,y);tested++;
   // sign symmetry
   if(P.some((p,j)=>c[j]===1&&P.some((q,l)=>q===p&&l!==j&&c[l]===1)))assert.equal(x[0],x[1]);
  }}
  aggStates+=g.memo.size
 }
}
const fix=planner([true,false,true,false],4);
const full=fix.countByProfile([2,2,2,2],1);
assert.deepEqual(full,[28n,16n]);
let gradeCounts=new Map(),live=0;
const isTrap=c=>c[0]===2&&c[2]===2&&c[1]!==1&&c[3]!==1&&(c[1]===0||c[3]===0);
const grades=[36,96,67,99];
for(let i=0;i<81;i++){let v=i,c=grades.map(()=>{let x=v%3;v=Math.floor(v/3);return x});if(isTrap(c))continue;
 for(let e of [0,1]){let pair=fix.countByProfile(c,e),g=grades.reduce((a,b,j)=>a^(c[j]===1?b:0),128);let total=pair[0]+pair[1];if(!total)continue;live+=Number(pair[0]>0n)+Number(pair[1]>0n);gradeCounts.set(g,(gradeCounts.get(g)||0)+Number(total))}
}
assert.equal(live,85);assert.equal(gradeCounts.get(128),59);assert.equal([...gradeCounts.values()].reduce((a,b)=>a+b),231);
console.log(JSON.stringify({tested,aggStates,fixtureAggregateMemo:fix.memo.size,full:full.map(String),live,gradeCounts:[...gradeCounts].sort((a,b)=>a[0]-b[0])},null,2));
