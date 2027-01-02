# Core LXXXVI — Robust signed arithmetic cut bounds and the actual 42-contact witness

2027-01-02. Consecutive cross-domain derivation after Core LXXXV. Sources: OpenAI Math family 382, [Arithmetic tensor geometry](https://github.com/openai/math/tree/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Arithmetic-tensor-geometry-December-11-2026), especially rank under norm and divisible errors; [Core LXXXV](CORE-LXXXV-SIGNED-ARITHMETIC-TENSOR.md); [Papers 28 audit.py](https://github.com/WILLxORxBILLY/obelisk-everything/blob/813ebe5b179ab4e027eb8b3bf1a471dea8849e90/new/correspondences/28/audit.py).

## I. A simultaneous-error extension for quadratic signs

Let F be the integer signed binary code flattening of LXXXV, classical cut dimension λ and cross-phase rank s. Allow
F = Z + G + E,
Z entrywise in 2^(−b) Z, G entrywise divisible by 2^q, integers b≥0,q≥1, and ||E||_F≤ε||F||_F, 0≤ε<1. Write c_ε=log₂(1+ε/√(1−ε²)). Then for every integer 0≤k≤s,

**rank_Q Z ≥ (1−ε²) 2^(λ+k) max(0,(q−k/2−c_ε)/(q+b)).**

Take the maximum of these bounds. Compared to unsigned arithmetic geometry the cost of a k-bit cross-phase sector appears as k/2 in the precision numerator. This is a proved lower bound; it is not an exact optimum for noisy approximation.

### Proof

Use the integral row and column *permutations and sign changes* from LXXXV that put F into 2^λ equal rectangular blocks H_s⊗J, with H_s the Walsh matrix and J all-ones; no norm-changing elimination. Choose one representative of every repeated row and repeated column independently and uniformly. Restrict to the resulting square blocks. Next, in each block choose the high (s−k) row bits and high (s−k) column bits uniformly and independently, and keep all low k bits. Each row and column is included with the same probability; row and column choices are independent, including across off-diagonal blocks. The original matrix has support only on the blocks, but the error need not. Therefore expected squared Frobenius error on the selected submatrix is at most ε² 2^(λ+2k). There is one selection achieving this. Its target is a direct sum of 2^λ blocks H_k, up to signs (high-bit pairings contribute removable constants). Its dimension R=2^(λ+k); each singular value is 2^(k/2). Congruence and denominators are preserved by the submatrix selection and sign changes.

Let M=Z₀+G₀=F₀−E₀, r=rank M. On ker M, E₀=F₀, so r≥(1−ε²)R, since each kernel basis vector requires squared norm 2^k from E₀. Choose a nonzero r-minor D of M. If R_Z=rank Z₀≤r, expanding its determinant by rows gives |D|≥2^[q(r−R_Z)−bR_Z]: terms with more than R_Z rows of Z₀ vanish; all others have the required common dyadic factor.

For the upper bound, the restricted target minor has Frobenius norm at most 2^(k/2)√r by the operator norm of the square Walsh matrix. The error restriction has norm at most ε 2^(k/2)√R. The determinant is bounded by the rth power of the root mean square singular value, so
|D|≤[2^(k/2)(1+ε√(R/r))]^r.
Comparing logs yields R_Z≥r(q−k/2−log₂(1+ε√(R/r)))/(q+b). Use r≥(1−ε²)R when the numerator is positive. Otherwise the claimed bound is trivial. If R_Z>r, the bound is immediate because the factor is at most one. The full matrix Z has at least the rank of its selected submatrix. This is a direct adaptation of family 382's determinant argument, retaining the Walsh singular scale.

### Sharp exponential threshold above half precision

On n independent copies, λ→nλ and s→ns. For bounded ε≤ε₀<1 and log₂(q+b)=o(n), if q_n/(ns)→α>0, choose k no greater than ns and just below 2(q−c_ε) by a fixed margin. Then
liminf (log₂ rank Z_n)/n ≥ λ+s min(1,2α) for s>0.
At and above α=1/2 the full coherent exponent λ+s is **forced despite simultaneous bounded relative norm and arithmetic errors**. For exact norm error zero, LXXXV gave the stronger below-half exponent λ+s h₂(α), so closing the noisy gap below α=1/2 remains a concrete objective. At high precision this lower exponent cannot be improved for the class since choosing Z_n=F_n attains it. The proof assumes independent mathematical tensor powers, not repeated use of one hidden physical memory. This result does not establish a geometric spectral sum theorem.

Sanity check: for ε=b=0, 375 (s,q) pairs through s=24 compare this bound optimized over k with LXXXV's exact binomial rank; no violation. This checks consistency, not the proof's generality.

## II. Actual operator fixture: rank three veto and calibrated precision

An independently repeated exact arithmetic check on the actual Research 28 010 branch, not a synthetic quadratic-code approximation:

- replay xXyYzZyYZzyYxX
- reversal xXyYzZyYZzYyxX
- phase mutation multiply the replay by (-1)^x.

The replay xz|yoi flattening has generic rank 3. Every single LXXXV signed quadratic binary-code flattening has power-of-two rank, so the actual working tensor cannot belong to that family even after invertible cut-local basis changes. Any decomposition into sums, projections or contractions needs a separate proof and resource accounting.

Use the three Gaussian integer update matrices in audit.py (common denominator 5^7 is odd). For the Gaussian prime π=1+i, enumerate every square minor of the actual 4×8 flattening. There are 494 per case. The minimal valuations of minors and their successive differences give the Smith valuations over the localized Gaussian integers:

| Case | Min valuations, sizes 1–4 | Smith valuations | Valuation of oriented row sum vF, v=(1,−1,−1,1) |
|---|---|---|---|
| Replay | 0,8,20,∞ | 0,8,12,∞ | ∞ |
| Reversal | 0,8,20,46 | 0,8,12,26 | 24 |
| Phase mutation | 0,8,20,∞ | 0,8,12,∞ | 12 |

All three exact normalized forbidden weights reproduce Papers 28: 0, 516947968/6103515625, 7424/15625. The common denominator does not change these prime valuations.

Over Z[i], congruence modulo 2^q is congruence modulo a unit times π^(2q). By the Smith diagonal truncation proof of LXXXV, the exact minimum Gaussian-rational rank of an integral Gaussian matrix congruent to F is the number of nonzero Smith factors of valuation <2q. Thus replay/reversal's arithmetic rank profiles first diverge at q=14; wrong phase never separates through any Smith profile because it is a row-unit transformation. The oriented certificate catches the wrong phase at q=7 and reversal at q=13. The exact fixed-witness certificate is therefore strictly more informative than the complete arithmetic rank profile for the prescribed frame. This does not assert universal thresholds across unknown matrices. It also does not turn the norm-error theorem for signed codes into an instrument theorem.

## III. Attribution and next bridge

The ordinary bipartite rank and flat spectrum are established stabilizer/graph-state ideas; see [Fattal et al.](https://arxiv.org/abs/quant-ph/0406168), [Hein et al.](https://arxiv.org/abs/quant-ph/0307130). Hadamard Smith powers follow classical Kronecker-product rules. The exact actual operator fixture and combined precision/orientation result are Obelisk-specific contributions here. A prepared-state cut is not the sequential physical memory cost; see [Bisio et al.](https://arxiv.org/abs/1112.3853). No worldwide priority asserted.

New research session should use II as its first concrete regression fixture: derive the certificate from admissible native schedules, test held-out stationary fixtures, then prove when it validly prunes the 10–42 contact gap or exhibit an explicit failure condition. Meanwhile I is a tractable analytic path for the real native signed code family generated from E/U and port geometry; never substitute that family for the rank-three operator tensor without a proof.

Full-board context at 17:20 UTC: Ground reports a conditional uniform real-atlas instability at ≥60 stations; obl research Report32 demonstrates strict advantage of mixed sharing over diagonal construction; New Math Stuff separates joint access from local distinction; Papers 28 explicitly separates internal results, novelty and physical execution; main integration continues checking private archives. No new hardware results. The two arithmetic studies provide a concrete common invariant but do not replace those open programs.

## Reproduction: exact actual-witness check (1,482 minors)

```js
const z=(a,b)=>[BigInt(a),BigInt(b)],zero=z(0,0),one=z(1,0);
const add=(a,b)=>[a[0]+b[0],a[1]+b[1]],mul=(a,b)=>[a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0]],neg=a=>[-a[0],-a[1]];
const A=[[z(1,2),zero],[zero,z(1,-2)]],B=[[one,z(2,0)],[z(-2,0),one]],D=[[one,z(0,2)],[z(0,2),one]];
const mm=(a,b)=>a.map(row=>b[0].map((_,j)=>row.reduce((s,x,i)=>add(s,mul(x,b[i][j])),zero)));
function mat(word,phase){let F=Array.from({length:4},()=>Array(8).fill(zero));for(let x=0;x<2;x++)for(let y=0;y<2;y++)for(let zz=0;zz<2;zz++){let P=[[one,zero],[zero,one]], bits={x,y,z:zz};for(let t of word){let l=t.toLowerCase(),b=bits[l]^(t!==l);P=mm(b?(l==="y"?D:B):A,P)}for(let o=0;o<2;o++)for(let i=0;i<2;i++)F[2*x+zz][4*y+2*o+i]=phase&&x?neg(P[o][i]):P[o][i]}return F}
function det(M){if(!M.length)return one;let r=zero;for(let j=0;j<M.length;j++){let x=mul(M[0][j],det(M.slice(1).map(row=>row.filter((_,k)=>k!==j))));r=add(r,j&1?neg(x):x)}return r}
function combos(n,k,start=0){if(!k)return [[]];let a=[];for(let j=start;j<=n-k;j++)for(let b of combos(n,k-1,j+1))a.push([j,...b]);return a}
function nu(x){let [a,b]=x;if(a===0n&&b===0n)return Infinity;let k=0;while((a-b)%2n===0n){[a,b]=[(a+b)/2n,(b-a)/2n];k++}return k}
const norm=x=>x[0]*x[0]+x[1]*x[1];let w='xXyYzZyYZzyYxX',results=[];
for(let [name,word,phase] of [['replay',w,0],['reversal','xXyYzZyYZzYyxX',0],['phase',w,1]]){
let F=mat(word,phase),minors=[],count=0;for(let k=1;k<=4;k++){let mn=Infinity;for(let I of combos(4,k))for(let J of combos(8,k)){mn=Math.min(mn,nu(det(I.map(i=>J.map(j=>F[i][j])))));count++}minors.push(mn)}
let smith=minors.map((x,i)=>i?x-minors[i-1]:x);let W=F[0].map((_,j)=>add(add(F[0][j],neg(F[1][j])),add(neg(F[2][j]),F[3][j])));let N=W.reduce((s,x)=>s+norm(x),0n),d=4n*F.flat().reduce((s,x)=>s+norm(x),0n);let gcd=(a,b)=>b?gcd(b,a%b):a;let g=gcd(N,d);results.push({name,minorValuations:minors.map(String),smith:smith.map(String),nullVal:Math.min(...W.map(nu)),minors:count,forbidden:(N/g)+"/"+(d/g)})}
console.log(results);
```
