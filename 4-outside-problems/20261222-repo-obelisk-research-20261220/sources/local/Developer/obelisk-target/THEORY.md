# Rigorous-pass results (2026-12-08), corrected and re-verified

## Critical correction to the earlier scripts

`observe.py`'s original `krylov()` replenished its echelon basis with only the NEW rows each step,
undercounting the cumulative rank. Corrected version accumulates all `R L^k` rows in one basis.
All earlier headline numbers were recomputed with the corrected code; every conclusion below uses
the corrected numbers (and was cross-checked with an independent plain-dict modular implementation
and exact Fraction elimination at n<=6).

## Main finite theorem (computational evidence, all exact-modular at two primes 1000003/999983)

Cone3D(n) and Cone3DExactArea(n), sealed or g in {1,100}, n = 2..16:

```
cumulative rank of [R; RL; ...; RL^k] = min(n + k(n-1), n(n+1)),   saturating at k = n+2,
final blind dimension = 0.
```

n=1 is a degenerate counterexample (no links, blind dim 1). Target theorem: blind = {0} for all n>=2.

The actual pairing delta = u_I - u_II is visible (outside the blind space) at every tested n,g.

## Rival null spaces (corrected)

- FlatMeridian(n), any finite g: rank stuck at n forever; blind = n^2 of n(n+1). Mechanism: R L1 = 0
  and R L0 = M R (flat pooled 1D law), so blind space = ker R. Odd sector (n(n+1)/2) inside ker R by
  RS=R; even remainder n(n-1)/2 is the flat-fold sector (n=4: 10 odd + 6 even = 16).
- MatchedCylinder(n): first step n -> 2n-1, then stuck; blind = (n-1)^2.
- OrderedTableHalfDiagonal(n): stuck at n; blind = n(n-1)/2.
- WeightedTable(n), OrderedTable(n): full rank, blind 0 (staircase like the cone).
- Exterior-only pooled sensor on the two-sheet cone: blind n(n+1)/2 at g=0; blind 0 for every tested
  g>0 (1/100, 1, 100) at n=4,8,12,16. Computed, not proved for all n,g.

## Mechanism controls (constructed separable sheets; corrected code)

Single sealed triangle, radial/depth laws chosen independently, n=4,8,12:

- equal laws (flat/flat, ring/ring, r^2/r^2): blind = n(n-1)/2;
- unequal laws (ring/flat, flat/ring, 2x-flat/flat, r^2/ring): blind = 0;
- open rectangle: unequal laws still leave (n-1)(2n-1)-ish blind sector (9,49,121 at n=4,8,12), so the
  seal is necessary too.

Conclusion: **sealed triangle + unequal radial/depth laws** is the mechanism, not ring weight per se.

## Sector decomposition

Even sector (dim n(n+1)/2): ranks [n, n, n+(n-1), n+2(n-1), ...] (increment n-1 from k>=2).
Odd sector: [0, 0, n-1, 2(n-1), ...] (opens at k=2 because L S != S L on the ring host).
Sum reproduces the full staircase.

## Proof routes identified

- Radial chain rates 2(k+1)/(2k+1), 2k/(2k+1) = Legendre recurrence; free eigenfunctions P_k(x),
  eigenvalue 2(x-1) (verified exactly n=4,8,16). Depth chain = flat reflecting chain (sine basis).
- Reduced even-sector system on the triangle (i>=j) computed exactly (reduced2.py); its staircase
  matches the even-sector restriction. Next step: product-eigenbasis diagonalization and a
  Vandermonde-type nonvanishing determinant, or boundary induction with Schur complement.

## Literature audit (LITERATURE.md)

Verdict: the exact rank staircase and the weighted-vs-flat blind dichotomy are **not covered** by
Alpers-Gritzmann dynamic tomography, Zeng et al. ensemble observability, Higgins-Jochmans latent-Markov
identification, Araruna et al. simultaneous parabolic observability, Choulli/Hao integral-observation
inverse problems, static Ryser/Hajdu-Tijdeman tomography, aggregate Markov estimation, or graph-signal
observability. Not a routine corollary of any cited theorem either; the phenomenon is qualitatively
anticipated (static two-marginals non-unique; dynamics lift ambiguity). Web-indexed audit as of
2026-12-08.

## Status

Conjecture with strong exact evidence up to n=16, a mechanism, a literature gap, and identified proof
routes. No general-n proof yet. n=1 excluded. Partner-exchange g and diagonal-membrane rate are
different operators (WeightedTable vs MatchedCylinder limits). delta is not odd; P2 (carrier) and P4
(time-1 bound) remain separate from the umbrella observability statement.

