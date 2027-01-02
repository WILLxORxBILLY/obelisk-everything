// Paired-isotropic unipotent frame family: exact finite controls.
function parity(x){let p=0;while(x){p^=1;x&=x-1}return p}
function dot(x,y){return parity(x&y)}
function cubic(cols,x,y,z){let t=0;for(const c of cols)t^=dot(c,x)&dot(c,y)&dot(c,z);return t}
function colsFor(r,mask){let m=r>>1,cols=Array.from({length:r},(_,i)=>1<<i),v=Array(m).fill(0),b=0;for(let i=0;i<m;i++)for(let j=i+1;j<m;j++){if((mask>>b)&1){v[i]^=3<<(2*j);v[j]^=3<<(2*i)}b++}for(let i=0;i<m;i++){cols[2*i]^=v[i];cols[2*i+1]^=v[i]}return cols}
const result=[];let state=123456789;function rand(n){state^=state<<13;state^=state>>>17;state^=state<<5;return (state>>>0)%n}
for(let r=4;r<=12;r+=2){const m=r>>1,d=m*(m-1)/2,N=1<<d,ref=colsFor(r,0);
const frames=Array.from({length:N},(_,s)=>colsFor(r,s));const ids=new Set();for(const cols of frames){for(let i=0;i<r;i++)for(let j=0;j<r;j++)if(dot(cols[i],cols[j])!==Number(i===j))throw Error("orthogonality");ids.add([...cols].sort((a,b)=>a-b).join(","));}
if(ids.size!==N)throw Error("frame injectivity");
let degreeMax=0,tests=0;for(let t=0;t<Math.min(100,Math.max(8,65536/N));t++){const x=rand(1<<r),y=rand(1<<r),z=rand(1<<r);
const v=new Uint8Array(N);let base=cubic(ref,x,y,z);for(let s=0;s<N;s++)v[s]=cubic(frames[s],x,y,z)^base;
for(let b=1;b<N;b*=2)for(let s=0;s<N;s++)if(s&b)v[s]^=v[s^b];
for(let s=0;s<N;s++)if(v[s])degreeMax=Math.max(degreeMax,s.toString(2).replace(/0/g,"").length);
if(degreeMax>2)throw Error("degree");tests++}
let directReads=0,b=0;for(let i=0;i<m;i++)for(let j=i+1;j<m;j++){const x=1<<(2*i),y=3<<(2*j),z=1<<(2*j),base=cubic(ref,x,y,z);
for(let s=0;s<N;s++)if((cubic(frames[s],x,y,z)^base)!==((s>>b)&1))throw Error("direct read");b++;directReads+=N}
let fibreTrials=0,minRatio=Infinity;for(let q=1;q<Math.ceil(d/2);q++)for(let t=0;t<4;t++){const qs=Array.from({length:q},()=>[rand(1<<r),rand(1<<r),rand(1<<r)]),answers=qs.map(v=>cubic(ref,...v));let n=0;for(const f of frames)if(qs.every((v,i)=>cubic(f,...v)===answers[i]))n++;let lower=2**(d-2*q);if(n<lower)throw Error("support bound");minRatio=Math.min(minRatio,n/lower);fibreTrials++}
result.push({r,d,frames:N,knownCandidateLower:Math.ceil(d/2),degreeMax,degreeTests:tests,directReads,fibreTrials,minRatio:isFinite(minRatio)?minRatio:null})}
console.log(JSON.stringify(result,null,2));