# Core LXXXVII — Native charge, shared ports, arithmetic precision and the real/quaternionic split

2027-01-02. Direct composition of Claude Algorithm M14–M20, Language START items 53–58, the original J8 source chart, and Core LXXXIV–LXXXVI. Not a new claim of general tensor or stabilizer priority. This is an exact bridge for a native quadratic sign assembled from comparison data.

## 1. The one native rank that controls all three resource measures

Let V have nondegenerate alternating native comparison B and quadratic refinement q with q(0)=0; q(x+y)=q(x)+q(y)+B(x,y). Two sets of native comparison operands span L,R and jointly span V. Their joint reading records uniquely identify x: F(L,R) has one entry (-1)^q(x) for each allowed record pair and zero elsewhere. This is the mathematical tensor of the semantic square sign of the native charge lift g_x²=(-1)^q(x), not an assumption that its coherent preparation has been physically enacted.

Set λ=dim(L∩R), ρ=rank(B|L×R). Then:
- classical universal cut interface = λ bits;
- coherent sign contribution s=ρ−λ;
- ordinary signed tensor rank = **2^ρ**;
- minimum congruent signed integer rank modulo 2^p = **2^λ Σ_{j<p} binom(ρ−λ,j)**;
- the robust simultaneous-error law of LXXXVI applies with s=ρ−λ, including full exponential rate at half phase precision.

Proof: the code of the joint linear readings is isomorphic to V, with A-only and B-only subcodes given by U=R⊥ and W=L⊥. The unsigned interface is λ because dim L+dim R−dim V=λ. The cross-phase rank equals rank B|U×W, hence dim U−dim(U∩W⊥). By nondegeneracy W⊥=L and dim U=dim L−λ. Also dim(U∩L)=dim L−ρ. Subtracting gives s=ρ−λ. Invoke LXXXV and LXXXVI. This gives the arithmetic and coherent resource laws in terms of original native comparisons only. It does not derive metric or probability; normalized Schmidt entropies are a conditional interpretation.

### What happens when the panel is incomplete?

For any allowed linear source subspace X and joint reading kernel K⊆X, q descends to a quadratic function on X/K iff q(k)=0 for every k∈K and B(k,x)=0 for all k∈K,x∈X. Necessity follows from q(x+k)=q(x); sufficiency from polarization. Thus a readout that erases an invisible grade cannot silently retain its signed square. In the full nondegenerate source, any nonzero K obstructs descent. If K is radical but its q-restriction is nonzero, even the sign at zero is ambiguous; replacing it by a scalar phase or making a physical sector choice requires an additional contract.

## 2. The Arf obstruction is invisible to even the entire arithmetic rank profile

Two refinements of a fixed B differ by a linear function ℓ. Since L+R=V, every ℓ splits into ℓ_L+ℓ_R using nondegenerate identification with operands in L and R. Therefore their signed tensors at this cut differ by local row and column sign matrices. All exact ranks, Smith invariants, norm-error congruence ranks and singular values are identical. This holds for EVERY jointly spanning cut, even when the two refinements have different Arf invariant.

Claude Algorithm M14/M16 establishes the real vs quaternionic type (SO vs USp coherent control in its declared algebra/interface) depends on Arf. The same native comparison panel with 136 real-type and 120 quaternionic-type refinements on J8 therefore has identical rank profiles across all these choices. A rank/entropy/precision profile cannot certify real vs quaternionic algebra type; that needs the origin-sensitive signed structure itself. This reconciles Language step 37's unresolved actual signed receipt, M16's declared charge classification, M17's conditional silent odd radical phase, and the Research 28 rank-versus-orientation obstruction.

If one supplies the square sign on n independent comparison grades, polarization gives the complete refinement; n independent binary observations are necessary for full reconstruction in the unrestricted family of 2^n refinements. A specified narrower family can have a smaller price. This is a statement about algebraic specification, not a proof those observations can all be physically acquired. Neither a shared real encoding of i nor an odd silent radical forces independent sector selection or physical enactment.

## 3. Real J8 fixture; locally quaternionic does not mean cross-phase coupled

Use source-pinned J8 row masks (22,41,73,134,97,146,148,104) and q axes all odd from [Algorithm M14–M20](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1475e4a11c57b94db32cf903e258cd79c440ddac/algorithm-20261223/joint-closure/LEDGER.md), [native_charts.py](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1475e4a11c57b94db32cf903e258cd79c440ddac/algorithm-20261223/joint-closure/native_charts.py) and [counts_boundary.py](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1475e4a11c57b94db32cf903e258cd79c440ddac/algorithm-20261223/joint-closure/counts_boundary.py).

