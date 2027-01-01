// Exact binary replay of continuation graph, half-defect and repair-price cases.
const assert=require('node:assert/strict');
for(const J of [[36,20,11,4,2,1],[22,41,73,134,97,146,148,104]]){
const d=J.length,N=1<<d,par=x=>{let p=0;while(x){p^=1;x&=x-1}return p},cov=Array.from({length:N},(_,a)=>J.reduce((z,j,i)=>z^(a>>i&1?j:0),0)),B=(a,b)=>par(cov[a]&b);
function span(list){let piv=Array(d).fill(0);for(let v of list){for(let i=d-1;i>=0;i--)if(v>>i&1){if(piv[i])v^=piv[i];else{piv[i]=v;break}}}let basis=piv.filter(Boolean),S=[0];for(let v of basis)S=S.concat(S.map(x=>x^v));return {basis,S}}
function price(W){let R=W.S.filter(x=>W.basis.every(y=>!B(x,y)));let r=W.basis.length,c=Math.log2(R.length),s=(r-c)/2;return {r,c,s,bits:r-s,R}}
let closure=0,repairs=0,free=0,paid=0,max=0;
for(let t=1;t<N;t++)for(let mask=0;mask<N;mask++){
let actors=Array.from({length:d},(_,i)=>1<<i).filter(a=>a&mask);
let reached=new Set([t]),queue=[t];for(let j=0;j<queue.length;j++)for(let a of actors){let x=queue[j]^(B(a,queue[j])?a:0);if(!reached.has(x)){reached.add(x);queue.push(x)}}
let graph=new Set(actors.filter(a=>B(a,t))),q=[...graph];for(let k=0;k<q.length;k++)for(let a of actors)if(B(a,q[k])&&!graph.has(a)){graph.add(a);q.push(a)}
let A=span(queue),G=span([t,...q]);assert.equal(A.S.length,G.S.length);assert(A.S.every(x=>G.S.includes(x)));closure++;
let before=price(G);for(let a of Array.from({length:d},(_,i)=>1<<i)){if(G.S.includes(a)||!G.basis.some(x=>B(a,x)))continue;let Wp=span([...G.basis,a]),after=price(Wp),defect=G.S.filter(x=>!G.S.includes(x^(B(a,x)?a:0))).length,radHit=before.R.some(x=>B(a,x));assert.equal(defect,G.S.length/2);assert.equal(after.bits-before.bits,radHit?0:1);assert.equal(after.s-before.s,radHit?1:0);repairs++;if(radHit)free++;else paid++;max=Math.max(max,defect)}
}
console.log({d,closure,repairs,free,paid,max});
}
