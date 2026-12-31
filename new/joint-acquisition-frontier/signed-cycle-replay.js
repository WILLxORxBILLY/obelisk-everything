// Exact signed-permutation replay: F18 grades with local braid and signed cycle.
const assert=(c,m)=>{if(!c)throw Error(m||'assertion failed')};
const id=m=>Array.from({length:m},(_,i)=>i+1);
const compose=(a,b)=>b.map(x=>Math.sign(x)*a[Math.abs(x)-1]);
const key=a=>a.join(',');
const equal=(a,b)=>key(a)===key(b);
function actors(m,s){return s.map((v,i)=>{let a=id(m),p=(i+m-1)%m;a[p]=v*(i+1);a[i]=v*(p+1);return a})}
function check(m,s){let a=actors(m,s),I=id(m);for(let i=0;i<m;i++){assert(equal(compose(a[i],a[i]),I));for(let j=0;j<m;j++)if(i!==j){let adjacent=(i+1)%m===j||(j+1)%m===i;if(adjacent){assert(equal(compose(a[i],compose(a[j],a[i])),compose(a[j],compose(a[i],a[j]))))}else assert(equal(compose(a[i],a[j]),compose(a[j],a[i])))}}}
let total=0;for(let m=4;m<=10;m+=2)for(let mask=0;mask<1<<m;mask++){check(m,Array.from({length:m},(_,i)=>mask>>i&1?-1:1));total++;}
function all(m,twist){let s=Array(m).fill(1);if(twist)s[0]=-1;let g=actors(m,s),I=id(m),seen=new Map([[key(I),I]]),todo=[I];for(let j=0;j<todo.length;j++)for(let a of g){let v=compose(a,todo[j]),k=key(v);if(!seen.has(k)){seen.set(k,v);todo.push(v)}}
 let f=new Map();for(let v of todo){assert(v.reduce((z,x)=>z*Math.sign(x),1)===1);let p=key(v.map(Math.abs));f.set(p,(f.get(p)||0)+1)}let vals=[...new Set(f.values())];assert(vals.length===1);return{m,twist,groupOrder:todo.length,permutations:f.size,fibreSize:vals[0]}}
let rows=[];for(let m of [4,6])for(let twist of [false,true]){let a=all(m,twist);assert(a.fibreSize===(twist?2**(m-1):1));rows.push(a)}
console.log(JSON.stringify({localRelationsAllSigningsTested:total,groupEnumeration:rows},null,2));
