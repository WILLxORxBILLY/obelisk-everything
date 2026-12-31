import assert from 'node:assert/strict';
const parity=x=>{let p=0;while(x){p^=1;x&=x-1;}return p};
const dot=(x,y)=>parity(x&y);
const xor=xs=>xs.reduce((a,b)=>a^b,0);
function independent(xs){const piv=new Map(),out=[];for(let x of xs){let y=x;while(y){const k=31-Math.clz32(y);if(piv.has(k))y^=piv.get(k);else{piv.set(k,y);out.push(x);break}}}return out}
function orthonormalize(xs){let pending=independent(xs),out=[];while(pending.length){
 let i=pending.findIndex(x=>dot(x,x));if(i>=0){const [a]=pending.splice(i,1);out.push(a);pending=pending.map(x=>x^(dot(x,a)?a:0));}
 else {assert(out.length>0);const p=pending.shift();const j=pending.findIndex(x=>dot(x,p));assert(j>=0);const [q]=pending.splice(j,1);const a=out.pop();out.push(a^p,a^q,a^p^q);pending=pending.map(x=>x^(dot(x,q)?p:0)^(dot(x,p)?q:0));}
 }for(let i=0;i<out.length;i++)for(let j=0;j<out.length;j++)assert.equal(dot(out[i],out[j]),Number(i===j));return out}
let state=0x47c39a15; function rand(n){const range=2**32,lim=Math.floor(range/n)*n;let v;do{state^=state<<13;state^=state>>>17;state^=state<<5;v=state>>>0;}while(v>=lim);return v%n}
function transform(F,w){return F.map(v=>v^(dot(v,w)?w:0))}
function randomFrame(r){let f=Array.from({length:r},(_,i)=>1<<i);for(let j=0;j<4*r;j++){let w=rand(1<<r);if(parity(w))w^=1;f=transform(f,w)}return f}
function recover(F,r){let count=0,splits=0;function C(x,y,z){count++;return F.reduce((a,v)=>a^(dot(v,x)&dot(v,y)&dot(v,z)),0)}
 function rec(e){let s=e.length;if(s<=3)return e;const t=1+rand((1<<s)-2),x=xor(e.filter((_,i)=>t>>i&1)),cols=Array.from({length:s},(_,i)=>(t>>i&1)<<i);splits++;
  for(let i=0;i<s-1;i++)for(let j=i+1;j<s-1;j++){const b=C(x,e[i],e[j]);cols[i]|=b<<j;cols[j]|=b<<i}
  for(let i=0;i<s-1;i++){const b=parity(cols[i]^(cols[i]&(1<<i)));cols[i]|=b<<(s-1);cols[s-1]|=b<<i}
  const embed=q=>xor(e.filter((_,i)=>q>>i&1));const before=count;
  for(let i=0;i<s;i++){const truth=F.reduce((a,v)=>a^((dot(v,x)&dot(v,e[i]))?v:0),0);assert.equal(embed(cols[i]),truth)}
  const W=orthonormalize(cols.map(embed)),Z=orthonormalize(cols.map((q,i)=>embed(q^(1<<i))));assert(W.length>0&&Z.length>0&&W.length+Z.length===s);
  return [...rec(W),...rec(Z)];
 }
 const out=rec(Array.from({length:r},(_,i)=>1<<i)).sort((a,b)=>a-b);assert.deepEqual(out,[...F].sort((a,b)=>a-b));assert(splits<r);return count;
}
function comb(n,k){let v=1;for(let j=1;j<=k;j++)v=v*(n-j+1)/j;return v}
const E=[0,0,0,0];for(let s=4;s<=40;s++){let v=0;for(let a=1;a<s;a++)v+=comb(s,a)*(E[a]+E[s-a]);E[s]=(s-1)*(s-2)/2+v/(2**s-2);assert(E[s]<=s*(s-1))}
const result=[];for(let r=4;r<=12;r++){let a=[];for(let k=0;k<128;k++)a.push(recover(randomFrame(r),r));result.push({r,trials:a.length,mean:a.reduce((x,y)=>x+y,0)/a.length,max:Math.max(...a),theory:E[r],upper:r*(r-1)})}
console.log(JSON.stringify({result,expectations:[4,5,6,8,10,16,20,32,40].map(r=>({r,expected:E[r],upper:r*(r-1),cubicDimension:(r-1)*(r-2)*(r-3)/6}))},null,2));
