// Exact fault compass replay. Run node fault-curvature-verify.js.
"use strict";
const n=8,p=1000003,vs=[[27,58,68,80,14,81,9,42],[26,27,69,92,52,86,22,41],[34,53,72,67,36,28,20,89],[64,27,46,68,33,69,51,17],[14,83,15,48,16,29,20,82],[41,47,70,50,43,6,24,16],[91,3,39,19,45,73,46,58],[54,79,96,40,39,52,95,30],[15,38,96,21,47,1,23,30],[13,45,77,5,18,91,22,31],[9,66,33,2,21,88,76,11]],Q=[],index=new Map();for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)for(let k=j+1;k<n;k++)for(let l=k+1;l<n;l++){index.set([i,j,k,l].join(","),2*Q.length);Q.push([i,j,k,l])}let M=140;
const term=(i,j,k,l)=>{if(new Set([i,j,k,l]).size!==4)return [];let sg=1;if(i>j){[i,j]=[j,i];sg=-sg}if(k>l){[k,l]=[l,k];sg=-sg}if(i>k){[i,j,k,l]=[k,l,i,j]}let s=[i,j,k,l].sort((a,b)=>a-b),v=index.get(s.join(","));if(j===s[1])return [[v,sg]];if(j===s[2])return [[v,sg],[v+1,sg]];return [[v+1,sg]]};
const rows=v=>{let R=[];for(let j=0;j<n;j++)for(let k=j+1;k<n;k++){let row=new Array(M).fill(0);for(let i=0;i<n;i++)for(let l=0;l<n;l++)for(let [x,c] of term(i,j,l,k))row[x]+=c*v[i]*v[l];R.push(row)}return R};const mod=x=>(x%p+p)%p;function pow(x,k){let y=1;while(k){if(k&1)y=y*x%p;x=x*x%p;k=Math.floor(k/2)}return y}
function rank(R){const basis=new Map();for(let row of R){row=row.map(mod);for(let j=0;j<M;j++)if(row[j]){if(basis.has(j)){let a=row[j],b=basis.get(j);for(let k=j;k<M;k++)row[k]=mod(row[k]-a*b[k]);}else{let a=pow(row[j],p-2);for(let k=j;k<M;k++)row[k]=row[k]*a%p;basis.set(j,row);break}}if(basis.size===M)return M}return basis.size}
const matrices=vs.map(rows);let results=[];for(let i=0;i<vs.length;i++)for(let j=i+1;j<vs.length;j++){let r=rank(matrices.filter((_,k)=>k!==i&&k!==j).flat());if(r!==M)throw Error("rank");results.push([i,j,r])}
const pc=x=>{let c=0;for(;x;x&=x-1)c++;return c};let graph=[];
for(let k=4;k<=6;k++){const E=new Map();for(let i=0;i<k;i++)for(let j=i+1;j<k;j++)E.set(i*k+j,E.size);
const e=(i,j)=>1<<E.get(Math.min(i,j)*k+Math.max(i,j));let cycles=[];for(let a=0;a<k;a++)for(let b=a+1;b<k;b++)for(let c=b+1;c<k;c++)for(let d=c+1;d<k;d++){
const z=[e(a,b)|e(c,d),e(a,c)|e(b,d),e(a,d)|e(b,c)];cycles.push(z[0]|z[1],z[0]|z[2],z[1]|z[2]);}
let best=[Infinity,Infinity,Infinity,Infinity],count=1<<E.size;
for(let g=0;g<count;g++){let dist=Math.min(...cycles.map(c=>pc(c&g)));for(let i=1;i<=dist;i++)best[i-1]=Math.min(best[i-1],pc(g));}
graph.push({k,count,best})}
if(JSON.stringify(graph.map(x=>x.best))!==JSON.stringify([[2,3,5,6],[4,6,9,10],[8,9,14,15]]))throw Error("graph");
console.log(JSON.stringify({deletions:results,graph},null,2));
