const assert=require('node:assert/strict');
const n=4,N=1<<n,ALL=(1<<N)-1,raw=Array.from({length:n},(_,j)=>Array.from({length:N},(_,x)=>(x>>j)&1).reduce((a,b,i)=>a|(b<<i),0)),q=(raw[0]&raw[2])^(raw[1]&raw[3]);
let aff=Array.from({length:1<<(n+1)},(_,m)=>raw.reduce((a,b,j)=>a^(((m>>j)&1)?b:0),(m>>n)&1?ALL:0));
let vals=Array.from({length:N},(_,m)=>raw.reduce((a,b,j)=>a^(((m>>j)&1)?b:0),0));
const sets=[1],seen=new Set(sets);for(let i=0;i<sets.length;i++){let W=sets[i],v=Array.from({length:N},(_,j)=>j).filter(j=>W>>j&1);for(let x=1;x<N;x++)if(!(W>>x&1)){let t=W;for(let y of v)t|=1<<(x^y);if(!seen.has(t)){sets.push(t);seen.add(t)}}}
let pass=0,fail=0,products=0;
for(const L of sets){let vs=Array.from({length:N},(_,j)=>j).filter(j=>L>>j&1),bank=[...new Set(vs.flatMap(v=>aff.map(a=>a^(raw[0]&vals[v]))))],known=new Set(bank);
 assert.ok(!known.has(q));let found=false;outer:for(let i=0;i<bank.length;i++)for(let j=i;j<bank.length;j++){products++;if(known.has(q^(bank[i]&bank[j]))){found=true;break outer}}
 let expected=vs.some(v=>v>>2&1);assert.equal(found,expected);if(found)pass++;else fail++;
}
console.log(JSON.stringify({subspaces:sets.length,oneFurtherProduct:pass,twoNecessary:fail,pairsExamined:products},null,2))
