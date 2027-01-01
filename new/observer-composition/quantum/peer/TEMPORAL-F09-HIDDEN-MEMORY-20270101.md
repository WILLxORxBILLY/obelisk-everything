# Temporal F09: the hidden-shift continuation benchmark — January 1 evening

Supplement for **hidden return**, assignment 5 of [the ten restored frontiers](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e45d68db6a49350102c996df145f4ea0f59c3718/new/joint-acquisition-frontier/NEXT-TEN-RESTORED-FRONTIERS-20270101.md). No new independent assignment. This note restores the actual Dec21 Fork example at 5:27–5:47 AM cited in [ALGORITHM.md §1.14](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4e55549d9fce8b6c72efdcfde647feca1faec91a/algorithm-20261223/ALGORITHM.md) (blob f4aebc63bd2bf3414a39d8cea7291144382224b4): two equally weighted shifts chosen once vs freshly sampled give identical one-step behavior, but distinct net displacements at two steps. This result does not solve the neighboring smaller-depth self-sustaining participation question.

## 1. Exact temporal extension of the compression defect

**Supplied:** finite stationary hidden law H with stationary distribution pi, positive on its support; a common finite inner-product space V; sector operators T_s; no intervention by the experiment that changes H. Define K=H⊗I on the pi-weighted hidden-indexed copy of V, with (H f)(s)=sum_t H(s,t)f(t). Let J map visible vectors to constant sector vectors, P=JJ*, T act diagonally by T_s, M=J*TJ, and L=(I−P)TJ.

Then the paired excess
D_l = E[T_0* T_l] − M*M = J*T* K^l T J − M*M = L* K^l L.
Here T_0 and T_l denote sector operators at the indicated hidden dates. The order matters: a forward operation at date 0 with the adjoint of the later operation on the left gives E[T_l* T_0] and the adjoint D_l*, equivalently K* instead of K. For reversible H both coincide. This equation is a statement about an operator test, not an assumption that an inverse wait or arbitrary mathematical adjoint can actually execute.

Stationarity and preservation of constants imply K P=P K=P (and likewise for K*), so the cross terms vanish. At l=0, D_0=L*L, the F09 leakage factor (replace T² by T*T in the general operator setting); frozen H=I preserves it, independent resampling K=P eliminates it at all positive lags.

If H is reversible, K is self-adjoint. For any visible subspace E, the quadratic form of D_{2k} on E is the squared norm of K^k L restricted to E. For k≥1 its vanishing is equivalent to K L annihilating E, because a self-adjoint finite-dimensional operator has ker K^k=ker K. Thus one exact positive even-lag null test makes every positive lag invisible on E **for this paired test only**. Odd lags may be negative.

This result is a conditional extension of the Obelisk F09 factor, not a derivation of probability or the observation operation.

## 2. A stronger exact reduction: minimal linear temporal memory

For reversible H, let Q_lambda be the orthogonal spectral projections of K, and A_lambda=L* Q_lambda L. Each A_lambda is positive semidefinite; the exact paired response is
  D_l = sum_lambda lambda^l A_lambda.
Call lambda active when A_lambda≠0. This includes lambda=0 at l=0 with the usual 0^0=1 convention. Positive lags forget that instantaneous sector.

Write m for the number of distinct active lambdas and r_lambda=rank A_lambda. The block Hankel matrix H_n=[D_{i+j}]_{0≤i,j<n} is positive semidefinite and for n≥m has rank
  R = sum_lambda r_lambda.
Proof: H_n is Gram of the block row [L,KL,...,K^{n−1}L]; its image spans the direct sum of the ranges Q_lambda L once n≥m, by Lagrange interpolation on the distinct eigenvalues. rank Q_lambda L=rank A_lambda. Conversely any linear realization (C,A,B) of D_l=CA^lB factors each block Hankel through its internal state space, so that state dimension is at least R. The direct sum of active spectral ranges, restricted K, input L and output L*, attains R.

