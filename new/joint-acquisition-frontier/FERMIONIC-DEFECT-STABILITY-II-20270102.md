# Fermionic zero-set stability II — 3/16 universal bound and sharp noncommuting two-dimensional case

2027-01-02. Addendum to [stability I](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1e1c96d48048a1864a6a864a747ebcc2bd2f8ca4/new/joint-acquisition-frontier/FERMIONIC-DEFECT-STABILITY-20270102.md) and [Claude G/H/H′](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6b658af3cb75eb4926d106e218f86448e3dc91dd/deep-pass-20261222/candidates-20270101/CROSS-FAMILY.md). Dreamer supplied the majorization route, subsequently checked by parent from the raw Schur reduction. Parent adds the exact low-dimensional/2D-block sharp result below. Written matrix theorem and exact polynomial certificate; not a new Lean formalization or external referee review.

Let P≽0 real symmetric, Wᵀ=−W, and P+WᵀW≼I. Define U=W−P and the natural-log determinant functional
```
G=(1/2) log[det(I+WWᵀ)^(1/2) det(I−U)/det(I+UUᵀ)].
```
The old 1/16 universal coefficient is superseded:
```
4G ≥ Σ_i log[(1+p_i+2p_i²)/(1+p_i²)²] ≥ (3/4) Tr(P−P²).
```
Equivalently G≥(3/16)Tr(P−P²). Furthermore for P,W of size at most two, and any simultaneous orthogonal decomposition into invariant blocks of size at most two, including noncommuting blocks, the sharp stronger bound holds:
```
G≥(1/4) Tr(P−P²).
```
This is unconditional finite real matrix mathematics. The physical fermionic GM2 assertion for a maximally mixed A is conditional on the separate replica determinant identity of historical paper03. General P,W sharp coefficient lies in [3/16,1/4]. All-X general GM2 positivity not solved.

## 1. Universal spectral strengthening

Put R=(I−W)⁻¹, N=P^(1/2)RP^(1/2), S=sym N, K=NNᵀ. As proved in stability I by block Schur and the coupled constraint, 4G=log det(I+2S+K)−2log det(I+K) and 2S≽P+K. Moreover K≼P. Hence
```
4G ≥ log det(I+P+2K)−2log det(I+K).
```
Let p_i,k_i be descending eigenvalues of P,K. The matrix determinant rearrangement gives the bound
```
4G ≥ Σ f(p_i,k_i),   f(p,k)=log(1+p+2k)−2log(1+k).
```
For completeness the required rearrangement follows by minimizing log det(I+P+2QKQᵀ) over orthogonal Q. At a minimizer, stationarity along every skew generator X implies the commutator of QKQᵀ with (I+P+2QKQᵀ)⁻¹ is zero (pair against every X under trace). Thus the minimizer commutes with P. Simultaneously diagonalize; for a≥b,c≥d, (a+c)(b+d)≤(a+d)(b+c), so matching decreasing eigenvalues minimizes the positive product. This is the needed Fiedler-type order, here proved directly.

On support(P), S≻0, so N is invertible there and positive p_i,k_i have the same cardinality. Zero directions contribute zero. R is a contraction. For each r, operator norms of exterior powers give
```
∏_{i≤r} σ_i(N) ≤ ∏_{i≤r} p_i,   ∑_{i≤r} log k_i ≤ ∑_{i≤r} log(p_i²).
```
No coordinatewise comparison k_i≤p_i² is assumed. Write x_i=log k_i, y_i=log(p_i²), and g_p(x)=f(p,e^x). Both x_i,y_i≤0. Its negative derivative is
```
h(p,k)=2k(p+k)/[(1+k)(1+p+2k)],  k=e^x.
```
h is nonnegative and increasing in p,k on [0,1]². Indeed the factor k/(1+k) increases with k, and (p+k)/(1+p+2k) has derivatives (1+k)/(1+p+2k)^2 in p and (1−p)/(1+p+2k)^2 in k. Thus g_p is concave in x and the weights h(p_i,k_i) are nonincreasing in i. By concavity and summation by parts,
```
Σ [g_{p_i}(x_i)−g_{p_i}(y_i)]
 ≥ Σ h(p_i,k_i)(y_i−x_i)
 = h_m Δ_m + Σ_{i<m}(h_i−h_{i+1}) Δ_i ≥0,
Δ_i=Σ_{j≤i}(y_j−x_j)≥0.
```
This proves the spectral term with k replaced by p², without assuming commuting matrices. Finally for 0≤p≤1, the ratio L=(1+p+2p²)/(1+p²)² is 1+(p−p⁴)/(1+p²)². Hence log L≥(L−1)/L=p(1−p)(1+p+p²)/(1+p+2p²)≥(3/4)p(1−p), because 1+p−2p²≥0.

