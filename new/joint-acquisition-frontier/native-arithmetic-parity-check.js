// Prime/Hilbert-sign controls on the old v6 inert-prime data family.
const P=[3,5,11,13,19,29],N=1<<P.length;
function prime(a){if(a<2)return false;for(let d=2;d*d<=a;d++)if(a%d===0)return false;return true}
function leg(a,p){let x=((a%p)+p)%p;if(!x)return 0;for(let t=1;t<p;t++)if(t*t%p===x)return 1;return -1}
function mask(q){return P.reduce((s,p,i)=>s|((leg(q,p)===-1?1:0)<<i),0)}
let found=Array.from({length:N},()=>[]),missing=2*N;
for(let q=9;missing;q+=8)if(prime(q)&&!P.includes(q)){let a=mask(q);if(found[a].length<2){found[a].push(q);missing--}}
function pc(n){let c=0;while(n){n&=n-1;c++}return c}
let checks=0;
for(let a=0;a<N;a++){let [q,r]=found[a],pair=q*r;if(q===r)throw Error("prime");for(let s=0;s<N;s++){let prod=P.reduce((m,p,i)=>((s>>i)&1)?(m*p):m,1);
let local=P.every(p=>leg(pair,p)===1)&&leg(prod,q)===1&&leg(prod,r)===1;
if(local!==!(pc(a&s)%2))throw Error("parity");checks++}}
const Acols=[3,5,6,7,9,10],checksums=Array.from({length:4},(_,j)=>Acols.reduce((m,h,i)=>m|(((h>>j)&1)<<i),0));let words=Array.from({length:N},(_,s)=>s|checksums.reduce((m,h,j)=>m|((pc(h&s)%2)<<(6+j)),0));
let md=10;for(let i=0;i<N;i++)for(let j=i+1;j<N;j++)md=Math.min(md,pc(words[i]^words[j]));if(md!==3)throw Error("distance");
const dec=new Map;for(let i=0;i<N;i++)for(let j=-1;j<10;j++){let w=words[i]^(j<0?0:1<<j);if(dec.has(w)&&dec.get(w)!==i)throw Error("overlap");dec.set(w,i)}
let panel=P.map((_,i)=>({mask:1<<i,factors:[found[1<<i][0]]})).concat(checksums.map(a=>({mask:a,factors:found[a]})));console.log(JSON.stringify({P,checks,maxPrime:Math.max(...found.flat()),panel:panel.map(x=>({...x,ratio:x.factors.reduce((m,q)=>m*q,1),depth:"2/"+(1+x.factors.reduce((m,q)=>m*q,1))})),minimumDistance:md,correctedTranscriptCount:dec.size,parityPairs:found},null,2))
