// Exact finite covariance and actual-original-eight actor replay.
"use strict";
const par=x=>{let p=0;for(;x;x&=x-1)p^=1;return p};
const out=[];for(let r of [4,6,8])for(let twist of [0,1]){
 const N=1<<r,B=(a,b)=>par((a&0x555555)&(b>>1))^par((b&0x555555)&(a>>1)),q=x=>par((x&0x555555)&(x>>1))^(twist?((x&1)^((x>>1)&1)):0),A=Array.from({length:N},(_,i)=>i).filter(q);let allowed={},qpair={};
 for(let a=1;a<N;a++){
  const fixed=A.filter(t=>t!==a&&!B(a,t));let candidates=[];
  for(let v=0;v<N;v++){if(v>(v^a))continue;if(fixed.every(t=>!B(t,v)))candidates.push(v)}
  if(r>=6&&(candidates.length!==1||candidates[0]!==0))throw Error("covariance");
  const k=q(a)+":"+candidates.length;allowed[k]=(allowed[k]??0)+1;
  const n=A.filter(v=>v<(v^a)&&q(v^a)).length;if(n!==(N-2*(twist?-1:1)*Math.sqrt(N))/8)throw Error("charge pairs");qpair[n]=(qpair[n]??0)+1;
 }
 out.push({r,twist,allowed,qpair});
}
const J=[22,41,73,134,97,146,148,104],B=(a,b)=>{let v=0;for(let i=0;i<8;i++)if(a>>i&1)v^=J[i];return par(v&b)},q=x=>{let z=par(x);for(let i=0;i<8;i++)if(x>>i&1)z^=par(J[i]&x&~((1<<(i+1))-1));return z};
const T=(t,x)=>x^(B(t,x)?t:0),apply=(w,x)=>w.reduce((p,t)=>T(t,p),x);
const acts=Array.from({length:8},(_,i)=>1<<i),queue=[1],prev=new Map([[1,[]]]);
for(let i=0;i<queue.length;i++){let x=queue[i];for(let a of acts){let y=T(a,x);if(!prev.has(y)){prev.set(y,[...prev.get(x),a]);queue.push(y)}}}
let hist={},checks=0;
for(let [t,w] of prev){if(!q(t))throw Error("charge");hist[w.length]=(hist[w.length]??0)+1;
 const turn=[...w.slice().reverse(),1,...w];
 for(let x=0;x<256;x++){if(apply(turn,x)!==T(t,x))throw Error("conjugation");checks++}
}
if(queue.length!==120||checks!==30720)throw Error("orbit size");
console.log(JSON.stringify({canonical:out,actual:{hist,checks,maxDepth:Math.max(...Array.from(prev.values(),w=>w.length))}},null,2));
