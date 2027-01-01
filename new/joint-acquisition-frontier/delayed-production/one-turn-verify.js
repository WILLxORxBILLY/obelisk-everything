// Exact finite fixture; node one-turn-verify.js
const assert=require('node:assert/strict');
const J=[22,41,73,134,97,146,148,104];
const parity=x=>{let p=0;while(x){p^=1;x&=x-1}return p};
const B=(a,b)=>{let k=0;for(let i=0;i<8;i++)if(a>>i&1)k^=J[i];return parity(k&b)};
const T=(a,x)=>x^(B(a,x)?a:0);
function check(d,f,s,c){
assert.equal(B(d,f),1);
for(const z of [[d,c],[s,c],[s,d],[s,f]])assert.equal(B(...z),0);
assert.equal(new Set([s,d,c,c^d,c^f,c^f^d]).size,6);
for(let u=0;u<2;u++)for(let v=0;v<2;v++)for(let w=0;w<2;w++){
let a=u?d:s,x=c^(v?f:0)^(w?d:0),y=T(a,x);
assert.equal(B(a,x),u&v);
assert.equal(y,c^(v?f:0)^((w^(u&v))?d:0));
assert.equal(T(a,y),x);
}}
check(1,2,6,8);
console.log('8 forward and inverse rows passed');

const q=a=>{let z=parity(a);for(let i=0;i<8;i++)if(a>>i&1)z^=parity((a&J[i])&((1<<i)-1));return z};
const A=[7,1], X=[8,14,34,35];
assert.equal(new Set(A.concat(X)).size,6);
assert(A.concat(X).every(a=>q(a)===1));
for(let u=0;u<2;u++)for(let v=0;v<2;v++)for(let w=0;w<2;w++){
const a=A[u],x=X[2*v+w],y=T(a,x);
assert.equal(y,X[2*v+(w^(u&v))]);assert.equal(T(a,y),x);assert.equal(q(y),1);
}
console.log('8 fixed-charge forward and inverse rows passed');
