const assert=require('node:assert/strict');
const parity=x=>{let p=0;while(x){x&=x-1;p^=1}return p};
const B=(a,b,m)=>parity(((a&((1<<m)-1))&(b>>m))^((a>>m)&(b&((1<<m)-1))));
function planeKey(a,b){return [a,b,a^b].sort((x,y)=>x-y).join(',')}
let out=[];
for(let m=2;m<=4;m++){
 const n=2*m,N=1<<n,planes=new Map();
 for(let a=1;a<N;a++)for(let b=a+1;b<N;b++)if(a!==b){let k=planeKey(a,b),s=B(a,b,m);if(planes.has(k))assert.equal(planes.get(k).s,s);else planes.set(k,{a,b,s})}
 let count=[0,0],moved=0;
 for(const [k,{a,b,s}] of planes){
  count[s]++;let found=false;
  for(let v=1;v<N;v++){let x=a^(B(a,v,m)?v:0),y=b^(B(b,v,m)?v:0);if(planeKey(x,y)!==k){found=true;break}}
  assert.equal(found,true);moved++;
 }
 assert.equal(count[1],(N-1)*(N/2)/6);assert.equal(count[0],(N-1)*(N/2-2)/6);
 // Verify target q transforms by a linear correction under every symplectic transvection, exactly on the full cube.
 const q=x=>parity((x&((1<<m)-1))&(x>>m));
 for(let v=1;v<N;v++){let correction=0;for(let j=0;j<n;j++){let x=1<<j;if(q(x^(B(x,v,m)?v:0))^q(x))correction|=x}
 for(let x=0;x<N;x++)assert.equal(q(x^(B(x,v,m)?v:0))^q(x),parity(x&correction))}
 out.push({m,planes:planes.size,isotropic:count[0],nondegenerate:count[1],moved})
}
console.log(JSON.stringify(out,null,2))
