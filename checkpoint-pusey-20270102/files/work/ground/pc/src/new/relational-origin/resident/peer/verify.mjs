import assert from 'node:assert/strict';
const pop=x=>{let c=0;while(x){c++;x&=x-1}return c}; const p=x=>pop(x)&1;
function frames(r){
 const out=[];
 function go(a){if(a.length===r){out.push(a);return}
  for(let v=a.length?a[a.length-1]+1:1;v<2**r;v++)if(p(v)&&a.every(w=>!p(v&w)))go([...a,v]);}
 go([]);return out;
}
const C=(F,x,y,z)=>F.reduce((s,v)=>s^(p(x&v)&p(y&v)&p(z&v)),0);
const E=[1,2,4,8],U=[14,13,11,7],maskResults={};
for(let k=1;k<=3;k++){
 const Q=k===2?[[1,2],[1,4]]:[[1,2],[4,8]], rows=[];
 for(let m=1;m<15;m++)if(pop(m)===k){
  const ans=F=>Q.map(([x,y])=>F.reduce((s,v,i)=>s^((m>>i&1)*p(x&v)*p(y&v)),0)).join('');
  const e=ans(E),u=ans(U);assert.equal(e,'00');assert.notEqual(u,'00');rows.push([m,e,u]);
 }
 for(let x=0;x<16;x++)for(let y=0;y<16;y++){
  const f=F=>new Set(rows.map(([m])=>F.reduce((s,v,i)=>s^((m>>i&1)*p(x&v)*p(y&v)),0)));
  const a=f(E),b=f(U);assert([...a].some(z=>b.has(z)));
 }
 maskResults[k]=rows;
}
let sep=0;for(let x=0;x<16;x++)for(let y=0;y<16;y++)for(let z=0;z<16;z++){
 const v=[x,y,z].map(t=>((p(t&9))|(p(t&10)<<1)|(p(t&12)<<2)));
 const det=Number(v.every(Boolean)&&new Set(v).size===3&&(v[0]^v[1]^v[2])!==0);
 const d=C(E,x,y,z)^C(U,x,y,z);assert.equal(d,det);sep+=d;
}assert.equal(sep,1344);
const F4=frames(4),F5=frames(5),F6=frames(6);assert.deepEqual([F4.length,F5.length,F6.length],[2,6,32]);
const Q5=[[1,2,4],[1,2,8],[1,4,8],[2,4,8]];
const words=F5.map(f=>Q5.reduce((s,[x,y,z],i)=>s|(C(f,x,y,z)<<i),0)).sort((a,b)=>a-b);assert.deepEqual(words,[0,1,2,4,8,15]);
const diff=[];for(let i=0;i<words.length;i++)for(let j=i+1;j<words.length;j++)diff.push(words[i]^words[j]);
assert.deepEqual(diff.sort((a,b)=>a-b),Array.from({length:15},(_,i)=>i+1));
const ad=F5.map(f=>{const x=C(f,1,2,4);return x?'1'+C(f,1,2,8):'0'+C(f,3,4,8)+C(f,5,2,8)});assert.equal(new Set(ad).size,6);
const Q6=[[1,2,4],[3,5,8],[3,5,16],[3,9,17],[5,9,17]],codes=F6.map(f=>Q6.map(q=>C(f,...q)).join(''));
assert.equal(new Set(codes).size,32);
console.log(JSON.stringify({maskResults,distinguishingCubeTriples:sep,frameCounts:[F4.length,F5.length,F6.length],fiveDefects:words,fiveAdaptiveCodes:ad,sixPanel:Q6,sixCodes:codes},null,2));
