# p06-loop-threshold: the loop and its threshold (S7, R14, T2)

Agent-written, 2026-11-11, scratch work, unfiled. Every number below comes from a script in this
folder. Command for any script `X.py`:
`cd /private/tmp/claude-501/-Users-will-Developer-obelisk/d4e1903d-3bf1-4bc1-9d3d-f31bea4fa4ad/scratchpad/swarm/p06-loop-threshold && PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python X.py`
Saved outputs sit beside each script as `X.out`.

## Verdicts

| id | verdict | label | one line |
|---|---|---|---|
| S7a (numbers) | HOLDS, with one number not converged | COMPUTED, PROVED | 276 places = lattice N=23; 0.251 is the uniform weighting (exact lattice value 1/(4cos^2(pi/48)) = 0.25107, limit exactly 1/4); 0.595 is the "unit emission spread over the strip" weighting, whose limit is about 0.606, so 0.595 is 2% off its limit. |
| S7b (pattern shapes) | HOLDS UNDER STATED CONDITIONS | PROVED, COMPUTED | First pattern one-signed (whole plane together) under every weighting; centred exactly at half height only when the weighting is symmetric under swapping the down and across arms; with surface-area weighting it sits at height 0.38. Second pattern has exactly one node (top against bottom) for every weighting tested. |
| S7c (switching-on) | HOLDS (exact condition given) | PROVED, COMPUTED | With a saturating response g (g(0)=0, nondecreasing, strictly concave, bounded) and no interior drive, a nonzero state exists iff g'(0) * lambda1(M) > 1; it is then unique, positive everywhere, and reached from any positive start. With a nonzero interior drive there is no sharp threshold. |
| S7d (sketch: opening the door lowers the threshold) | FAILS AS STATED; repaired version holds | PROVED, COMPUTED | Under the owner's conservation rule with the taken-in share kept as work, opening the door RAISES the threshold, strictly and monotonically. It can lower it only if the interior sends energy back: at most by a factor pi^2/8 = 1.234 (uniform weighting) if the interior is passive, without bound only if the interior gives back more than it took in. |
| R14 | HOLDS UNDER STATED CONDITIONS; repaired form | PROVED | Through the surface alone, two places share only if they are in the same direction theta. The interior is the only channel that can join different directions. |
| T2 (raise or lower) | SETTLED: raise (passive interior); lower only with interior return (bounds given) | PROVED, COMPUTED | Theorem T2(i)-(ii) below. |
| T2 (merge or split) | SETTLED: taking in can only split; sending back through the interior can only merge; within a direction patterns neither merge nor reorder (for product-form weightings) but a broad band of take-in can make them nearly split | PROVED, COMPUTED | Theorem T2(iii) below; the thread-E sketch "can only fuse" holds for the return channel only. |

## Exact statements

### Setting (common to everything below)

[INFERENCE, a modelling choice stated so it can be checked] Fix one direction theta. Under S3
(brief, section 4) a place at (r, h) with 0 < r <= 1, 0 < h <= 1, r + h > 1 sends one arm straight
down to the surface at height a = 1 - r and one straight across to height b = h. It lights the
strip of surface between heights a and b (length d = b - a = r + h - 1). Places with r > 1 or
h > 1 fail the cast (an arm misses the slanted surface); they are left out of the operator, not
legislated away: each such case is simply "lights no strip under S3", and what it does otherwise
is open by the owner's word.

- Lattice: r = i/N, h = j/N, i, j in {1..N}, i + j > N. Count N(N+1)/2; N = 23 gives 276.
- Surface weight w(t) >= 0 on heights t in [0,1]; place factor c_x > 0.
- Strip-overlap operator (geometry only):
  M_xy = sqrt(c_x c_y) * integral over (strip x intersect strip y) of w(t) dt.
  Equivalently M = Ks W Ks^T with Ks(x,t) = sqrt(c_x) 1[a_x < t < b_x].
