// Small exact signed binary code flattenings. No physical/native runtime claimed.
const parity=x=>{let p=0;while(x){x&=x-1;p^=1}return p};
const basis=rows=>{const h=[];for(let x of rows){while(x){let i=31-Math.clz32(x);if(h[i])x^=h[i];else{h[i]=x;break}}}return h.filter(Boolean)};
let rng=20270102;function rnd(n){rng=(Math.imul(1664525,rng)+1013904223)>>>0;return (rng>>>9)%n}
const span=b=>{let a=[0];for(let x of b)a=a.concat(a.map(y=>x^y));return a};
const gcd=(a,b)=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a};
function qr(A){A=A.map(a=>a.map(BigInt));let r=0;for(let j=0;j<A[0].length&&r<A.length;j++){let k=A.findIndex((row,i)=>i>=r&&row[j]!==0n);if(k<0)continue;[A[k],A[r]]=[A[r],A[k]];for(let i=r+1;i<A.length;i++)if(A[i][j]){let a=A[r][j],b=A[i][j];for(let l=j;l<A[0].length;l++)A[i][l]=a*A[i][l]-b*A[r][l];let d=A[i].reduce(gcd,0n);if(d>1n)A[i]=A[i].map(x=>x/d)}r++}return r}
function invodd(x,M){let a=x,b=M,u=1,v=0;while(b){let z=Math.floor(a/b);[a,b]=[b,a-z*b];[u,v]=[v,u-z*v]}return (u%M+M)%M}
function vals(A,q){let M=1<<q;A=A.map(row=>row.map(x=>(x%M+M)%M));let r=0,v=[];let nr=A.length,nc=A[0].length;const vt=x=>x===0?q:31-Math.clz32(x&-x);
while(r<nr&&r<nc){let best=q,ii=-1,jj=-1;for(let i=r;i<nr;i++)for(let j=r;j<nc;j++){let u=vt(A[i][j]);if(u<best){best=u;ii=i;jj=j}}if(best===q)break;[A[r],A[ii]]=[A[ii],A[r]];for(let i=0;i<nr;i++)[A[i][r],A[i][jj]]=[A[i][jj],A[i][r]];
let p=1<<best,inv=invodd(A[r][r]/p,M);for(let j=r;j<nc;j++)A[r][j]=A[r][j]*inv%M;
for(let i=r+1;i<nr;i++){let f=A[i][r]/p;for(let j=r;j<nc;j++)A[i][j]=(A[i][j]-f*A[r][j]+M*M)%M}
v.push(best);r++}return v}
function choose(n,k){if(k<0||k>n)return 0;let a=1;for(let i=1;i<=k;i++)a=a*(n+1-i)/i;return Math.round(a)}
let tests=0,rankTests=0,modTests=0,seen=new Set();for(let trial=0;trial<480;trial++){
 let n=2+rnd(7),m=1+rnd(n-1),L=(1<<m)-1;let G=Array.from({length:1+rnd(n+2)},()=>1+rnd((1<<n)-1));let C=span(basis(G)),U=basis(C.filter(x=>(x>>m)===0)),V=basis(C.filter(x=>(x&L)===0));
 let coeff=Array.from({length:n},()=>rnd(2));let pairs=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(rnd(2))pairs.push([i,j]);let q=x=>{let z=0;for(let i=0;i<n;i++)z^=coeff[i]*(x>>i&1);for(let [i,j] of pairs)z^=(x>>i&1)*(x>>j&1);return z};
 let lambda=basis(G).length-U.length-V.length;let s=basis(U.map(u=>V.reduce((p,v,j)=>p|=(q(u^v)^q(u)^q(v))<<j,0))).length;
 let A=Array.from({length:1<<m},()=>Array(1<<(n-m)).fill(0));for(let x of C)A[x&L][x>>m]=q(x)?-1:1;
 if(qr(A)!==(1<<(lambda+s)))throw Error("rank");rankTests++;
 for(let p=1;p<=4;p++){let vs=vals(A,p),expected=[];for(let j=0;j<Math.min(p,s+1);j++)for(let k=0;k<(1<<lambda)*choose(s,j);k++)expected.push(j);if(vs.join()!=expected.join())throw Error("Smith "+JSON.stringify({n,m,lambda,s,p,vs,expected}));modTests++}
 seen.add(lambda+","+s);tests++}
console.log({tests,rankTests,modTests,distinctParameters:seen.size});
