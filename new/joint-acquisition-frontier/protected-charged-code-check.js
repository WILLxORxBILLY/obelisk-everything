// Exact logical Pauli grade transport. No physical gates are executed.
const bit=x=>{x^=x>>>16;x^=x>>>8;x^=x>>>4;return (0x6996>>>(x&15))&1};
const dot=(x,z)=>bit(x&z);
function span(cols){let s=[0];for(let v of cols)s=s.concat(s.map(x=>x^v));return new Set(s)}
function makeA(k,x,z){if(dot(x,z)!==1)throw Error("not charged");let a=[x];let U=span(a);for(let w=1;w<(1<<k)&&a.length<k;w++)if(!dot(z,w)&&!U.has(w)){a.push(w);U=span(a)}if(a.length!==k)throw Error("basis");return a}
function Aapply(A,y){let v=0;for(let i=0;i<A.length;i++)if((y>>>i)&1)v^=A[i];return v}
function dual(A,y){let v=0;for(let i=0;i<A.length;i++)v|=dot(A[i],y)<<i;return v}
function invdual(A,y){for(let z=0;z<(1<<A.length);z++)if(dual(A,z)===y)return z;throw Error("not invertible")}
const B=(x,z,y,w)=>dot(x,w)^dot(y,z);
let count=[];let original4=0;
for(let k=1;k<=8;k++){let n=1<<k,r=0;for(let x=1;x<n;x++)for(let z=1;z<n;z++)if(dot(x,z)){let A=makeA(k,x,z);if(Aapply(A,1)!==x||dual(A,z)!==1)throw Error("transport");if(k===4)for(let y=0;y<n;y++)for(let w=0;w<n;w++){let Y=Aapply(A,y),W=invdual(A,w),h=B(1,1,y,w);let expectedX=Y^(h?x:0),expectedZ=W^(h?z:0);let t=B(x,z,Y,W);if(expectedX!==(Y^(t?x:0))||expectedZ!==(W^(t?z:0))||dot(Y,W)!==dot(y,w))throw Error("conjugation");original4++}r++}if(r!==(n-1)*n/2)throw Error("orbit count");count.push([k,r])}
console.log(JSON.stringify({count,rank8ConjugationCases:original4},null,2))
const rows=[22,41,73,134,97,146,148,104];
function Bh(x,y){let r=0;for(let i=0;i<8;i++)if((x>>>i)&1)r^=dot(rows[i],y);return r}
function qh(x){let v=bit(x);for(let i=0;i<8;i++)if((x>>>i)&1)v^=dot(rows[i]&~((1<<(i+1))-1),x);return v}
let basis=[],space=Array.from({length:256},(_,i)=>i);
for(let k=0;k<4;k++){let e=space.find(v=>v!==0&&!qh(v)),f=space.find(v=>v!==0&&!qh(v)&&Bh(e,v));if(!e||!f)throw Error("not hyperbolic");basis.push([e,f]);space=space.filter(v=>!Bh(e,v)&&!Bh(f,v));}
const convert=v=>{let x=0,z=0;for(let i=0;i<4;i++){x|=Bh(v,basis[i][1])<<i;z|=Bh(v,basis[i][0])<<i;}return [x,z]};
let all=0;for(let a=0;a<256;a++){let [x,z]=convert(a);if(qh(a)!==dot(x,z))throw Error("q");for(let b=0;b<256;b++){let [y,w]=convert(b);if(Bh(a,b)!==B(x,z,y,w))throw Error("pair");let h=Bh(a,b),v=b^(h?a:0),[V,W]=convert(v);if(V!==(y^(h?x:0))||W!==(w^(h?z:0)))throw Error("native");all++}}
console.log(JSON.stringify({actualRowMasks:rows,hyperbolicBasis:basis,originalPorts:Array.from({length:8},(_,i)=>convert(1<<i)),pairAndTurnChecks:all},null,2))

const [xa,za]=convert(1),[xc,zc]=convert(7);
if(za!==zc||xa===xc||!dot(xa,za)||!dot(xc,zc))throw Error("fixture");
const had=(v,x,z)=>{let r=Array(v.length).fill(0);for(let i=0;i<v.length;i++){r[i^x]+=v[i];r[i]+=(dot(i,z)?-1:1)*v[i]}return r}; // multiply actual H by sqrt(2)
let s=xa^xc, commutatorCases=0;for(let i=0;i<16;i++){let v=Array.from({length:16},(_,j)=>+(j===i));let r=had(had(had(had(v,xc,zc),xa,za),xc,zc),xa,za);for(let j=0;j<16;j++)if(r[j]!==4*+(j===(i^s)))throw Error("commutator");commutatorCases++}
let preserving=[];for(let v=1;v<256;v++)if(qh(v)){let [x,z]=convert(v);if(!dot(s,z))preserving.push(v)}if(preserving.length!==56)throw Error("sector");console.log(JSON.stringify({a:[xa,za],c:[xc,zc],commutatorX:s,commutatorCases,sectorPreserving:preserving.length,excludedOriginalPorts:Array.from({length:8},(_,i)=>i+1).filter(i=>!preserving.includes(1<<(i-1)))},null,2));