- Every one of the 70 oriented 4+4 partitions of the original basis has λ=0. Exactly 14 have ρ=2 (signed rank 4), and 56 have ρ=4 (signed rank 16). Precision spectra are the corresponding binomial rows.
- The actual M20 quaternionic decomposition A=span(1,2,6,33), C=span(9,18,97,134) has λ=s=ρ=0. Each cell has Gauss sign sum −4, so Arf 1; the whole has Arf 0. Its native signed code tensor factors completely across that orthogonal cut despite local quaternionic structure. No cross-phase budget there.
- The overlapping panels span(1,2,4,8,16), span(8,16,32,64,128) have λ=2 and ρ=4, hence s=2. Classical unsigned rank is 4; the coherent sign tensor rank is 16; congruent rank at mod 2,4,8 is 4,12,16 respectively.
- 80 additional full-cover random native operand subspaces with independently varied signed structures agree with the exact formula; all 152 constructed flattening ranks have independent exact integer elimination verification. This tests native chart masks and algebra, not a new run of the original Rust interpreter or hardware.

### Consequence

The operational design choice is concrete: choosing the decomposition that exposes quaternionic cells versus the original basis ports changes the cross-phase resource without changing the algebra or declared charge. This does not license a free coordinate transform on a fixed physical geometry. It supplies an exact comparison-invariant allocation objective for typed port assignment. It also provides a falsifiable bridge from the algorithm's algebraic reality classification to the arithmetic/entropy research rather than asserting their equivalence. Next: prove which of these decompositions the actual grammar can produce and how fixed native source handles, signed orientations, L2/L3 and occurrence are priced. The rank-three Papers comparator remains outside this single-code construction.

## Exact replay

```js
const J=[22,41,73,134,97,146,148,104];const parity=x=>{let p=0;while(x){x&=x-1;p^=1}return p};
const B=(x,y)=>parity(J.reduce((m,v,i)=>m^(x>>i&1?v:0),0)&y);
const q=(x,c=255)=>{let t=parity(c&x);for(let i=0;i<8;i++)for(let j=i+1;j<8;j++)t^=(x>>i&1)*(x>>j&1)*B(1<<i,1<<j);return t};
const basis=xs=>{let h=[];for(let x of xs){while(x){let i=31-Math.clz32(x);if(h[i])x^=h[i];else{h[i]=x;break}}}return h.filter(Boolean)};
const span=xs=>{let s=[0];for(let x of basis(xs))s=s.concat(s.map(y=>x^y));return s};
const cross=(A,C)=>basis(A.map(a=>C.reduce((z,b,i)=>z|B(a,b)<<i,0))).length;
const kperp=xs=>basis(Array.from({length:256},(_,x)=>x).filter(x=>xs.every(a=>B(a,x)===0)));
const obs=(xs,x)=>xs.reduce((z,a,i)=>z|B(a,x)<<i,0);
const matRank=F=>{F=F.map(r=>r.map(BigInt));let r=0;const gcd=(a,b)=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a};for(let j=0;j<F[0].length&&r<F.length;j++){let i=F.findIndex((x,k)=>k>=r&&x[j]);if(i<0)continue;[F[i],F[r]]=[F[r],F[i]];for(let k=r+1;k<F.length;k++)if(F[k][j]){let a=F[r][j],b=F[k][j];for(let l=j;l<F[k].length;l++)F[k][l]=a*F[k][l]-b*F[r][l];let d=F[k].reduce(gcd,0n);if(d>1n)F[k]=F[k].map(x=>x/d)}r++}return r};
let cases=0,hist={},examples={};function check(A,C,phase=255,full=true){A=basis(A);C=basis(C);if(basis([...A,...C]).length!==8)return null;let lam=A.length+C.length-8,u=kperp(C),w=kperp(A),s=cross(u,w),rho=cross(A,C);if(lam+s!==rho)throw Error("bridge mismatch");if(full){let F=Array.from({length:1<<A.length},()=>Array(1<<C.length).fill(0));for(let x=0;x<256;x++)F[obs(A,x)][obs(C,x)]=q(x,phase)?-1:1;if(matRank(F)!==1<<rho)throw Error("rank mismatch")}cases++;return {lam,s,rho}}
for(let mask=1;mask<255;mask++)if(parity(mask)>=0){let A=[],C=[];for(let j=0;j<8;j++)(mask>>j&1?A:C).push(1<<j);if(A.length!==4)continue;let r=check(A,C);hist[r.rho]=(hist[r.rho]||0)+1;examples[r.rho]??={A,C,...r}}
let p=check([1,2,6,33],[9,18,97,134]);let signs=span([1,2,6,33]).reduce((s,x)=>s+(q(x)?-1:1),0),signsC=span([9,18,97,134]).reduce((s,x)=>s+(q(x)?-1:1),0);
let shared=check([1,2,4,8,16],[8,16,32,64,128]);let seed=91;function rnd(){seed=(Math.imul(1664525,seed)+1013904223)>>>0;return (seed>>>8)&255}let random=0;
while(random<80){let A=Array.from({length:3+ rnd()%3},rnd),C=Array.from({length:4+rnd()%3},rnd);let r=check(A,C,rnd());if(r)random++}
console.log({cases,hist,examples,quaternionicSplit:p,signs,signsC,shared});
```
