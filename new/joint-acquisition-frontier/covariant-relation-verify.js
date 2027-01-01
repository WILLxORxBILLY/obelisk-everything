// Exact rank-eight signed-pair orbit and Pareto replay.
"use strict";
const J=[22,41,73,134,97,146,148,104],par=x=>{let s=0;for(;x;x&=x-1)s^=1;return s},B=(a,b)=>{let v=0;for(let i=0;i<8;i++)if(a>>i&1)v^=J[i];return par(v&b)},q=x=>{let z=par(x);for(let i=0;i<8;i++)if(x>>i&1)z^=par(J[i]&x&~((1<<(i+1))-1));return z};
const T=(t,x)=>x^(B(t,x)?t:0),acts=Array.from({length:8},(_,i)=>1<<i),enc=(a,v)=>256*a+Math.min(v,v^a);
const seen=new Set(),orbits=[],supports=[];
for(let a=1;a<256;a++)for(let v=0;v<256;v++){
 if(v>(v^a))continue;let k=enc(a,v);if(seen.has(k))continue;let qu=[k],directions=new Set(),s=new Set(),patterns=new Set(),freq=new Map();seen.add(k);
 for(let i=0;i<qu.length;i++){let g=qu[i],d=g>>8,w=g&255;directions.add(d);s.add(w);s.add(w^d);freq.set(d,(freq.get(d)??0)+1);patterns.add(q(d)+":"+ (q(w)+q(w^d))+":"+(w===0?1:0));
  for(let t of acts){let g2=enc(T(t,d),T(t,w));if(!seen.has(g2)){seen.add(g2);qu.push(g2)}}
 }
 if(patterns.size!==1||new Set(freq.values()).size!==1||directions.size!==(q(a)?120:135))throw Error("orbit classification");
 orbits.push({pattern:[...patterns][0],pairs:qu.length,directions:directions.size,perDir:qu.length/directions.size,sectorUnion:s.size,rep:[a,v]});supports.push(s)
}
if(seen.size!==32640||orbits.length!==8)throw Error("partition");
let opts=[];
for(let i=0;i<orbits.length;i++)for(let j=0;j<orbits.length;j++)if(orbits[i].pattern.startsWith("1:")&&orbits[j].pattern.startsWith("0:")){
 opts.push({i,j,pairs:orbits[i].pairs+orbits[j].pairs,sectors:new Set([...supports[i],...supports[j]]).size})
}
const pareto=opts.filter(x=>!opts.some(y=>y.pairs<=x.pairs&&y.sectors<=x.sectors&&(y.pairs<x.pairs||y.sectors<x.sectors)));
if(JSON.stringify(pareto.map(x=>[x.pairs,x.sectors]))!==JSON.stringify([[255,256],[3900,121],[7140,120]]))throw Error("frontier");
console.log(JSON.stringify({total:seen.size,orbits,opts,pareto},null,2));