- Surface Gram operator G(t,t') = sum over places covering both t and t' of c_x. M and the
  surface operator W^(1/2) G W^(1/2) have the same nonzero characteristic values; a surface
  pattern phi gives the place pattern v = Ks W phi.
- Send-back share rho(t) in [0,1] (non-uniform allowed): what arrives at height t is returned
  rho(t) times, the rest (1 - rho(t)) is taken in (S2, W20). Loop operator M_rho = Ks W R Ks^T,
  R = diag(rho).
- Interior return (door open with a responding interior): of what is taken in at t, a share is
  sent back out at heights t' by a nonnegative kernel Gamma(t', t). Loop operator
  M_B = Ks B W Ks^T with B = R + Gamma (I - R). "Passive" means sum over t' of Gamma(t',t) <= 1
  (never returns more than it took in).
- Loop dynamics (S7): e = g(M e + f), e >= 0, f >= 0 the interior's drive. Equivalent continuous
  form du/dt = -u + M g(u) + f with e = g(u) (same fixed points; Lyapunov function
  E = -1/2 e^T M e - f^T e + sum_x integral_0^{e_x} g^{-1}, for M symmetric).

Weightings used (all stated; the first and fourth reproduce the session numbers):

1. `uniform`: w = 1, c = 1 (surface length, every place equal).
2. `area`: w = 1 - t (surface area of the ring at height t, radius 1 - t), c = 1.
3. `atten`: w = 1, c = exp(-2 gamma d), gamma = 2 (the removal medium of S6a, exp(-gamma d) per
   pass, entering twice).
4. `footprint`: w = 1, c = 1/d^2 (each place spreads one unit over its strip and reads back the
   strip's average).
5. `ringplace`: w = 1, c = r (places weighted by the ring they stand for around the axis).

### Claim S7a: the session numbers

Under weighting 1 at N = 23: lambda2/lambda1 = 0.25107. Under weighting 4 at N = 23:
lambda2/lambda1 = 0.59477. Exact lattice formula (weighting 1): the characteristic values are
lambda_n = (N+1) / (4 N sin^2(n pi / (2N+2))), so lambda2/lambda1 = 1/(4 cos^2(pi/(2N+2))),
which tends to 1/4 from above with error about (pi/(2N+2))^2 / 4. Continuum (weighting 1):
lambda_n = 1/(n^2 pi^2) (per unit place area), ratio exactly 1/4, surface patterns sin(n pi t),
place patterns v_n(a,b) = (cos n pi a - cos n pi b)/(n pi). Weighting 4 converges like 1/N to about
0.606.

### Claim S7b: shapes

(i) For every weighting with c > 0 and w > 0, the first pattern is positive at every place and
on the whole surface, and lambda1 is simple. (ii) If the weighting is unchanged by swapping r and
h (weightings 1, 3, 4), every pattern is symmetric or antisymmetric about half height; the first is
symmetric, so its surface centre is exactly 1/2. (iii) For product-form weightings
(c_x = alpha(a_x) beta(b_x) and any w; this covers 1, 2, 3, 5), all characteristic values are
simple and the n-th surface pattern has exactly n - 1 sign changes; the second therefore sets the
top against the bottom. The node of the second pattern sits at 1/2 for weightings 1, 3, 4, at
0.386 for 2 and 0.458 for 5.

### Claim S7c: switching-on condition

Assume M symmetric, entrywise nonnegative, irreducible (true for one direction: the place with
r = h = 1 lights the whole surface and overlaps every strip), lambda1 its largest value, v1 > 0 its
pattern. Let g: [0, inf) -> [0, inf) be continuous, nondecreasing, bounded, g(0) = 0, with
g(y)/y strictly decreasing for y > 0 (strict concavity through 0 is enough), and
beta = g'(0+) = lim g(y)/y in (0, inf]. Let f = 0.

- If beta lambda1 <= 1: e = 0 is the only fixed point in [0, inf)^X, and the iteration
  e <- g(M e) tends to 0 from every start (geometrically when beta lambda1 < 1).
- If beta lambda1 > 1: there is exactly one nonzero fixed point e*; e* > 0 at every place; the
  iteration converges to it from every start that is positive at every place; e* is aligned with v1
  near the threshold.
- If f > 0 somewhere (the interior drives the surface), there is exactly one fixed point for every
  beta, and it is positive: no sharp switching-on.
- A sign-changing pattern n (signed deviations, g odd, about the rest state) becomes unstable at
  beta lambda_n = 1. About a nonzero operating point u0 the local condition is
  lambda1(D^(1/2) M D^(1/2)) > 1 with D = diag(g'(u0)).

### Claim R14

Places in different directions theta have strips on different generator lines, which meet only at
the apex A (one point, measure zero). Hence M_xy = 0 whenever theta_x != theta_y: M is
block-diagonal by direction, for every weighting and every rho. Repaired form: "Through the
surface alone, sharing happens only between places of the same direction; any coupling between
directions has to pass through the interior (a return kernel Gamma that moves energy from one
direction's strip to another's)." The wider reading of W7, "the same space", is the owner's and is
not touched.

### Theorem T2 (the door and the threshold)

Assumptions: the setting above; one direction (or a union of directions with M block-diagonal);
g as in S7c; the threshold is beta*(B) = 1/lambda1(M_B), the gain at which the rest state stops
being the only state (S7c with M replaced by the loop operator).

(i) Taking in, nothing returned (the owner's rule, W20, with the absorbed share kept as work).
If 0 <= rho <= rho' <= 1 pointwise, then lambda_n(M_rho) <= lambda_n(M_rho') for every n, so every
pattern's threshold rises or stays when more is taken in. If rho' > 0 everywhere and rho != rho',
the first inequality is strict. Bounds: rho_min lambda1(M_1) <= lambda1(M_rho) <= rho_max
lambda1(M_1); hence beta*(1)/rho_max <= beta*(rho) <= beta*(1)/rho_min. Corollary (hardening, R2's
candidate form): if rho(t, s) is nondecreasing in time s at every height, then beta*(s) is
nonincreasing: a loop held just below threshold that keeps hardening its soft patches moves
toward switching on, and switches on once beta >= beta*(s) (delayed onset).

(ii) Taking in, some returned through the interior. With B = R + Gamma (I - R):
 - Local return (Gamma = diag(gamma)): exactly (i) with rho_eff = rho + gamma (1 - rho). The
   threshold falls below the mirror's (rho = 1) only if rho_eff > 1 somewhere, which needs
   gamma > 1 there: the interior gives back more than it took in (stored energy released).
   It is at or below the mirror's whenever rho_eff >= 1 everywhere.
 - Passive return that moves energy between heights (columns of B sum to <= 1):
   lambda1(M_B) <= max over t' of integral w(t) G(t,t') dt. For weighting 1 in the continuum this
   is max t'(1 - t')/2 = 1/8, against the mirror's 1/pi^2: the threshold can fall by at most a
   factor pi^2/8 = 1.2337, and that bound is reached only by sending everything back at half
   height. Returning it at the base instead raises the threshold (factor 41 at N = 200).
 - Active return (columns summing above 1): no lower bound; the threshold can be made as small
   as wanted.

