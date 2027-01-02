const parity=x=>{let p=0;while(x){p^=1;x&=x-1}return p},basis=xs=>{let h=[];for(let x of xs){while(x){let i=31-Math.clz32(x);if(h[i])x^=h[i];else{h[i]=x;break}}}return h.filter(Boolean)},span=xs=>{let s=[0];for(let x of basis(xs))s=s.concat(s.map(y=>x^y));return s};
function Bf(J){return (x,y)=>parity(J.reduce((a,r,i)=>a^((x>>i&1)?r:0),0)&y)}
function test(J,K){let n=J.length,N=1<<n,B=Bf(J),Kset=new Set(span(K)),P=Array.from({length:N},(_,i)=>i).filter(a=>K.every(k=>!B(a,k)));
let ids=Array(N).fill(-1),orbits=[];
for(let x=0;x<N;x++)if(ids[x]<0){let q=[x];ids[x]=orbits.length;for(let i=0;i<q.length;i++)for(let a of P){let y=q[i]^(B(a,q[i])?a:0);if(ids[y]<0){ids[y]=ids[x];q.push(y)}}orbits.push(q)}
const sig=x=>K.reduce((s,a,j)=>s|B(x,a)<<j,0);
const expected=new Map;for(let x=0;x<N;x++){let k=Kset.has(x)?"fixed:"+x:"other:"+sig(x);if(expected.has(k)&&expected.get(k)!==ids[x])throw Error('split');expected.set(k,ids[x])}
if(expected.size!==orbits.length)throw Error('merge');
let r=basis([...Kset].filter(a=>K.every(b=>!B(a,b)))).length,k=K.length;
let formula=(1<<k)+((n-k===r)?(1<<k)-(1<<(k-r)):(1<<k));
if(formula!==orbits.length)throw Error('formula');return {k,r,orbits:orbits.length,sizes:orbits.map(x=>x.length)}
}
const maps=[2,1,8,4],J8=[22,41,73,134,97,146,148,104];let reps=new Map([["0",[]]]);
for(let x=1;x<16;x++)for(let K of [...reps.values()]){let b=basis([...K,x]);reps.set(span(b).sort((a,b)=>a-b).join(','),b)}
let counts=0;for(let K of reps.values()){test(maps,K);counts++}
let seed=873;function rnd(){seed=(Math.imul(1664525,seed)+1013904223)>>>0;return (seed>>>8)&255}for(let i=0;i<250;i++)test(J8,basis(Array.from({length:i%9},rnd)));
console.log({allRank4Subspaces:counts,J8Sample:250,onePair:test([2,1],[1]),J8QuaternionicBlock:test(J8,[1,2,6,33]),coisotropicExample:test(J8,basis([1,2,4,8,16,32,64]))})