## Large-n confirmation (2026-12-08, later pass)

Two independent probe batteries (results in `probe/PROBE.md`, `probe2/PROBE.md`):
- Cone3D g=0 at n=17..32: staircase `min(n+k(n-1), n(n+1))` true at every k, blind=0, saturation k=n+2 (n=32: N=1056, ranks up to 1056).
- Cone3DExactArea n=17,20,24,32: identical staircases, blind=0.
- Cone3D g in {1/3,2/7,5} at n=4..32: rank lists identical to g=0, blind=0.
- Odd n (9..23): same staircase, blind=0.
- MatchedCylinder n=20,24,32: blind exactly (n-1)^2 = 361,529,961; FlatMeridian n=20,24,28,32: blind exactly n^2 = 400,576,784,1024; WeightedTable n=16..32: blind 0.
- Prep I-II gap: outside the blind space on every cone/WeightedTable probe; inside on all Flat/Cylinder controls.
No anomalies in 78 probed cases; both primes agree everywhere.

## All-finite-g evidence (2026-12-08)

Generic-in-g modular ranks at n=4,6,8: full rank at random g modulo four primes (1000003, 999983,
998243, 1000033), and no integer g in 0..40 causes a rank drop mod either test prime. Combined with
identical rank lists at g=0,1/3,2/7,1,5,100 up to n=32, the evidence says partner exchange never
reduces pooled observability at tested sizes. Still not a proof for all finite g and all n.
(A full symbolic Q(g) elimination timed out at n=4; the modular specialization argument above was used instead.)

## Wavefront structure (2026-12-08)

Tracking which cells supply each step's new pivots shows a clean wavefront: at k=0 the sensor sees
the n depth-bin sums; at k=1 the n-1 exterior cells of the rim column j=0; at each later k exactly
n-1 new independent directions appear, sweeping cells in order of increasing... (k=2+: cells at
diag-distance pattern (I,1,3),(E,2,1),... then the diagonal halves enter last, with the final
single pivot (I,n-1,n-1) at k=n+1... observed: last pivot at k=n+2 total). The increments are
exactly n-1 per step from k=1 onward, matching the staircase. This wavefront picture is the
basis for the boundary-induction proof attempt.

## Flat-fold theorem (proved, /tmp/flatnull/FLAT.md -> FLAT-FOLD.md)

On FlatMeridian(n), for every finite g: R L1 = 0 and R L0 = K R with K the n x n reflecting path
generator, hence R L(g)^k = K^k R and B = ker R, dim n^2. Lemmas: RS=R (odd sector in ker R),
L(g)S=SL(g), exchange invisible to R. Verified exactly n=1..8 and mod p up to n=64.

## Exact-over-Q confirmation (2026-12-08, exactB/RESULTS.md)

The staircase min(n+k(n-1), n(n+1)) with blind=0 is confirmed EXACTLY over Q (Fraction Gaussian
elimination, three independent implementations agreeing) for Cone3D and Cone3DExactArea at
n=2..6, g=0 and g=1. Combined with two-prime modular verification to n=32 and generic-g modular
checks, the conjecture now has exact-arithmetic confirmation at small n and modular confirmation to n=32.

## Exact-over-Q to n=8 (2026-12-08, exactC/RESULTS.md)

Corrected cumulative Krylov over Q confirms rank[R;RL;...;RL^k] = min(n+k(n-1), n(n+1)) EXACTLY at
n=4..8 for Cone3D (g=0 and g=1) and Cone3DExactArea (g=0), blind dim 0 in all 13 cases, each step
asserted equal to evaluate.rank() of the plainly stacked matrix, with mod-p cross-checks agreeing.
This also retracts the earlier exactA claim of min((k+1)n,N): that was an echelon_add duplicate-pivot
bug in exactA; the true formula is min(n+k(n-1), n(n+1)).

## Structural theorems proved for all n (2026-12-08, spec/PROOF.md, 195 checks pass)

- Thm 1 (decoupling): at g=0, L = diag(L_E, L_I); in c=(u_E+u_I^T)/..., d=... coordinates the two-sheet
  system splits into two independent single-sheet triangle systems driven by L_E and L_I^T with the
  SAME sensor P on each: rank[R;RL;...;RL^k] = rank{(P L_E^j, P (L_I^T)^j): j<=k}. Rank-preserving,
  verified n=2..13 two primes. So L+ = L_E and L- = L_I^T exactly.