(iii) Merge or split.
 (a) Coupling graph (who shares with whom): taking in multiplies entries by rho, so it only
 removes couplings; components can only split, never merge. In the cone lattice they split only by
 isolating places whose whole strip lies where rho = 0 (the full-strip place couples every other
 place with any lit surface). Sending back through the interior adds nonnegative entries, so
 components can only merge, never split; across directions it is the only way to merge (R14).
 With a symmetric cross-direction return, the first patterns of two equal directions, which were
 separate and equal, become one leading pattern with both directions in phase, and the
 out-of-phase pattern falls below it.
 (b) Within one direction, product-form weightings: for every rho (non-uniform, zeros allowed)
 the patterns stay simple, keep their order, and the n-th keeps n - 1 sign changes on the lit
 surface. Taking in moves nodes and centres (e.g. rho = t moves the first pattern's centre to
 0.62) but never merges two patterns or swaps them.
 (c) Near-splitting: a broad band of full take-in drives lambda2/lambda1 toward 1, so the parts
 above and below the band switch on at almost the same gain, effectively independently. The gap
 1 - lambda2/lambda1 stays positive (b) but has no positive lower bound. For the non-product
 weighting 4, reordering does occur (15 of the random profiles tested; one with the two-node
 pattern above the one-node pattern).

## Proofs and computations

### P1. S7a numbers and convergence [COMPUTED]

