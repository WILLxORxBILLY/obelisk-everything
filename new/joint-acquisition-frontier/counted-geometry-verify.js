// Exact integer replay. Run: node counted-geometry-verify.js
"use strict";
const par=x=>{let p=0;for(;x;x&=x-1)p^=1;return p};
const out=[];
for(let r of [2,4,6,8,10])for(let twist of [0,1]){
 const N=1<<r,B=(a,b)=>par((a&0x555555)&(b>>1))^par((b&0x555555)&(a>>1)),
 q=x=>par((x&0x555555)&(x>>1))^(twist?((x&1)^((x>>1)&1)):0);
 const A=Array.from({length:N},(_,i)=>i).filter(q);
 const sigma=twist?-1:1;
 let stat={r,twist,q1:A.length,full:0,q0:new Set(),q1dist:new Set()};
 for(let d=1;d<N;d++){
  let full=0,part=0;for(let a=1;a<N;a++)if(B(a,d)){full++;if(q(a))part++}
  if(full!==N/2)throw Error("full");
  if(part!==N/4+(q(d)?-sigma*2**(r/2-1):0))throw Error("quadratic");
  stat.full=full;(q(d)?stat.q1dist:stat.q0).add(part)
 }
 out.push({...stat,q0:[...stat.q0],q1dist:[...stat.q1dist]})
}
const J=[22,41,73,134,97,146,148,104];
const B=(a,b)=>{let v=0;for(let i=0;i<8;i++)if((a>>i)&1)v^=J[i];return par(v&b)};
const q=x=>{let s=par(x);for(let i=0;i<8;i++)if(x>>i&1)s^=par(J[i]&x&~((1<<(i+1))-1));return s};
const A=Array.from({length:256},(_,i)=>i).filter(q),counts={};
for(let d=1;d<256;d++){
 const m=A.filter(a=>B(a,d)).length;
 counts[q(d)+":"+m]=(counts[q(d)+":"+m]??0)+1;
 if(m!==(q(d)?56:64))throw Error("native fixture");
}
if(A.length!==120||counts["1:56"]!==120||counts["0:64"]!==135)throw Error("native census");
// Exact inverse Fourier identity on an irregular integer panel.
const W=Array.from({length:256},(_,i)=>i?((i*i+3*i+1)%11):0);
const D=Array.from({length:256},(_,d)=>W.reduce((s,w,a)=>s+w*B(a,d),0));
for(let a=1;a<256;a++){
 const numerator=-2*D.reduce((s,x,d)=>s+x*(B(a,d)?-1:1),0);
 if(numerator!==256*W[a])throw Error("inverse");
}
console.log(JSON.stringify({canonical:out,native:{J,q1:A.length,counts},inverse:255},null,2));