The stronger projection/partial-isometry estimates from stability I now give ||P−Π||_1≤(32/3)G, ||WΠ||_F²≤(32/3)G and ||Y−Y₀||_F²≤(32/3)G. The latter concerns covariance blocks, not a universal full-state distance guarantee.

## 2. New sharp noncommuting 2D block theorem

Orthogonally diagonalize P=diag(p,q), 0≤q≤p≤1. A real skew 2×2 W is w times the standard skew matrix, possibly with opposite orientation, which does not affect the determinant. Put a=1+w². The covariance constraint is equivalent to 1≤a≤2−p. Define s=p+q, t=pq, δ=p(1−p)+q(1−q)=s−s²+2t.

Exact determinant expansion gives
```
G=(1/2) log L,
L=num/den,
num=a(a+s+t),
den=a²+s²−2t+t²+2t(a−1).
```
In particular num−den=a(s−t)+4t−s²−t². We claim
```
F(a)=2[a(s−t)+4t−s²−t²]−δ a(a+s+t)≥0.
```
Since δ≥0 this is a concave quadratic in a; prove the inequality at a=1 and a=2−p. If p=0 it is trivial; otherwise write q=pr, 0≤r≤1. The exact Bernstein basis coefficients in (p,r) of F(1) of bidegree (4,3), multiplied by 36, are
```
0  0  0  0
9 12 15 18
6 12 14 12
0  9  6  0
0 24  0  0
```
Those of F(2−p) of bidegree (5,3), multiplied by 30, are
```
0  0 0  0
0  0 0  0
6  4 2  0
12 9 3  0
12 16 6 12
0 20 0  0
```
Rows correspond to p powers in the Bernstein basis, columns to r. All are nonnegative. These certificates follow by elementary polynomial expansion: the monomial p^h r^t has Bernstein coefficient binom(i,h)binom(j,t)/(binom(d,h)binom(e,t)) in degree (d,e), with coefficients zero for i<h or j<t. See exact BigInt replay `fermionic-2d-bernstein-check.js`; no numerical sign decision. The nonnegative Bernstein basis on [0,1]² proves both endpoints and thus F(a)≥0.

Consequently L≥1 and (L−1)/L≥δ/2. Since log L≥(L−1)/L, G≥δ/4. This includes arbitrary noncommutation of P and W in real dimension two, not only commuting P and W. One-dimensional blocks have W=0 and the scalar bound of stability I. Determinants multiply and trace adds under simultaneous orthogonal block decomposition; the theorem follows for any such one-/two-dimensional blocks. The constant is sharp with W=0, p→1. No assumption that arbitrary real PSD/skew pairs can be so block-diagonalized.

## 3. Verification, interpretation and next move

The universal derivation was independently reconstructed by the parent from the proposed majorization route; 27,846 two-dimensional Dreamer numerical controls were reported, not proof. New parent checker `fermionic-spectral-check.js` generates 16,500 fresh coupled cases (seed 20270102, dimension2–12), checks spectral lower and new 3/16 universal / sharp 2D bound. Minimum G/trace ratios general .2511234784939895; commuting .2508761763889534; rank-one .25025063019689475. Floating-point evidence is supplementary only. The two endpoint Bernstein tables independently verified using exact rational integer arithmetic.

The local conjecture now narrows further: test whether every admissible real pair can be reduced to a direct sum of extremal 1–2 dimensional blocks **at the level of this determinant inequality**, not by falsely asserting simultaneous block diagonalization. Alternatively find a genuine irreducible dimension≥3 counterexample, including nontrivial covariance constraints. Priority for the independent manuscript remains proving historical replica determinant and complete positivity across all X. This result does not equate the Dec21 compression defect, S10 convolution purity, and GM2; connecting their observation contracts is an additional theorem.

## Handoff

The independent Claude deep-pass assignment should incorporate this addendum and exact certificate without restarting publication work. The master / entropy lanes may use the revised stability constants with their actual hypotheses. No direct session delivery is asserted; files are append-only on the shared isolated research branch. Worldwide novelty is unverified.