- Thm 2 (closed forms): L_E and L_I^T on T+ = {(p,q): p>=q} have explicit entries (radial rh_p,
  vertical r_p on E; swapped on I), verified entry-by-entry vs arena n=2..10.
- Thm 3 (rectangle product): on the full n x n rectangle, L_rect = K_rad (+) K_vert exactly, a
  commuting sum; K_vert is the flat DCT-II chain; K_rad is the Legendre chain with rates
  2(p+1)/(2p+1), 2p/(2p+1).
- Thm 4 (obstruction): the TRIANGLE is NOT the truncated rectangle product. The diagonal halving
  changes the diagonal entries (vertical entry 2 instead of 1 into diagonal cells), so no product
  eigenbasis on the triangle; this is why the staircase is not trivial.
- Thm 5 (induction skeleton): rates are n-independent; inner block of L_E(n) relates to L_E(n-1)
  with exact diagonal corrections; sensor rows restrict.
- REMAINING GAP: the exact n-1-per-step growth of the JOINT pair-Krylov rank (*). Verified n=2..16
  (two primes) and exactly over Q to n=8; no completed general-n proof yet. n-induction is blocked
  by the outer-ring coupling plus Thm 4's obstruction.

## Boundary-peeling lemmas (2026-12-08, proof2/PROOF.md, 58 checks pass)

- Lemma 3 (exact, Fractions, n=3..8): L_n on the core {i,j<=n-2} equals L_{n-1} off-diagonal plus a
  diagonal leak supported on the outermost core cells.
- Lemma 4 (peeling tower, verified n=3..14 two primes): sub-systems S_m (cells i,j<=n-1-m) have
  maximal staircase rank_k = (n-m)(k+1) for m>=1, and rank_k(S_0) = rank_k(S_1)+1, yielding the cone's
  first n steps n+k(n-1).
- Lemma 5: any diagonal perturbation of Cone3D(b) keeps the maximal staircase.
- Negative results (verified): no literal cell wavefront (cell indicators enter only at the final
  step); prefix/moment functionals do not span the Krylov rows; no product eigenbasis on the
  triangle (L_E spectrum is not a sum of 1D spectra; even-projected block stuck at rank n, so all
  growth comes from mirror-mismatch blocks).
- REMAINING GAP: the Core Lemma (maximal staircase of the leak-perturbed cone) for general n is the
  single obstruction. Recommended next attack: induction on n via the core/ring block form with a
  Schur complement, proving a boundary-supported diagonal leak adds exactly one rank per step per
  sensor bin; FlatMeridian (RL=KR, symmetric perturbation) is the proved contrast case.

## Spectral route (2026-12-08)

- The amount generator L is reversible w.r.t. weight w = 1/vol (density form D^{1/2} L D^{-1/2} with
  D = diag(1/vol) is symmetric exactly, float max-asym ~1e-16 at n=3,4,6,8). So L is diagonalizable
  with real spectrum.
- Nullity of L is exactly 2 at g=0 (two disconnected sheets); the kernel is spanned exactly by the
  per-sheet volume vectors v_E, v_I, and BOTH are sensor-visible (R v_E != 0, R v_I != 0, exact).
- Aside from the zero eigenvalue, the spectrum is simple at every tested n (n=2..12 float; one cluster
  at 0 only). Every eigenvector is outside ker R (float check, 0 killed at n=4,6,8).
- Consequence: observability holds iff (spectrum simple away from 0) and (no eigenvector in ker R) —
  because u blind => R E_lambda u = 0 for all lambda => each eigencomponent vanishes. Both conditions
  are verified numerically; proving them for all n (simplicity of spectrum of the cone generator + sensor
  sees every eigenvector) is a clean route to the general-n theorem, possibly easier than the Core Lemma:
  the generator is a reversible Jacobi-type perturbation of a Legendre-chain tensor product.

## Core-lemma isolation (2026-12-08, core/CORE.md)

- The Core Lemma is exactly equivalent to claim (M): the b(k+1) core-pair Krylov rows (P A^j | P B^j),
  j<=k<=b-1, are independent; an explicit b(k+1)xb(k+1) minor (echelon pivots) is nonzero mod two
  primes for b=2..13 and over Q for small b. Upper bound rank_k <= b(k+1) is trivial.
- Ring-only subsystems of the core split into two explicit Jacobi chains: T_E a rank-3 perturbation of
  the DCT chain -(4I+2 Path); T_I the Legendre Jacobi chain plus wall correction. Sensor is cyclic on
  both; gcd(charpoly T_E, charpoly T_I)=1 exactly over Q for b<=8.
