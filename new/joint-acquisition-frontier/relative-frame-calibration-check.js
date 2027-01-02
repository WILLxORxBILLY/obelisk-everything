// Native full-frame calibration: comparison-only grade retrieval.
const assert=(x,m)=>{if(!x)throw Error(m)};
const J=[22,41,73,134,97,146,148,104],E=Array.from({length:8},(_,i)=>1<<i);
const par=x=>{let p=0;while(x){p^=1;x&=x-1}return p};
const B=(a,b)=>{let s=0;for(let i=0;i<8;i++)if(a>>i&1)s^=par(J[i]&b);return s};
const q=x=>{let r=par(x);for(let i=0;i<8;i++)if(x>>i&1)r^=par(J[i]&x&~((1<<(i+1))-1));return r};
const V=Array.from({length:256},(_,i)=>i);
const perp=A=>V.filter(x=>A.every(a=>!B(a,x)));
const isUnique=A=>{let W=perp(A);return W.length===1||(W.length===2&&q(W[1])===0)};
const T=(a,x)=>x^(B(a,x)?a:0);
const isometry=f=>E.every(x=>q(f(x))===q(x)&&E.every(a=>B(f(a),f(x))===B(a,x)));
assert(J.every((v,i)=>q(v)===1&&E.every((w,j)=>B(v,w)===+(i===j))),"dual basis");
assert(E.every((x,i)=>E.every((y,j)=>B(J[i],J[j])===B(x,y))),"dual pairings");
function combinations(A,k){let out=[];function go(i,S){if(S.length===k){out.push(S);return}for(let j=i;j<=A.length-(k-S.length);j++)go(j+1,[...S,A[j]])}go(0,[]);return out}
let zero=combinations(E,7),positive=[];
for(let i=0;i<8;i++)for(let j=i+1;j<8;j++)if(B(E[i],E[j]))positive.push(E[i]^E[j]);
const one=positive.flatMap(a=>combinations([...E,a],7));
assert(zero.every(A=>!isUnique(A))&&one.every(A=>!isUnique(A)),"unexpected smaller preparation");
const a=E[0]^E[1],c=a^E[3];assert(a===3&&c===11&&B(E[0],E[1])&&B(a,E[3])&&q(a)===1&&q(c)===1,"paid construction");
const A=[2,4,16,32,64,128,c];let W=perp(A);assert(W.join()==="0,144"&&q(144)===0&&isUnique(A),"seven-reader witness");
const checkBad=(A)=>{let W=perp(A),a=W.find(x=>q(x)===1),f;
if(a!==undefined)f=x=>T(a,x);
else {let w1=W[1],w2=W[2];assert(w1&&w2&&w1!==w2,"bad singular witness");f=x=>x^(B(w1,x)?w2:0)^(B(w2,x)?w1:0)}
assert(isometry(f)&&A.every(r=>f(r)===r)&&E.some(x=>f(x)!==x),"bad ambiguity");
assert(E.every(x=>A.every(r=>B(r,x)===B(r,f(x)))),"cross table changes");
return true};
for(let S of [...zero,...one])checkBad(S);
const six=combinations(E,6);six.forEach(checkBad);
// All 2-space perps explicitly (10,795 distinct two-dimensional subspaces).
let twos=new Set;let controls={charged:0,singular:0};
for(let a=1;a<256;a++)for(let b=a+1;b<256;b++)if(b<(a^b)){
 let W=[a,b,a^b];let U=perp(W);assert(U.length===64,"bad codim2");
 checkBad(U);twos.add(W.join(","));controls[W.some(q)?"charged":"singular"]++;
}
// A singular codim-one ambiguity fixes B table, but fails q for every moved point.
const singularT=x=>T(144,x);assert(!isometry(singularT),"singular transvection accidentally preserves q");
console.log(JSON.stringify({zeroProductionPanels:zero.length,oneProductionPanels:one.length,firstWave:positive.length,sixOriginalPanels:six.length,distinctTwoSpaces:twos.size,controls,witness:{readerGrades:A,perp:W,generated:[a,c]},dualCharges:J.map(q)},null,2));
