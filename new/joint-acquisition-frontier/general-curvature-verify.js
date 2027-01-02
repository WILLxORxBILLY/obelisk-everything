// Exact modular curvature compass replay; all arithmetic below integer-safe.
"use strict";
const out=[];for(let n=4;n<=9;n++){let Q=[],index=new Map();for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)for(let k=j+1;k<n;k++)for(let l=k+1;l<n;l++){index.set([i,j,k,l].join(","),2*Q.length);Q.push([i,j,k,l])}let M=2*Q.length,p=1000003;
const term=(i,j,k,l)=>{if(new Set([i,j,k,l]).size!==4)return [];let sg=1;if(i>j){[i,j]=[j,i];sg=-sg}if(k>l){[k,l]=[l,k];sg=-sg}if(i>k){[i,j,k,l]=[k,l,i,j]}let s=[i,j,k,l].sort((a,b)=>a-b),v=index.get(s.join(","));if(j===s[1])return [[v,sg]];if(j===s[2])return [[v,sg],[v+1,sg]];return [[v+1,sg]]};
const rows=v=>{let R=[];for(let j=0;j<n;j++)for(let k=j+1;k<n;k++){let row=new Array(M).fill(0);for(let i=0;i<n;i++)for(let l=0;l<n;l++)for(let [x,c] of term(i,j,l,k))row[x]+=c*v[i]*v[l];R.push(row)}return R};
const mod=x=>(x%p+p)%p;function pow(x,k){let y=1;while(k){if(k&1)y=y*x%p;x=x*x%p;k=Math.floor(k/2)}return y}
const basis=new Map();function add(row){row=row.map(mod);for(let j=0;j<M;j++)if(row[j]){if(basis.has(j)){let a=row[j],b=basis.get(j);for(let k=j;k<M;k++)row[k]=mod(row[k]-a*b[k]);}else{let a=pow(row[j],p-2);for(let k=j;k<M;k++)row[k]=row[k]*a%p;basis.set(j,row);return true}}return false}
let z=1234567+n;let vs=[],ranks=[];let c=n*(n-3)/2,min=1;while(min*c-min*(min-1)/2<M)min++;
for(let t=0;t<min;t++){let v=Array.from({length:n},()=>{z=(1664525*z+1013904223)>>>0;return 1+z%97});vs.push(v);rows(v).forEach(add);ranks.push(basis.size)}
if(basis.size!==M)throw Error("rank "+n);
out.push({n,M,min,ranks,vs});
}console.log(JSON.stringify(out,null,2));