`overlap.py` builds the place lattice and M exactly (strip endpoints are multiples of 1/N, so
cutting the surface into N bins of width 1/N is exact for any w and c). `run_s7.py`
(output `run_s7.out`) solves the full 276 x 276 problem at N = 23:

| weighting | lambda1 | lambda2/lambda1 | lambda3/lambda1 |
|---|---|---|---|
| uniform | 60.9855 | 0.2511 | 0.1124 |
| area | 31.8662 | 0.2316 | 0.1009 |
| atten (gamma=2) | 7.3995 | 0.4791 | 0.2657 |
| footprint | 321.1544 | 0.5948 | 0.4233 |
| ringplace | 49.4928 | 0.2160 | 0.0941 |

So the session's 0.251 and 0.595 are reproduced to every digit given, and identify the two
weightings it used (uniform and footprint). `surfaceG.py` computes the surface Gram matrix in
closed form by cumulative sums; `convergence.py` (output `convergence.out`) checks it against the
full problem at N = 23 for all five weightings, then refines to N = 1600 (1,280,800 places):

| weighting | N=23 | N=100 | N=400 | N=1600 | limit (estimate) |
|---|---|---|---|---|---|
| uniform | 0.251074 | 0.250060 | 0.250004 | 0.250000 | 1/4 exactly (P2) |
| area | 0.231555 | 0.231283 | 0.231428 | 0.231477 | about 0.2315 |
| atten | 0.479089 | 0.469449 | 0.467646 | 0.467216 | about 0.4671 |
| footprint | 0.594774 | 0.602924 | 0.605222 | 0.605826 | about 0.6060 (Richardson 2*0.605826 - 0.605623) |
| ringplace | 0.215964 | 0.215828 | 0.215952 | 0.215992 | about 0.2160 |

All converge; the uniform ratio converges like 1/N^2, the footprint ratio like 1/N (differences
halve with each doubling). The footprint kernel has the closed form G(t,t') =
ln(t'(1-t)/(t'-t)) for t < t' (by direct integration of (b-a)^-2 over a < t, b > t'), checked in
`footprint_kernel.py` (`footprint_kernel.out`); its logarithmic singularity on the diagonal is
square-integrable, so the continuum operator is compact and the slow 1/N convergence is expected
[INFERENCE for the rate].

Pattern descriptors at N = 1600 (`convergence.out`): sign changes of the first three surface
patterns are 0, 1, 2 for every weighting and every N; first-pattern surface centre 0.5000
(uniform, atten, footprint), 0.3824 (area), 0.4766 (ringplace); node of the second pattern 0.5000,
0.3859, 0.4578 respectively.

### P2. Exact lattice and continuum formulas for the uniform weighting [PROVED]

Number bins 1..N. A place with down-arm bin A and across-arm bin B covers bins A+1..B, with
0 <= A < B <= N. It covers both m <= m' iff A <= m - 1 and B >= m', so
G_{m m'} = m (N + 1 - m') for m <= m'. This is (N+1) times the inverse of
T = tridiag(-1, 2, -1) of size N, whose inverse is min(m,m')(N+1-max(m,m'))/(N+1) (check:
T applied to column m' of that matrix gives the unit vector, by direct substitution of the two
linear pieces). With W = I/N, the nonzero characteristic values of M are those of (1/N) G =
((N+1)/N) T^(-1). The eigenvalues of T are 4 sin^2(n pi/(2N+2)), with eigenvectors
sin(n pi m/(N+1)); hence lambda_n = (N+1)/(4N sin^2(n pi/(2N+2))) and
lambda2/lambda1 = sin^2(x)/sin^2(2x) = 1/(4 cos^2 x), x = pi/(2N+2). At N = 23 this is 0.251074,
matching `convergence.out` to all printed digits for N = 10 ... 1600.

