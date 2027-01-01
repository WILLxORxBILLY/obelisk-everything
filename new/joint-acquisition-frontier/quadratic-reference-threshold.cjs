const assert=require('node:assert/strict');
const parity=x=>{let p=0;while(x){x&=x-1;p^=1}return p};
const sym=(a,b,m)=>parity(((a&((1<<m)-1))&(b>>m))^((a>>m)&(b&((1<<m)-1))));
const values=(mask,N)=>Array.from({length:N},(_,i)=>i).filter(i=>(mask>>BigInt(i))&1n);
const trans=(a,x,m)=>sym(a,x,m)?a^x:a;
const plane=(a,b)=>1n|(1n<<BigInt(a))|(1n<<BigInt(b))|(1n<<BigInt(a^b));
function rankForm(W,m){const basis=[];let sp=1n;for(let x of W)if(!(sp>>BigInt(x)&1n)){for(let y of values(sp,1<<(2*m)))sp|=1n<<BigInt(y^x);basis.push(x)}
 let a=basis.map(x=>basis.reduce((r,y,j)=>r|(sym(x,y,m)<<j),0)),r=0;for(let j=0;j<basis.length;j++){let k=a.findIndex((x,i)=>i>=r&&(x>>j&1));if(k<0)continue;[a[k],a[r]]=[a[r],a[k]];for(let i=r+1;i<a.length;i++)if(a[i]>>j&1)a[i]^=a[r];r++}return r}
function spans(N){const q=[1n],seen=new Set(q);for(let i=0;i<q.length;i++){let W=q[i],w=values(W,N);for(let x=0;x<N;x++)if(!(W>>BigInt(x)&1n)){let u=W;for(let y of w)u|=1n<<BigInt(y^x);if(!seen.has(u)){seen.add(u);q.push(u)}}}return q}
function planes(m){let N=1<<(2*m),non=new Map(),iso=new Set();for(let a=1;a<N;a++)for(let b=a+1;b<N;b++){let k=plane(a,b);if(sym(a,b,m))non.set(k,[a,b]);else iso.add(k)}return {non,iso}}
const results=[];
for(let m=2;m<=3;m++){
 const N=1<<(2*m),ss=spans(N),{non,iso}=planes(m);let first=0,whole=0,literal=0;
 for(const W of ss){let w=values(W,N),wp=Array.from({length:N},(_,i)=>i).filter(x=>w.every(y=>!sym(x,y,m)));let rank=rankForm(w,m);
 let okFirst=false;
 for(const [U,[a,b]] of non){if(wp.every(x=>plane(trans(a,x,m),trans(b,x,m))===U)){okFirst=true;break}}
 assert.equal(okFirst,rank>=2);if(okFirst)first++;
 let okWhole=[...non].some(([U,[a,b]])=>wp.every(x=>U>>BigInt(x)&1n));assert.equal(okWhole,rank>=2*m-2);if(okWhole)whole++;
 if(w.length===N)literal++;
 }
 results.push({m,spans:ss.length,nondegeneratePlanes:non.size,isotropicPlanes:iso.size,first,whole,literal})
}
console.log(JSON.stringify(results,null,2))
