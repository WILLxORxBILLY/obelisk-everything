// Exact independent redraw on original 8; counts, not samples.
const rows=[22,41,73,134,97,146,148,104];
const bit=x=>{x^=x>>>16;x^=x>>>8;x^=x>>>4;return (0x6996>>>(x&15))&1};
function B(x,y){let r=0;for(let i=0;i<8;i++)if((x>>>i)&1)r^=bit(rows[i]&y);return r};
function q(x){let r=bit(x);for(let i=0;i<8;i++)if((x>>>i)&1)r^=bit(rows[i]&~((1<<(i+1))-1)&x);return r};
const M=Array.from({length:256},(_,i)=>i).filter(q);
let counts=Array(256).fill(0n);for(let i=0;i<8;i++)counts[1<<i]=1n;let denom=8n;let out=[];
function stats(t){let p=counts.filter(x=>x>0n);out.push({t,support:p.length,min:String(p.reduce((a,b)=>a<b?a:b)),max:String(p.reduce((a,b)=>a>b?a:b)),denom:String(denom)})}
stats(0);
for(let t=1;t<=3;t++){let res=Array(256).fill(0n);for(const a of M)for(const x of M)res[x^(B(a,x)?a:0)]+=counts[a]*counts[x];if(res.reduce((a,b)=>a+b,0n)!==denom*denom)throw Error("count");counts=res;denom*=denom;stats(t)}
let minover=999;
for(const x of M)for(const y of M)if(x!==y){const nx=M.filter(v=>v===x||B(x,v)),ny=new Set(M.filter(v=>v===y||B(y,v)));minover=Math.min(minover,nx.filter(v=>ny.has(v)).length)}
console.log(JSON.stringify({out,minover},null,2))