Continuum: places fill the triangle 0 <= a < b <= 1 with unit density. Let (K phi)(a,b) =
integral_a^b phi. Then M = K K* and K* K is the integral operator on [0,1] with kernel
integral over {a < min(t,t'), b > max(t,t')} da db = min(t,t')(1 - max(t,t')), the Green's
function of -d^2/dt^2 with zero ends. Its eigenfunctions sin(n pi t) with eigenvalues
1/(n^2 pi^2) form a complete orthogonal system of L^2[0,1], so these are all its nonzero
characteristic values; K K* and K* K share nonzero characteristic values with multiplicity
(standard: K phi is an eigenvector of K K* whenever phi is one of K* K with nonzero value). The
place patterns are K sin(n pi .) = (cos n pi a - cos n pi b)/(n pi). The first is positive on the
whole triangle and largest at a = 0, b = 1 (the place at r = h = 1 that lights the whole surface);
the second, (cos 2 pi a - cos 2 pi b)/(2 pi), is positive for strips lying mostly below half height
and negative for strips mostly above. Ratio exactly 1/4.

### P3. Shapes [PROVED, with one cited step]

(i) M is entrywise nonnegative and, within one direction, irreducible, because the place with
a = 0, b = 1 overlaps every strip (if c > 0, w > 0). Perron-Frobenius: lambda1 simple, v1 > 0.
The surface pattern phi1 = Ks^T v1 / lambda1 (up to the weight) is then positive too.
(ii) The map (a,b) -> (1-b, 1-a) (swap r and h, i.e. swap the down arm and the across arm)
sends the lattice to itself and t -> 1-t on the surface. If w(1-t) = w(t) and c is unchanged, M
commutes with this involution, so each simple eigenvector is even or odd under it; v1 > 0 is even,
so the first surface pattern is symmetric about t = 1/2. Weightings 1, 3, 4 satisfy this; 2 (area,
w = 1-t) and 5 (c = r) do not, and the computed centres move off 1/2 (0.38, 0.48).
(iii) Product form c = alpha(A) beta(B): for bins k <= l, G_kl = psi_k chi_l with psi_k =
sum_{A <= k} alpha_A increasing and chi_l = sum_{B > l} beta_B decreasing, both positive. Write
G_kl = chi_k chi_l tau_min(k,l) with tau = psi/chi strictly increasing. The matrix
[tau_min(k,l)] equals U Delta U^T with U lower triangular of ones and Delta =
diag(tau_1, tau_2 - tau_1, ...) > 0 (check: (U Delta U^T)_kl = sum over m <= min(k,l) of Delta_m =
tau_min). So its inverse U^(-T) Delta^(-1) U^(-1) is tridiagonal with off-diagonal entries
-1/Delta < 0. Restricting to any subset Z of bins (the lit part, rho > 0) keeps this form
(tau restricted is still strictly increasing). With Q = diag(w rho) on Z, the symmetric surface
operator S = Q^(1/2) G_Z Q^(1/2) has inverse Q^(-1/2) D_chi^(-1) J D_chi^(-1) Q^(-1/2), a Jacobi
matrix (symmetric tridiagonal) with negative off-diagonals. Simplicity: for a Jacobi matrix with
nonzero off-diagonals, an eigenvector is fixed by its first entry through the three-term
recurrence, and that entry cannot vanish (else the whole vector does), so every eigenvalue is
simple. Sign changes: the eigenvector of the k-th smallest eigenvalue of a Jacobi matrix with
negative off-diagonals has exactly k-1 sign changes (Sturm oscillation; Gantmacher and Krein,
"Oscillation matrices and kernels") [MEMORY for this step]; the largest values of S are the
smallest of S^(-1). This step is also [COMPUTED]: `t2.py` stress test, 2000 random piecewise
rho profiles (with zeros) per weighting, zero violations of the counts (0,1,2) for uniform, area
and atten (`t2.out`).

### P4. Switching-on (S7c) [PROVED; illustrated COMPUTED]

Write T(e) = g(M e) on the nonnegative orthant; T is monotone (M >= 0, g nondecreasing) and
bounded by C = sup g.

No nonzero state when beta lambda1 <= 1: g(y) < beta y for every y > 0, because g(y)/y is
strictly decreasing and its limit at 0+ is beta, so at any y > 0 it is strictly below beta. If e = T(e), e >= 0, e != 0, then (M e)_x > 0 for some x (M has no
zero column) and e_x = g((Me)_x) < beta (Me)_x there, e_y <= beta (Me)_y elsewhere. Pairing
with v1 > 0: v1.e < beta v1.Me = beta lambda1 v1.e <= v1.e, a contradiction. Convergence for
beta lambda1 < 1: v1.T(e) <= beta lambda1 v1.e, so v1.e_k decays geometrically, and v1 > 0 bounds
every entry.

