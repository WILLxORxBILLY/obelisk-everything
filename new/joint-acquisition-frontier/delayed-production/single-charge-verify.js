const assert=require('node:assert/strict');
for(const J of [[36,20,11,4,2,1],[22,41,73,134,97,146,148,104],[2,1,8,4],[2,1,8,4,32,16]]){
const D=J.length,N=1<<D,K=N/8;
const parity=x=>{let p=0;while(x){p^=1;x&=x-1}return p};
const B=(a,b)=>{let k=0;for(let i=0;i<D;i++)if(a>>i&1)k^=J[i];return parity(k&b)};
const q=a=>{let z=parity(a);for(let i=0;i<D;i++)if(a>>i&1)z^=parity((a&J[i])&((1<<i)-1));return z};
const qs=Array.from({length:N},(_,i)=>i).filter(q);
let pairs=0,count=0,W;
for(const s of qs)for(const d of qs)if(d!==s&&!B(s,d)){
pairs++;
const silent=qs.filter(x=>x!==s&&x!==d&&!B(s,x)&&!B(d,x));
const hit=qs.filter(x=>!B(s,x)&&B(d,x));
assert.equal(silent.length,K-2);assert.equal(hit.length,K);
for(const a of hit)assert(hit.includes(a^d));
count+=silent.length*(silent.length-1)*hit.length;
if(silent.length>=2&&!W)W={s,d,target:[silent[0],silent[1],hit[0],hit[0]^d]};
}
assert.equal(pairs,qs.length*(N/4-1));assert.equal(count,pairs*(K-2)*(K-3)*K);
if(W)for(let u=0;u<2;u++)for(let v=0;v<2;v++)for(let w=0;w<2;w++){let a=u?W.d:W.s,x=W.target[2*v+w],y=x^(B(a,x)?a:0);assert.equal(y,W.target[2*v+(w^(u&v))]);assert.equal(x,y^(B(a,y)?a:0));assert.equal(q(y),1)}
console.log({D,Q:qs.length,pairs,count,W});
}
