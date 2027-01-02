# Core LXXXV — Signed arithmetic tensor geometry of native comparison cuts

2027-01-02. A concrete cross-domain transfer from [OpenAI Math, family 382, Arithmetic tensor geometry](https://github.com/openai/math/tree/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Arithmetic-tensor-geometry-December-11-2026), especially the paper's appendix on abelian codes and section on rank under simultaneous errors. This is a new derivation within Obelisk's current program, not an assertion of worldwide priority. The source already proves the unsigned abelian-code rank formula and the corresponding geometric spectral formula. **The signed quadratic and exact 2-adic precision extension below is the additional result.**

## Native interface and statement

Let C be the binary linear code of joint readings of a finite native comparison panel; e.g. the image of x under the maps B(a_i,x), after quotienting the invisible grades. Split its ports into A and B. Let U be the subcode supported on A and W the subcode supported on B. Write a=dim U, b=dim W, λ=dim C−a−b. Core LXXXIV identified λ with the dimension of the shared operand span across this cut (each projection's rank is the operand span rank, and the sum is the full rank). No Euclidean metric, probability or Hilbert space is needed for these definitions.

Let Q:C→F₂ be quadratic, allowing linear and constant terms. Its polar bilinear form is P(u,v)=Q(u+v)+Q(u)+Q(v)+Q(0). Define s=rank P restricted to U×W. This is the hidden cross-phase rank, not the charge of the unsigned carrier. A legitimate native signed reading may supply such a Q; the theorem does not assume every Q is natively or physically obtainable.

Construct the integer-valued signed relation tensor T_Q(c)=(-1)^Q(c) on allowed codewords c∈C, zero outside. Let F denote its A|B flattening. Then:

1. Exact ordinary rank over characteristic zero: **rank F=2^(λ+s)**. The normalized complex amplitude version has equal nonzero Schmidt coefficients, so every Rényi entanglement entropy (including von Neumann) is λ+s bits for this conditional realization. The classical universal comparison interface is still λ bits. Neither quantity determines signed frame orientation.
2. The complete nonzero integer Smith invariants are 2^j, each with multiplicity **2^λ binom(s,j)** for 0≤j≤s. In particular, rank over F₂ is 2^λ even though the ordinary rank can be exponentially larger.
3. For every integer precision q≥1, the **minimum characteristic-zero rank of an integer matrix Z such that F−Z is entrywise divisible by 2^q** is exactly
   R_q=2^λ Σ_{j=0}^{min(s,q−1)} binom(s,j).
   No approximations in norm or denominators are used. This is an exact optimum, with both lower bound and explicit linear algebra achievability.

## Proof

There are 2^λ cosets of U⊕W in C. Their A projections are pairwise disjoint, because equality of projected A cosets implies their difference belongs to U+W; same for B. On each matched block, choose representative c₀ and write codewords as c₀+u+w. In the quadratic exponent the terms depending only on u, only on w and the constant can be removed by diagonal sign matrices. The remaining block has entries (-1)^P(u,w).

Choose bases for U,W putting the rectangular binary matrix of P into rank-s diagonal normal form. Relabeling rows and columns is allowed for this proof; the result is H_s ⊗ J_{2^(a−s),2^(b−s)}, where H_s is the s-fold tensor product of the 2×2 Hadamard sign matrix and J is all ones. Hence each block has rank 2^s. The nonzero singular values of H_s are 2^(s/2); J has one nonzero singular value 2^((a+b−2s)/2); so all 2^(λ+s) nonzero singular values of F are equal to 2^((a+b−s)/2). This proves the rank and normalized-amplitude entropy statement.

Integer row and column subtractions put J into a single 1 with zeros. The two-dimensional Hadamard sign matrix is integrally equivalent to diag(1,2), using only determinant ±1 operations. Tensor the equivalences s times. The resulting powers of 2 occur with binomial multiplicities. Because the diagonal factors already form a divisibility chain after ordering, these are exactly the Smith invariants; repeat for each disjoint block.

For the precision claim, unimodular row/column transforms preserve both ordinary rank and entrywise congruence. Transform F into its Smith diagonal D; every congruent Z gives Z'=D mod 2^q. Select the diagonal rows and columns with valuation j<q. In the selected square minor each row can be divided by its corresponding 2^j, leaving a matrix congruent to the identity modulo two. Its determinant is odd and nonzero. Therefore the rank of Z is at least the number of these diagonal entries. Conversely truncate D by deleting entries divisible by 2^q and transform back: integral, congruent, and exactly that rank.

A norm-only approximation of F also obeys rank ≥(1−ε²)2^(λ+s) when relative Frobenius error is ≤ε, by its equal singular values and the least-squares rank approximation theorem. This is a **separate** statement. The simultaneous norm-plus-divisibility bound for this signed family is not established here. In fact the unsigned source bound cannot simply be carried over: at q=1, the signed H₁ is congruent to the rank-one all-ones matrix with zero residual norm error in the decomposition F=Z+G. The entire sign rank is invisible to that modulus.

## The critical binary exponential becomes a precision transition

On n independent copies, the parameters are nλ and ns. Consequently the exact optimum at modulus 2^q is 2^(nλ) times the initial binomial sum on ns. For s>0 and q_n/(ns)→α>0, the ordinary base-2 logarithmic rank per copy tends to
- λ+s h₂(α) if 0<α<1/2;
- λ+s if α≥1/2,
where h₂ is binary entropy (here a binomial counting exponent, not a postulated probability model). At α=0, for any positive q_n=o(n), the limiting rate is λ. The elementary binomial coefficient entropy estimates prove these limits. Advancing arithmetic precision through the midpoint changes which portion of the signed exponential must become explicit. The finite coefficient formula is stronger than its asymptotic statement.

For a declared Euclidean placement, the paper's unsigned code Gaussian-cut formula gives the integral of λ; under a product of wires and pointwise local linear maps, the signed log cut rank λ+s yields a lower bound by integrating cut capacities. For a single wire product this is a direct consequence of cut-rank monotonicity. The signed integral is not assumed to agree with every geometric spectral functional, especially for sums or physical memory reuse. The source explicitly shows why integrating a pointwise maximum is not a direct-sum law. No metric has been derived from otherness here.

## Relevance to the board

- Core LXXXIV: the exact classical interface width equals the unsigned logarithmic flattening rank. The product-force decision/counting DP is a different task than coherent signed transformation; the new s term makes that distinction calculable. It is a resource obstruction to treating the classical interface as a coherent one.
- [Research 28](https://github.com/WILLxORxBILLY/obelisk-everything/tree/813ebe5b179ab4e027eb8b3bf1a471dea8849e90/new/correspondences/28): rank can identify a cut while missing a necessary signed null line. Our theorem further identifies the integer invariants that survive reduction modulo 2^q. Linear local phase changes do not change P or Smith invariants, and a particular squared amplitude tensor outside the signed linear-code family must not be substituted without proving an actual representation.
- F09 compression defect, entropy orthogonality, native charge/quaternionic signs, exact Track T residual Smith valuations, critical binary exponential, non-invertible port fusion, L2/L3 and physical realization: the candidate bridge is a shared comparison code plus a native quadratic lift. The next acceptance test is to derive C,Q from the existing actual E/U receipt grammar, then measure s, precision cost, and orientation on the same fixture. Neither geometric dynamism nor physical enactment is implied by s>0.

## Actual verification

480 random exact signed binary code flattenings, including different cut sizes, affine phase terms, dependent source rows and nonzero quadratic terms. Exact rational rank agreed in all 480; 1,920 modular pivot-valuation checks (mod 2,4,8,16) agreed with the entire truncated Smith spectrum. Ten distinct (λ,s) parameter pairs. These support the proof, not Lean/native execution or physical realization.

## External result intake — priority map

Read the repository README and complete available CONTENTS catalogue text (metadata/abstracts, not 821 full manuscripts). Family 382 is not the same as family 389, the arithmetic tensor curve; the latter concerns arithmetic cohomological geometry, so it is not the immediate tensor-resource theorem. Source pin a2bbc6fd79ca59f967fa6599169d1e688ca75185. These are repository-reported claims, not independently established worldwide theorems.

| Family (catalogue anchor) | Candidate transfer and limiting condition |
|---|---|
| 382 | Signed code resource and arithmetic precision above; simultaneous-error and spectral-sum extension open. |
| 116 | Noncommutative identity testing: compare algebraic word identities, not unrestricted physical schedules; verify the exact computational model first. |
| 104 | Mean-payoff, stochastic/parity games: use explicit finite game representation for lawful ongoing service; state preparation and hidden information are not automatic. |
| 113,114,126 | Matching entropy, counting, common matroid bases, SDP lift obstruction: test native admissibility as actual matching or matroid structure; not all product records are either. |
| 108,112,135,274,284 | Standard arithmetic, Boolean and quantum circuit/query lower bounds. Preserve exact allowed operations, uniformity, depth, and ancilla costs. No universal speed claim. |
| 265,269,280 | Gapped local quantum systems, Laughlin gap, conformal-net tensor categories: only apply when gap/locality/unitarity assumptions are verified; promising for SymTFT, Ising and Fibonacci comparisons. |
| 208,204,205 | Verlinde tower and representation tensor saturation: check characteristic, finite symmetric category versus braided/non-invertible fusion, exact categorical correspondence. |
| 229,236,327,332 | Reconstruction and metric Markov constraints; explicitly separate supplied stochastic law from deterministic native causal update. |
| 101,148,151,152,329,339 | Entropy, dimension, noninvertibility and rigidity; carefully discriminate orbit-count, metric, Shannon, conditional and geometrical entropy. |
| 062 | Quaternionic-Kähler/contact classification: relevant only after metric and manifold conditions derived or declared. |
| 140,276,277,283 | Memory–sample limits, channel capacity, repetition, synthesis from a supplied oracle. Separate input/query/oracle resources from actual generated state. |
| 378 | Reported subexponential #SAT algorithm: direct relevance to LXXXIII reduction; conditional novelty/verification audit before relying on it. |
| 389 | Arithmetic tensor curve and its 39 related manuscripts: a distinct, much larger program; investigate structural correspondences rather than announce a transfer. |

[Full catalogue at source pin](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/CONTENTS.md). Treat catalogue as leads; examine actual theorem and verification receipts before making any statement of precedence or invoking it in a proof.

## Reproduce

Save the following as signed-atg.js and run node signed-atg.js. All computations are small integer fixtures, no external dependencies.

```js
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
```