Existence when beta lambda1 > 1: since g(y)/y -> beta > 1/lambda1, for small eps,
T(eps v1)_x = g(eps lambda1 v1_x) >= eps v1_x. The sequence T^k(eps v1) is nondecreasing (by
monotonicity) and bounded by C, so it converges, by continuity to a fixed point e_low >=
eps v1 > 0. The sequence T^k(C 1) is nonincreasing (T(C1) <= C1) and converges to a fixed point
e_high >= e_low.

Uniqueness among positive states: let e, e' > 0 be fixed points and s = max{s : s e <= e'} > 0. If
s < 1, then e' = T(e') >= T(s e) and T(s e)_x = g(s (Me)_x) > s g((Me)_x) = s e_x at every x
(g(sy) > s g(y) for 0 < s < 1, y > 0, from g(y)/y strictly decreasing), so e' > s e strictly and s
was not maximal. Hence s >= 1, e' >= e; by symmetry e = e'. So e_low = e_high = e*, and every start
e0 > 0 lies (after one step, T(e0) <= C1 and T(e0) > 0) between some eps v1 and C 1, so its orbit
is squeezed to e*. Any nonzero fixed point is positive at every place (irreducibility, g(y) > 0 for
y > 0), so e* is the only nonzero one.

With f > 0: T_f(e) = g(Me + f) satisfies T_f(0) = g(f) >= 0, so iterates from 0 rise to a fixed
point; the same scaling argument holds because g(s y + f) >= g(s(y + f)) > s g(y + f) for s < 1;
uniqueness follows and the state is positive whatever beta: no threshold.

`switchon.py` (`switchon.out`), N = 23, g = tanh and g = y/(1+y): at beta = 0.9/lambda1 and
0.99/lambda1 the state decays to below 1e-10; at 1.01/lambda1 a positive state appears with cosine
1.0000 to the first pattern; at 2/lambda1 cosine 0.96-0.98. Same with rho = t, where the
threshold is 1/31.87 instead of 1/60.99. With f = 1e-3 at beta = 0.5/lambda1 a positive state
exists.

### P5. R14 [PROVED]

A strip lies on the generator line of the cone surface at angle theta_x, between heights a_x and
b_x. Two generator lines at different angles meet only at the apex (height 1), a single point,
which has zero surface measure; so the overlap integral defining M_xy is 0. Nothing else in M
couples places. Only a non-diagonal interior return Gamma (P6) can create a nonzero entry between
directions.

### P6. Theorem T2 [PROVED; COMPUTED checks]

(i) M_rho' - M_rho = Ks W (R' - R) Ks^T is positive semidefinite when rho' >= rho, so by
Courant-Fischer lambda_n(M_rho) <= lambda_n(M_rho') for all n. Bounds: rho_min M_1 <= M_rho <=
rho_max M_1 in the same order. Strictness: the nonzero values of M_rho are those of the
nonnegative matrix A = G Q_rho (Q = W R); with A' = G Q_rho', A' >= A entrywise, A != A', and A'
irreducible when rho' > 0 (G > 0 entrywise because of the full-strip place). Let y > 0 be the left
Perron vector of A' and x >= 0, x != 0, a Perron vector of A. Then lambda1(A') y.x = y.A'x >=
y.Ax = lambda1(A) y.x. If equal, y.(A' - A)x = 0, so (A' - A)x = 0, A'x = lambda1(A) x with x >= 0;
for irreducible A' the only nonnegative eigenvector is the positive Perron vector with value
lambda1(A'), so x > 0, and (A' - A)x = 0 with x > 0 forces A' = A, a contradiction. Hardening
corollary: apply (i) at each pair of times.