- Negative: A and B are not spectrally related (not isospectral / diag-similar / transpose-similar);
  naive ring/inner split of the Krylov space fails mid-range; filtration/Schur/interlacing approaches
  all reduce to (M) itself.
- Best self-contained sub-target: (M-ring) — cyclicity + coprimality of the two ring Jacobi
  characteristic polynomials for ALL b (a concrete Legendre-vs-perturbed-DCT polynomial identity).
  But (M) does not follow from (M-ring) alone.

## All-rational-g full rank certificate (2026-12-08, allg/ALLG.md)

For Cone3D(n) at n=4,5,6, an explicit N x N minor M(g) of the observability matrix O_{n+2}(g) has
det M(g) = const x (single irreducible polynomial in g of degree 31 / 57 / 96 resp.) with NO rational
roots and nonzero constant term (exact over Q via Bareiss + Lagrange interpolation, holdout-verified,
factored with sympy). Hence the pooled Krylov rank is full N = n(n+1) for EVERY rational partner
strength g at n=4,5,6 — not just sampled g. Caveat: real irrational roots are not excluded by this
certificate. (Direct sympy rank over QQ(g) confirmed full at n=2,3; timed out at n=4 but implied by
det M(0) != 0.)

## Spectral verification (2026-12-08, /tmp/spectral/charpoly_results.txt, exact over Q, n=2..18)

Single-sheet operators L_E, L_I^T (Triangle T+): nullity 1 each (eigenvalue 0 simple per sheet),
spectrum SIMPLE (all eigenvalues distinct within each sheet), and the two sheet spectra DISJOINT off 0
(gcd of charpolys = x) — all verified exactly over Q for n=2..18. Full L = diag(L_E, L_I) therefore has
nullity exactly 2 (0 is the only multiple eigenvalue) and simple spectrum elsewhere.
Combined with reversibility (w=1/vol) and the exact fact that the two null vectors are the per-sheet
volume vectors with R v != 0, the spectral route to observability needs only: (S3) no nonzero eigenvector
in ker R for all n (task_262 verifying mod p n=2..16). If S1-S3 hold for all n, then B_n = {0} for all
n>=2 follows: u blind => R E_lambda u = 0 for every eigenvalue => (simplicity) each eigencomponent is a
multiple of the eigenvector and R doesn't kill it => E_lambda u = 0 for all lambda => u = 0.

## Combinatorial structure finalized (2026-12-08, krylovtheory-NOTES.md, exact Q + mod p, n=2..10)

- Correction: the true split at g=0 is the E/I block split (no E-I links), L = L_E (+) L_m, with the
  SAME sensor rho on each triangle (rhoE = rhoI); mirror-even/odd is NOT the invariant split since
  [S,L] != 0.
- Reduced triangle operators explicit for all n: volumes r_a off-diag, r_a/2 on diag; E-side
  h-edge cond r_a, v-edge cond rh_a; I-side swaps the two conductances.
- Light cone: 5-point stencil, support grows one anti-diagonal layer per step.
- Region identity: n + k(n-1) = (k+1)n - k = first k+1 rows minus k diagonal cells on the n x n grid.
- Induction outline: rank_{k+1} - rank_k = n-1 for k=1..n, +1 at k=n+1, then 0; verified at every k
  for n<=10, but the induction step itself is not yet proved for general n.

## S3 verified (2026-12-08, VIS.md): no eigenvector in ker R, n=2..16

Per-eigenvalue test over GF(p^d) (all irreducible factors of the charpoly, both primes) plus full PBH
rank = N: zero R-killed eigenvectors at every tested n (n=2..16 mod two primes; n=2..8 exactly over Q;
extended-field closure test n=2..10 all zero). lambda=0 kernel = span{v_E, v_I}, both R-visible exactly.
Subtlety handled: R-injectivity on ker f(L) over the ground field is NOT the right proxy; the decisive
tests are the per-eigenvalue extended-field solve and PBH rank, both clean.

Spectral route to "observable for all n>=2" now rests on exactly three claims:
(S1) simple spectrum off 0 for all n — verified exactly over Q, n=2..18;
(S2) disjoint sheet spectra off 0 for all n — verified exactly over Q, n=2..18;
(S3) no eigenvector in ker R for all n — verified mod two primes n=2..16, exact Q n=2..8.
Given reversibility (diagonalizable), S1+S2+S3 imply B_n = {0} for all n>=2.