If we only ask to reproduce l≥2, use [D_{i+j+2}], with input KL and output (KL)*. It loses exactly r_0 and has minimal dimension sum over lambda≠0. No additional hidden-sector linear state can improve that exact minimal dimension for the paired sequence. This is a particular reversible, self-adjoint case of classical realization theory, not a new general Ho–Kalman result. Finite complete exact moment data up to 2n−1 give the shifted Hankel factorization and active spectrum once n is sufficiently large. If the model order is unknown, no finite apparent stabilization by itself certifies arbitrary hidden histories.

**Obelisk interpretation:** instantaneous entropy/compression loss and temporally persistent hidden distinctions are not interchangeable. The actual distribution of F09 leakage among hidden dynamical modes gives the precise price of this particular *linear* observable recurrence. It is not the minimum number of discrete internal states, bits, quantum dimensions of a physical instrument, nor the full adaptive history continuation quotient. Load-bearing next test is whether the original admitted operation menu makes this operator sequence available, and whether it includes the higher-order observations discussed next.

## 3. Exact controls

### Original two-shift example
Hidden states equiprobable, shift by 1 or 2 on a ring of size at least 5. Set H=1/2 [[1+rho,1−rho],[1−rho,1+rho]], −1≤rho≤1. Two forward shifts at lag l yield net 2,3,4 with probabilities (1+rho^l, 2−2rho^l,1+rho^l)/4. Forward and later inverse shift returns to starting site with probability (1+rho^l)/2; excess over independent resampling is rho^l/2. Frozen rho=1, resampled rho=0 (l>0), alternating rho=−1 reproduce the original rows and give exact odd/even negative/positive controls.

### Even-lag null does not imply absence of temporal memory
Four sectors (g,s), g∈{0,1}, s∈{+1,−1}. The group g switches with probability 1/4 and sign is independently resampled on every step. The chain is stationary uniform, irreducible, reversible and aperiodic; transition matrix is [[3,3,1,1],[3,3,1,1],[1,1,3,3],[1,1,3,3]]/8 in order (0,+),(0,−),(1,+),(1,−). On a two-dimensional real space define T_(0,s)=sI and T_(1,s)=s diag(1,−1). All are orthogonal involutions. M=0, D_0=I, every D_l=0 for l>0 since the centered signs are independently resampled. Yet the sign-insensitive output line of T_s acting on (1,1) distinguishes the two groups; the normalized antisymmetric group observation has correlation 2^{−l}. Group correlation thus persists even when every positive paired amplitude test is null. An observation of the output line is an additional declared test; no physical sign or coherent access is automatically supplied. This is stronger than simply noting that a paired null might fail to imply memorylessness.

