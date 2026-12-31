'use strict';
const seq=(n,f=i=>i)=>Array.from({length:n},(_,i)=>f(i));
const xor=a=>a.reduce((x,y)=>x^y,0), sum=a=>a.reduce((x,y)=>x+y,0);
const weight=x=>{let n=0;while(x){x&=x-1;n++}return n};
const parity=x=>weight(x)&1, bit=(x,i)=>x>>i&1;
const hard=(flag,msg)=>{if(!flag)throw new Error(msg)};
function bank(rank){
 const F={E:seq(rank,i=>1<<i),U:[14,13,11,7,...seq(rank-4,i=>16<<i)]};
 const rows=rank===6?[36,20,11,4,2,1]:[22,41,73,134,97,146,148,104];
 const L=seq(1<<rank,x=>xor(rows.map((r,i)=>bit(x,i)*r)));
 const inv=[];L.forEach((w,j)=>inv[w]=j);
 hard(new Set(L).size===L.length,'Singular pairing');
 const B=(a,b)=>parity(L[a]&b),turn=(v,y)=>y^(v*B(v,y));
 const echo=(v,x,y)=>{
  const state=[y];
  for(const a of [v,x,v,v,x,v])state.push(turn(a,state.at(-1)));
  hard(state[6]===y,'restoration');
  const changes=seq(3,k=>+(state[k]!==state[k+1]));
  return {v,state,changes,delta:state[3]^y};
 };
 const trial=(f,x,y)=>{
   const lanes=F[f].map(v=>echo(v,x,y));
   const R=xor(lanes.map(r=>r.delta));
   const correction=B(L[x],y)*x ^ B(x,y)*L[x];
   const Y=R^correction;
   hard(Y===xor(lanes.map(({v})=>B(v,x)*B(v,y)*v)),'correction');
   return {x,y,lanes,R,correction,Y};
 };
 const reuse=(f,x,y)=>{
   const z=L[x],w=L[y],first=trial(f,x,y),again=trial(f,x,inv[first.Y]),diag=trial(f,x,x);
   hard(diag.Y===z&&first.Y===again.Y,'echo reuse');
   return {first,again,diag,z,w};
 };
 return {F,B,rank,L,inv,echo,trial,reuse,turn};
}
const banks={6:bank(6),8:bank(8)};

const queries=[[3,4,8],[21,3,12]];
function census(){
 // Each alternating triple pulls back to four faces with anchor 5.
 const t=[],pairs=[];
 for(let i=0;i<6;i++)for(let j=i+1;j<6;j++){
  pairs.push([i,j]);
  for(let k=j+1;k<5;k++)t.push([i,j,k,5]);
 }
 const bad=[],good=[];
 for(let d=0;d<1024;d++){
  const m=seq(6,i=>seq(6,j=>+(i===j)<<i));
  t.forEach((a,h)=>{
   if(bit(d,h))for(let i of a)for(let j of a)if(i!==j)for(let k of a)if(k!==j&&k!==i)m[i][j]^=1<<k;
  });
  function mul(x,y){
   let z=0;
   for(let a=0;a<6;a++)if(bit(x,a))for(let b=0;b<6;b++)if(bit(y,b))z^=m[a][b];
   return z;
  }
  const col=(x,j)=>{const y=1<<j,z=mul(x,y),w=mul(x,z);return {x,y,z,w,def:z^w}};
  const fail=x=>seq(6,j=>col(x,j)).find(r=>r.def);
  if(m.some((_,i)=>fail(1<<i)))continue;
  const flags=pairs.map(([i,j])=>fail((1<<i)|(1<<j)));
  const mask=sum(flags.map((f,i)=>Number(!!f)<<i));
  const witness=queries.map(([x,y,z])=>{const u=mul(x,y),v=mul(x,u);return [u,v,parity(z&(u^v))]});
  hard(!!mask===witness.some(r=>r[2]),'scalar verification');
  (mask?bad:good).push({d,flags,mask,mul,col,witness});
 }
 const costs=seq(16,()=>0);
 for(let i=0;i<32768;i++)if(bad.every(r=>r.mask&i))costs[weight(i)]++;
 hard(bad.length===20&&good.length===32&&costs[2]===0&&costs[3]===255,'candidate census');
 return {pairs,bad,good,costs};
}
const forms=census();

const routes={
 real:'Stable contacts',clone:'Equal external copy',swap:'Wrong last site',
 skip:'Missing middle',blank:'Blank first site',late:'Restored too early',
 dup:'Duplicate route',stop:'Stopped after A',drift:'Rerouted after pilots'
};
function pilot(n,f,mode,index,pin=false){
 const {F,B,L,inv,turn}=banks[n],unit=(1<<n)-1,t=inv[unit],h=pin?inv[16]:1,x=pin?16:t;
 const list=F[f].map((v,i)=>{
  const alt=F[f][(i+1)%n],fault=i===index?mode:'real';
  const a=fault==='blank'?0:fault==='dup'?alt:v;
  const b=fault==='skip'?0:x;
  const c=['swap','dup'].includes(fault)?alt:v;
  const sample=y=>{
   const r=turn(a,y),s=turn(b,r),w=turn(c,s);
   const back=turn(a,turn(b,turn(c,w)));
   hard(back===y,'reverse');
   const D=fault==='late'?[0,0,0]:[r^y,s^r,w^s];
   return {D,H:D.map(z=>+(z>0))};
  };
  const A=sample(t),C=mode==='stop'?null:sample(h),d=A.D[0],z=pin?A.D[2]:C?.D[2];
  return {i,v,A,C,d,z,m:pin?C?.H[1]:A.H[1],g:C?B(inv[d],z):null};
 });
 const union=xor(list.map(r=>r.d)), pass=mode==='stop'?null:union===unit&&list.every(r=>r.g&&r.m);
 const first=sum(list.map(r=>sum(r.A.H))),both=sum(list.map(r=>sum(r.A.H.map((v,j)=>v|(r.C?.H[j]||0)))));
 return {list,unit,t,h,x,first,both,pass,union};
}
