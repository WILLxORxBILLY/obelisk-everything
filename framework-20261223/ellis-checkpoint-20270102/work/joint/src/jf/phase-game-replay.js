// K4 exact target-relative character coset occupancy.
const assert=(c,m)=>{if(!c)throw Error(m||'assertion failed')};
const canon=w=>{w=w.map(x=>(x+4)%4);let v=w.map(x=>(x+2)%4);return w.join('')<=v.join('')?w:v};
const add=(a,b)=>canon(a.map((x,i)=>(x+b[i])%4));
function subgroup(gs){let S=new Map([['000',[0,0,0]]]),q=[[0,0,0]];for(let i=0;i<q.length;i++)for(let g of gs){let w=add(q[i],g),k=w.join('');if(!S.has(k)){S.set(k,w);q.push(w)}}return [...S.values()]}
function reach(schedule){let S=new Map([['000',[0,0,0]]]);for(let signs of schedule){let T=new Map(S);for(let w of S.values())for(let j=0;j<3;j++)for(let s of signs){let v=w.slice();v[j]+=s;v=canon(v);T.set(v.join(''),v)}S=T}return [...S.values()]}
function occupancy(S,H){let cnt=new Map();for(let w of S){let key=H.map(h=>add(w,h).join('')).sort()[0];cnt.set(key,(cnt.get(key)||0)+1)}return Math.max(...cnt.values())}
let targets=[['root-relative parity',[[2,0,0]]],['half summed phase',[[1,1,1]]],['one full relative phase',[[1,0,0]]],['two-position phase difference',[[1,3,0]]],['all parity labels',[[2,0,0],[0,2,0]]],['two full relative phases',[[1,0,0],[0,1,0]]],['all relative phases',[[1,0,0],[0,1,0],[0,0,1]]]];
let results=targets.map(([name,gs])=>{let H=subgroup(gs),F=[],C=[],M=[];for(let t=0;t<=5;t++){F.push(occupancy(reach(Array.from({length:t},()=>[1])),H));C.push(occupancy(reach(Array.from({length:t},()=>[1,-1])),H));let arr=[];for(let p=0;p<=t;p++)arr.push(occupancy(reach([...Array.from({length:p},()=>[1]),...Array.from({length:t-p},()=>[-1])]),H));M.push(Math.max(...arr))}return{name,targetClasses:H.length,forwardNumerators:F,mixedNumerators:M,coherentNumerators:C,exact:[F.indexOf(H.length),M.indexOf(H.length),C.indexOf(H.length)]}});
assert(results[1].exact[0]===3&&results[4].exact[0]===2);
console.log(JSON.stringify(results,null,2));