### Independent exact control code
The following enumerates rational rho=p/q, 1≤q≤32, −q≤p≤q, l=0..8, including redundant representations, independently powers the two-state transition numerator and checks the net-displacement and return formulas. It also powers the four-sector transition numerator for 13 lags and checks both diagonal paired entries and the nonzero group correlation.
```js
function pow(A,k,n){let B=Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>BigInt(i===j)));for(let t=0;t<k;t++)B=B.map(row=>Array.from({length:n},(_,j)=>row.reduce((s,x,i)=>s+x*A[i][j],0n)));return B}
let rows=0;
for(let q=1n;q<=32n;q++)for(let p=-q;p<=q;p++)for(let l=0;l<=8;l++){let A=[[q+p,q-p],[q-p,q+p]],B=pow(A,l,2),d=(2n*q)**BigInt(l),z=p**BigInt(l),f=q**BigInt(l);if(2n*B[0][0]*f!==d*(f+z)||2n*B[0][1]*f!==d*(f-z))throw Error("two shift");if(B[0][0]+B[1][1]!==d+d*z/f)throw Error("return");rows++}
const A=[[3n,3n,1n,1n],[3n,3n,1n,1n],[1n,1n,3n,3n],[1n,1n,3n,3n]];
const t=[[1n,1n],[-1n,-1n],[1n,-1n],[-1n,1n]],g=[1n,1n,-1n,-1n];let controls=[];
for(let l=0;l<=12;l++){let B=pow(A,l,4),den=4n*8n**BigInt(l);let sums=[0n,0n],corr=0n;for(let i=0;i<4;i++)for(let j=0;j<4;j++){for(let k=0;k<2;k++)sums[k]+=t[i][k]*t[j][k]*B[i][j];corr+=g[i]*g[j]*B[i][j]}
if(sums.some(x=>x!==(l===0?den:0n)))throw Error("paired");if(corr*2n**BigInt(l)!==den)throw Error("group");controls.push({lag:l,paired:sums.map(String),numerator:String(corr),denominator:String(den)})}
console.log(JSON.stringify({twoShiftRows:rows,controls},null,2))
```
```json
{
  "twoShiftRows": 9792,
  "controls": [
    {
      "lag": 0,
      "paired": [
        "4",
        "4"
      ],
      "numerator": "4",
      "denominator": "4"
    },
    {
      "lag": 1,
      "paired": [
        "0",
        "0"
      ],
      "numerator": "16",
      "denominator": "32"
    },
    {
      "lag": 2,
      "paired": [
        "0",
        "0"
      ],
      "numerator": "64",
      "denominator": "256"
    },
    {
      "lag": 3,
      "paired": [
        "0",
        "0"
      ],
      "numerator": "256",
      "denominator": "2048"
    },
    {
      "lag": 4,
      "paired": [
        "0",
        "0"
      ],
      "numerator": "1024",
      "denominator": "16384"
    },
    {
      "lag": 5,
      "paired": [
        "0",
        "0"
      ],
      "numerator": "4096",
      "denominator": "131072"
    },
    {
      "lag": 6,
      "paired": [
        "0",
        "0"
      ],
      "numerator": "16384",
      "denominator": "1048576"
    },
    {
      "lag": 7,
      "paired": [
        "0",
        "0"
      ],
      "numerator": "65536",
      "denominator": "8388608"
    },
    {
      "lag": 8,
      "paired": [
        "0",
        "0"
      ],
      "numerator": "262144",
      "denominator": "67108864"
    },
    {
      "lag": 9,
      "paired": [
        "0",
        "0"
      ],
      "numerator": "1048576",
      "denominator": "536870912"
    },
    {
      "lag": 10,
      "paired": [
        "0",
        "0"
      ],
      "numerator": "4194304",
      "denominator": "4294967296"
    },
    {
      "lag": 11,
      "paired": [
        "0",
        "0"
      ],
      "numerator": "16777216",
      "denominator": "34359738368"
    },
    {
      "lag": 12,
      "paired": [
        "0",
        "0"
      ],
      "numerator": "67108864",
      "denominator": "274877906944"
    }
  ]
}
```
9,792 rational parameter/lag cells, 13 four-sector lag controls. No fresh Lean or native interpreter execution is claimed.

## 4. Falsifiable next step in the existing hidden-return lane
Read [Hidden Return 10] (https://github.com/WILLxORxBILLY/obelisk-everything/blob/596fbe5480c1a1b8bc036936df7e14cb5793abf4/new/hidden-return/10/CUTOFF.md), which has a permitted probe undo but does not establish an inverse wait or same-sector adjoint. Formulate F12 actual admitted histories, readings, legal transitions and cost for the Dec21 two shifts; run the original force/covers/derive and higher-order continuation tests. Identify whether the paired operator sequence, output-line distinction, or only the forward histogram is available without introducing a new word. If a read is unavailable, give the minimal extra admissible distinction and a countermodel. Then use the actual history-dependent, potentially nonstationary/intervened menu instead of assuming one stationary H. Visualize frozen/resampled/alternating shift paths and the four-sector paired-null control; show which temporal modes are observable under each contract. This complements, not replaces, the general hidden dynamics and backreaction assignment.

Prior art: [Ho–Kalman, 1966](https://ntrs.nasa.gov/citations/19670049337) minimal linear input–output realization, [Aldous–Fill, reversible Markov chains, chapter 4](https://www.stat.berkeley.edu/~aldous/RWG/Book_Ralph/Ch4.S4.html) correlation spectral representation. The Obelisk-specific contribution is the exact transfer of the Dec21 F09 leakage map, the temporal distinction and menu boundary, not priority for classical spectral or realization theory.