(ii) Local return is (i) with rho_eff. If rho_eff <= 1 everywhere, (i) gives lambda1 <=
lambda1(mirror); so a threshold below the mirror's needs rho_eff > 1 somewhere, i.e. gamma > 1.
Passive redistribution: the nonzero values of M_B = Ks B W Ks^T are those of B W G (cycle the
product). For any nonnegative matrix, lambda1 <= the largest column sum, and column sums of a
product are bounded by ||B||_1 ||W G||_1 <= 1 * max over l of sum_k w_k G_kl. For the uniform
continuum, integral_0^1 min(t,t')(1 - max(t,t')) dt = t'(1-t')/2, maximal 1/8 at t' = 1/2. The
bound is attained by B = (send everything to height t*) = e_{t*} 1^T, a rank-one matrix whose only
nonzero value is (1^T W G)_{t*}. `t2.py` (`t2.out`, N = 200): bound / mirror = 1.2336 (pi^2/8 =
1.2337), attained by returning at height 0.502 (1.2336); returning at the base gives 0.0244 of the
mirror's value; 300 random passive interiors never exceed 0.7605; local return rho = 0.5,
gamma = 0, 0.5, 1, 1.5 gives 0.50, 0.75, 1.00, 1.25 of the mirror's value, rho = 0.2, gamma = 2
gives 1.80.

Absorption-only numerics (`t2.out`, N = 200), lambda1 relative to the mirror, all within
[rho_min, rho_max], and monotone along three paths of increasing take-in (21 steps each, all four
weightings):

| rho profile | uniform | area | atten | footprint |
|---|---|---|---|---|
| 0.5 everywhere | 0.500 | 0.500 | 0.500 | 0.500 |
| rho = t (soft at the base, hard near A) | 0.521 | 0.418 | 0.543 | 0.570 |
| rho = 1 - t (soft near A) | 0.521 | 0.614 | 0.543 | 0.570 |
| 0.2 below half height, 1 above | 0.659 | 0.476 | 0.727 | 0.786 |
| random in [0.1, 1] | 0.538 | 0.551 | 0.537 | 0.541 |
| rho = 0 on band 0.4-0.6 | 0.642 | 0.684 | 0.646 | 0.725 |
| rho = 0 below 0.3 | 0.873 | 0.753 | 0.916 | 0.934 |

Note with the area weighting: softness at the wide material end costs more (0.418) than softness
near A (0.614), because there is more surface at the base; with the symmetric weightings the two
are equal. [INFERENCE] This is the threshold-side form of W17/W18 ("lower towards material there
is more surface area").

(iii)(a) Entries of M_rho are integrals of rho w c over overlaps, so supp M_rho is contained in
supp M_1: edges only disappear, components only split. A place whose strip meets {rho > 0} in
positive measure is coupled to the full-strip place, which meets every such strip; so the lit
places form one component and the rest are isolated. With return, M_B = M_rho + Ks Gamma (I - R) W
Ks^T, the second term nonnegative: edges only appear, components only merge (this is the
thread-E sketch, which holds for this channel). Two directions (`t2.py`, N = 100, half of what is
taken in returned): with no cross-return the two first patterns are equal (0.08352 each) and
separate; with 30% of the return crossing, the leading pattern is shared 50/50 and in phase
(0.08352) and the out-of-phase one falls to 0.07099. With unequal rho (0.7 and 0.6) and no
crossing the harder direction switches on first (0.08874 vs 0.08352); with crossing the leading
pattern spans both, 68% in the harder direction.
(b) is P3(iii) applied with Q = W R.
(c) `split.py` (`split.out`, N = 200): rho = 0 on a centred band of width delta; gap
1 - lambda2/lambda1:

| delta | 0 | 0.1 | 0.3 | 0.5 | 0.7 | 0.9 |
|---|---|---|---|---|---|---|
| uniform | 0.750 | 0.694 | 0.555 | 0.402 | 0.245 | 0.084 |
| area | 0.769 | 0.753 | 0.754 | 0.805 | 0.869 | 0.882 |
| atten gamma=2 | 0.532 | 0.421 | 0.225 | 0.103 | 0.038 | 0.008 |
| atten gamma=8 | 0.126 | 0.030 | 0.002 | 0.000 | 0.000 | 0.000 |
| footprint | 0.396 | 0.285 | 0.137 | 0.057 | 0.017 | 0.002 |

With the area weighting the lower part dominates and the gap grows instead. Footprint
reorderings found: nodal counts (0,1,3) and (0,2,1) in random profiles (`split.out`).

## Testable hypotheses

H1 (onset gain). Measured: in a synthetic world built on S3 strips, a saturating response and no
interior drive, the smallest gain at which a lasting nonzero state appears. Predicted:
1/lambda1(M_rho), within lattice error (e.g. 1/60.99 at N = 23, uniform, mirror). Refuted by an
onset more than a few percent away. Synthetic: yes, directly.

H2 (second pattern needs more gain). Measured: gain at which the top-against-bottom pattern
first grows. Predicted: lambda1/lambda2 times the first onset: 4 (uniform), about 1.65
(footprint), about 2.14 (atten gamma = 2). Refuted by a different ratio; the measured ratio also
tells which weighting the world follows. Synthetic: yes.

H3 (taking in raises the threshold). Measured: onset gain before and after lowering the send-back
share anywhere, with no interior return. Predicted: never lower. Refuted by any lowering, which
would show the interior is returning energy. Synthetic: yes; on real records only if some proxy
for send-back share exists (not available now).

H4 (a big drop means release). Measured: ratio of mirror threshold to observed threshold.
Predicted: above pi^2/8 = 1.234 (uniform) only if the interior returns more than it took in.
Refuted by a larger drop in a world whose interior is built passive. Synthetic: yes. [INFERENCE]
A link to R6 (combustion) if such drops are seen.

H5 (delayed onset under hardening). Measured: time to onset when rho rises with absorbed work and
the gain is fixed between the mirror's threshold and the initial one. Predicted: onset happens,
after a delay, and never if the gain is below the mirror's threshold. Refuted by onset below the
mirror's threshold without interior return. Synthetic: yes.

H6 (directions are independent unless the interior joins them). Measured: correlation of onset
between different directions. Predicted: none without a cross-direction interior return; with
it, a shared in-phase leading pattern. Synthetic: yes.

H7 (where the first pattern sits says how the surface is weighted). Measured: height of the
first pattern's centre on the surface. Predicted: 1/2 for weightings symmetric in the two arms,
0.38 when weighted by surface area. Synthetic: yes; it discriminates weightings.

## What rests on what

- Everything rests on S3 (strip geometry under W1) and on S2's candidate form rho/(1 - rho)
  (W20; the form itself is the other assistant's, section 3c, not the owner's).
- The threshold reading rests on the S7 loop form e = g(M e + f) (thread-E, agent-written), and on
  g being saturating with g(0) = 0. With f > 0 there is no sharp threshold at all.
- The "raise" verdict of T2 rests on reading W20's "absorbed energy is work that then changes the
  interior structure" as: the taken-in share does not come back on the loop's timescale. The
  "lower" cases need an interior return (W5 leaves the door open to it); the size of the
  possible drop depends on whether the interior is passive.
- The hardening corollary rests on R2's candidate form (absorbed work raises rho).
- R14 rests on S3 with strips of zero angular width; S6's smearing in the meridian plane does not
  change it; any spreading around the axis would.
- The weightings are choices: which one the model means is not settled by any owner word; H2 and
  H7 are the measurements that would choose.
- Activation, the cone's shape, the cylinder, L3 and the "nothing" landing rule are not used or
  touched; places failing the cast are left out of M without a rule about them.

## Not done

- The footprint continuum limit (about 0.606) is extrapolated, not computed in closed form.
- The nodal-count step for product-form weightings is cited from memory (Sturm, Gantmacher-Krein)
  and checked numerically, not proved here in full.
- A delayed interior return (time lag) could produce oscillation rather than a steady pattern; not
  analysed (possibly relevant to W11).
- Post-threshold competition between patterns, and the full nonlinear state for beta well above
  threshold, are only illustrated (cosine 0.96 at twice threshold), not analysed.
- Three-dimensional spreading around the axis and the S6 smearing walk were not built into M.
- Places with r > 1 or h > 1 were left out; what they light (if anything) is open by the owner's
  word.
- No literature was opened for this package; the cited theorems are standard and labelled.
