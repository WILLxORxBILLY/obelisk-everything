# p04-medium: the medium between a place and the surface (removal or smearing)

Agent-written, 2026-11-11, package `p04-medium`, for claims S6, T6, R9 of the shared brief.
Scripts and their saved outputs are in this folder:
`walk.py` (output `walk_output.txt`), `walk_core.py` (the same recursion, imported by `t6.py`),
`t6.py` (output `t6_output.txt`). Command for each:
`cd <this folder>; PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python <script>`.

## Verdicts

| Claim | Verdict | Label | One line |
|---|---|---|---|
| S6(b) the two-cast walk: everything arrives after exactly d steps, inside the strip; a = 0 is the right-angle rule | HOLDS UNDER STATED CONDITIONS | [PROVED] [COMPUTED] | Holds on the lattice for any a; "inside the strip" needs the strip to be on the cone (place with r <= 1); for r > 1 part of the strip is below the base, an open case enumerated in E5. |
| S6(b) closed form | HOLDS | [PROVED] [COMPUTED] | Exact landing distribution given as a finite sum over runs (Prop. 1); cast-point share is exactly (1-a)^(d-1) for any split; continuum limit is the telegraph (Goldstein-Kac) law with an explicit Bessel density (Prop. 3). |
| S6 session table (a = 0.1; d = 4, 16, 64) | HOLDS UNDER STATED CONDITIONS | [COMPUTED] | Reproduced exactly (72.9/27.1, 20.6/52.2, 0.13/83.8) only with the convention "no switch before the first step" and "middle half" = strip indices d/4 <= k <= 3d/4 inclusive; at d = 4 that "middle half" is everything off the cast points; with strict bounds it is 9.1%, 41.4%, 80.9%. |
| S6(a) removal exp(-gamma d) | HOLDS (as a model; accounting proved) | [PROVED] [COMPUTED] | Arrivals = e^(-gamma d) x the sharp two-point cast; emitted = arrived + removed; the shape is unchanged. |
| S6(a+b) both | HOLDS | [PROVED] [COMPUTED] | Factorises exactly: arrivals = e^(-gamma d) x smearing distribution, when removal is the same for both headings. |
| S6 "they differ testably: removal drops the total, smearing holds the total and drops sharpness" | HOLDS UNDER STATED CONDITIONS | [PROVED] [COMPUTED] | True when the total over the whole strip is measured and emission is known (or equal across places). FAILS if only the cast points are watched: there smearing at a is indistinguishable from removal at gamma = -ln(1-a) (Prop. 6). |
| T6 removal vs smearing vs both | RESOLVED: neither is forced; they are separate, jointly identifiable parameters | [PROVED] [COMPUTED] | Two straight lines in d (log total arrival; log cast-point share of the arrival) give gamma and -ln(1-a) separately; synthetic test recovers all three cases. |
| R9 "far out must emit harder to register" | FAILS AS STATED; REPAIRED VERSION HOLDS | [PROVED] [COMPUTED] | Holds for a sharp arrival under every medium (exponential cost), and for total arrival under removal; FAILS for total arrival under pure smearing (no extra cost at all); for arrival at one middle surface cell under smearing the cost grows only like sqrt(d). |

## Exact statements

**E0. Geometry used (from the brief, S3; arithmetic re-checked here, [PROVED] in E1).** A place at
(r, h) outside the cone (r > 1 - h), one direction theta. Its cast length is d = r + h - 1 > 0. The
down arm lands at height 1 - r, the across arm (toward the axis) lands at height h; the strip it
lights is the part of the surface (same theta) between those heights. Lattice: cell size eps, d
measured in cells (an integer, d >= 1). Strip index k = number of down steps, k = 0 is the across
cast point (landing height h), k = d is the down cast point (landing height 1 - r); the landing
height for index k is h - k eps.

**E1. The two-cast walk (S6(b)).** The place emits an amount; a share p_D heads down, p_X = 1 - p_D
heads across. Each step moves the amount one cell in its current heading. Between consecutive
steps (d - 1 occasions; none before the first step) the heading switches with chance a in [0, 1],
independently. K is the number of down steps. Equivalently, as a deterministic split of amounts:
u_D(t+1, k+1) = (1-a) u_D(t, k) + a u_X(t, k), u_X(t+1, k) = (1-a) u_X(t, k) + a u_D(t, k).

*Lemma 1 (arrival).* Every path arrives on the surface after exactly d steps, at strip index K, and
is strictly outside the cone before that. [PROVED]

*Proposition 1 (closed form).* Write b = 1 - a, n = d - k. For d >= 2:
P(K = d) = p_D b^(d-1), P(K = 0) = p_X b^(d-1), and for 0 < k < d

  P(K = k) = sum_{j >= 1} a^(2j-1) b^(d-2j) C(k-1, j-1) C(n-1, j-1)
           + sum_{j >= 1} a^(2j) b^(d-1-2j) [ p_D C(k-1, j) C(n-1, j-1) + p_X C(n-1, j) C(k-1, j-1) ].

For the even split p_D = 1/2 this is

  P(K = k) = sum_{j=1}^{min(k,n)} C(k-1, j-1) C(n-1, j-1) [ a^(2j-1) b^(d-2j) + a^(2j) b^(d-2j-1) (d-2j)/(2j) ]

(second term read as 0 when 2j = d). [PROVED] [COMPUTED: `walk.py` section 1, max discrepancy
3e-12 against the recursion over d up to 64, seven values of a, three splits; compact form 6e-17.]

*Corollary 1 (share on the two cast points).* P(K = 0) + P(K = d) = (1 - a)^(d-1), for every split
p_D. [PROVED]

*Proposition 2 (moments).* With rho = 1 - 2a:
E[K] = d/2 + (p_D - 1/2)(1 - rho^d)/(1 - rho) (for a > 0; = d p_D at a = 0);
for the even split, Var K = (1/4)[ d (1 + rho)/(1 - rho) - 2 rho (1 - rho^d)/(1 - rho)^2 ],
so Var K = d (1 - a)/(4a) + O(1) for fixed a in (0, 1). [PROVED] [COMPUTED: section 1.]

*Proposition 3 (continuum limit).* Let eps -> 0 with the strip length L = d eps fixed and the
switching chance a = beta eps (beta = switching rate per unit length). Put lambda = beta L (the
expected number of switches over the cast) and xi = K/d in [0, 1] (0 = across point, 1 = down
point). Then xi converges in distribution to the law with atoms e^(-lambda) p_X at 0 and
e^(-lambda) p_D at 1, and for the even split the density on (0, 1)

  g(xi) = lambda e^(-lambda) [ I0(z) + lambda I1(z)/z ],   z = 2 lambda sqrt(xi (1 - xi)),

(I0, I1 the modified Bessel functions). The amounts obey, in the lateral coordinate x = 2k - t
(heading down moves x by +1, across by -1, speed 1), the system
d_t u_D + d_x u_D = -beta (u_D - u_X), d_t u_X - d_x u_X = +beta (u_D - u_X), so the total
p = u_D + u_X obeys the telegraph equation d_tt p + 2 beta d_t p = d_xx p. At beta = 0 it is the
wave equation (d'Alembert, S4); for lambda large it is diffusion, d_t p = (1/(2 beta)) d_xx p,
with Gaussian landing profile of variance (in strip fraction) about (1-a)/(4ad). [PROVED]
[COMPUTED: section 3: the density integrates to 1 - e^(-lambda) to 6 digits; sup error between
d P[k] and g(k/d) falls 0.060, 0.014, 0.0035, 0.0009, 0.0002 for d = 16 ... 4096 at lambda = 1.6.]

**E2. Removal (S6(a)).** Each step keeps the share q = e^(-gamma) of what moves and removes the
rest into the medium (the account "removed"). No switching (a = 0): the amount lands on the two
cast points only, p_D e^(-gamma d) on the down point and p_X e^(-gamma d) on the across point.

**E3. Both.** Switching with chance a and keeping q per step, with gamma the same for both
headings.

*Proposition 4 (factorisation).* Under E3 the arrival at strip index k is e^(-gamma d) P_a(K = k),
with P_a the law of Proposition 1. [PROVED] [COMPUTED: section 4, max discrepancy 2.5e-16.]
If removal depends on the heading (gamma_D != gamma_X) the factorisation fails; then the
arrival at k is the walk law tilted by e^(-gamma_D k - gamma_X (d-k)), which also shifts the
landing profile toward the less-removed arm. [PROVED: immediate from the path weight.]

**E4. What is conserved (Proposition 5).** [PROVED] [COMPUTED: section 5.]
- Smearing (gamma = 0): (i) the total amount in flight is exactly constant at every step and all
  of it arrives, at the same step d (no spread in arrival time); (ii) the heading imbalance
  Delta(t) = sum(u_D - u_X) is NOT conserved for 0 < a < 1: Delta(t) = (1 - 2a)^(t-1) Delta(1);
  (iii) at a = 0 (and only for a in {0, 1}) the down amount and the across amount are each
  conserved, which is exactly the right-angle rule; (iv) the sum of squares
  Q(t) = sum (u_D^2 + u_X^2) never increases (strictly decreases whenever some cell holds unequal
  down and across amounts and 0 < a < 1): smearing loses sharpness, never amount; (v) for the even
  split the mean landing index is d/2, the strip's middle.
- Removal: emitted = arrived + removed exactly, with arrived = e^(-gamma d) x emitted; the shape
  of the arrival (the two-point cast and its split) is conserved; the amount on the surface is
  not.
- Both: emitted = arrived + removed, arrived = e^(-gamma d) emitted, and the cast-point share of
  what arrives, (1-a)^(d-1), does not depend on gamma.
- In none of the three is anything conserved at the surface by the medium itself: the surface
  rule (S2, arrival = sent back + taken in) acts on what arrives and is untouched by this package.

**E5. Enumerated case: strips that run past the base ([INFERENCE], not legislated).** For r <= 1
the whole strip, heights 1 - r to h, is on the cone. For r > 1 the down cast point (height 1 - r)
is below the base; indices k > h/eps land below height 0, where there is no cone surface. Under
smearing the share that would land there is sum_{k > h/eps} P(K = k), computable from
Proposition 1; under removal it is p_D e^(-gamma d). The brief records the owner's words that he
does not want a rule yet on whether a cast can land on "nothing" ([OWNER] "i don't yet want to
impose any rule on whether the cast from expressionspace onto the cone can't land on "nothing""),
so the cases are only listed: that share (a) is not counted as arrival, (b) is counted as arriving
on the base disc, or (c) is something else to be decided. Nothing below assumes any of them; all
statements are for r <= 1 or for arrivals counted over the whole strip as indexed.

**E6. Separating measurement (T6), Proposition 6.** For a place at cast length d with known
emission e, let A(d) = total arrival over its strip / e and S(d) = arrival on the two cast points /
total arrival. Then
- removal: A = e^(-gamma d), S = 1;
- smearing: A = 1, S = (1 - a)^(d-1);
- both: A = e^(-gamma d), S = (1 - a)^(d-1).
So ln A and ln S are straight lines in d with slopes -gamma and ln(1 - a), and the pair of slopes
names the medium. Confound: the cast-point arrival alone, A S, equals e^(-gamma d)(1-a)^(d-1); pure
smearing at a and pure removal at gamma* = -ln(1 - a) give cast-point arrivals in the fixed ratio
1/(1 - a) at every d, so with unknown emission (or a free overall constant) they cannot be told
apart from cast-point records. [PROVED] [COMPUTED: `t6.py`, last block.]

**E7. Emission needed (R9).** A place at cast length d, even split, target arrival T*:

| target | removal | smearing | both |
|---|---|---|---|
| sharp (on the two cast points together) | T* e^(gamma d) | T* (1-a)^(-(d-1)) | T* e^(gamma d) (1-a)^(-(d-1)) |
| total over the strip | T* e^(gamma d) | T* (no increase with d) | T* e^(gamma d) |
| one surface cell at the strip's middle | (nothing arrives there; impossible) | T* / P_a(K = d/2) ~ T* sqrt(pi d (1-a)/(2a)) | T* e^(gamma d) / P_a(K = d/2) |

[PROVED] for the first two rows (from Cor. 1 and Props. 4, 5); the third-row asymptotic is the
local central limit theorem for the Markov chain [MEMORY for the theorem; COMPUTED agreement:
`walk.py` section 6, at a = 0.1 the exact 1/P(K = d/2) is 10.99, 16.39, 30.64, 60.43 against
sqrt(2 pi Var K) = 4.41, 12.85, 29.02, 59.64 for d = 4, 16, 64, 256].

## Proofs and computations

**Proof of Lemma 1.** On the lattice a place sits at (r, h) and after i down and j across steps at
(r - j eps, h - i eps). Its gap to the surface, G = r + h - 1 (the cone is r = 1 - h), changes by
-eps on either kind of step, because the cone's slope is 45 degrees: a down step lowers h by eps,
an across step lowers r by eps, and the surface condition depends only on r + h. So after t steps
G = (d - t) eps: positive (strictly outside) for t < d and zero at t = d. The landing point after d
steps with K = k down steps is at height h - k eps and radius r - (d - k) eps = 1 - (h - k eps),
which is on the surface; k = d gives height h - d eps = 1 - r (the down cast point) and k = 0 gives
height h (the across cast point). Every landing height lies between these: inside the strip. QED.

**Proof of Proposition 1.** A heading sequence sigma_1 ... sigma_d has probability
p_{sigma_1} a^s b^(d-1-s), where s is the number of switches, because the first heading is chosen
by the split and each of the d - 1 later headings repeats with chance b or switches with chance a.
Group sequences by their runs. If K = k with 0 < k < d, both headings occur. A sequence starting
down with s = 2j - 1 switches has j down runs and j across runs; the number of ways to cut k down
steps into j nonempty runs is C(k - 1, j - 1), and similarly C(n - 1, j - 1) for the across steps.
Starting down with s = 2j switches gives j + 1 down runs and j across runs: C(k - 1, j) C(n - 1,
j - 1). Starting across swaps the roles. Summing, and using p_D + p_X = 1 in the odd-switch terms
(they are symmetric in the roles), gives the stated formula. K = d needs all headings down, no
switch: p_D b^(d-1); K = 0 likewise. For the even split, the even-switch bracket is
(1/2)[C(k-1, j) C(n-1, j-1) + C(n-1, j) C(k-1, j-1)] = (1/2) C(k-1, j-1) C(n-1, j-1)[(k-j)/j +
(n-j)/j] = C(k-1, j-1) C(n-1, j-1)(d - 2j)/(2j), using C(m, j) = C(m, j-1)(m - j + 1)/j with
m = k - 1 and m = n - 1. QED. Corollary 1 is the sum of the two end values.

**Proof of Proposition 2.** Let Z_t = 1 if step t is down. The heading chain has transition matrix
[[b, a], [a, b]], eigenvalues 1 and rho = 1 - 2a; its stationary law is (1/2, 1/2) and
P(Z_t = 1) - 1/2 = rho^(t-1)(p_D - 1/2). Summing over t = 1..d gives E[K]. For the even split the
chain is stationary, Cov(Z_s, Z_t) = (1/4) rho^|t-s|, and
sum_{s,t} rho^|t-s| = d + 2 sum_{m=1}^{d-1}(d - m) rho^m = d(1 + rho)/(1 - rho) - 2 rho (1 - rho^d)/(1 - rho)^2.
Since (1 + rho)/(1 - rho) = (1 - a)/a, Var K = d(1-a)/(4a) + O(1). QED.

**Proof of Proposition 3.** Pointwise limit of the even-split compact form: with a = beta eps,
k = tau/eps, n = (L - tau)/eps, b^(d-2j) -> e^(-beta L) uniformly for bounded j, and
C(k-1, j-1) eps^(j-1) -> tau^(j-1)/(j-1)!, C(n-1, j-1) eps^(j-1) -> (L-tau)^(j-1)/(j-1)!. The odd
term times 1/eps tends to beta e^(-beta L) (beta^2 tau (L - tau))^(j-1)/((j-1)!)^2; the even term
times 1/eps tends to e^(-beta L) beta^(2j) tau^(j-1)(L-tau)^(j-1) L / (2 j! (j-1)!) (because
(d - 2j) eps -> L). Summing over j (dominated convergence; the terms are bounded by a summable
Bessel series) gives the density in tau
f(tau) = beta e^(-beta L) [ I0(z) + beta L I1(z)/z ], z = 2 beta sqrt(tau(L - tau)),
using I0(z) = sum (z/2)^(2m)/(m!)^2 and I1(z)/z = (1/2) sum (z/2)^(2m)/(m!(m+1)!). Changing to
xi = tau/L gives g. The atoms are b^(d-1)/2 -> e^(-lambda)/2. The total is
e^(-lambda) + integral g = 1, checked numerically (section 3). For the PDE: in the coordinate
x = 2k - t the update rule is u_D(t+1, x+1) = b u_D + a u_X and u_X(t+1, x-1) = b u_X + a u_D;
subtracting u_D(t, x) and dividing by eps (with x and t scaled by eps, a = beta eps) gives the
first-order system; with p = u_D + u_X and j = u_D - u_X it reads d_t p + d_x j = 0,
d_t j + d_x p = -2 beta j; eliminating j gives d_tt p + 2 beta d_t p = d_xx p. This is the
Goldstein-Kac telegraph law [MEMORY for the names and the history; the derivation here is
complete]. With gamma added to both headings the same derivation gives the same system with an
extra -gamma p, -gamma j, and p = e^(-gamma t) p~ with p~ telegraphic, which is Proposition 4 in
the continuum. QED.

**Proof of Proposition 4.** Every path has exactly d steps, so every path weight gains the same
factor q^d = e^(-gamma d). Summing path weights by landing index gives e^(-gamma d) P_a(K = k). With
heading-dependent removal a path with k down steps gains e^(-gamma_D k - gamma_X (d - k)), a
function of k only, so the arrival is P_a(K = k) times that factor. QED.

**Proof of Proposition 5.** (i) The switching map sends (x, y) to (bx + ay, ax + by), whose column sums are 1, and moving is a relabelling of cells; both keep the
sum. By Lemma 1 nothing arrives before step d and everything arrives at step d. With removal each
step multiplies the sum by q, so mass(t) = e^(-gamma t) and what left the flight went into the
removed account: emitted = arrived + removed. (ii) The switching map sends x - y to
(b - a)(x - y) = (1 - 2a)(x - y); moving does not change the totals. (iii) For a = 0 the map is
the identity on each heading; for a = 1 it swaps them (then the two totals alternate rather than
being conserved; each is conserved over two steps). For 0 < a < 1 Delta changes unless it is 0.
(iv) (bx + ay)^2 + (ax + by)^2 = x^2 + y^2 - 2ab(x - y)^2 <= x^2 + y^2, with equality iff ab = 0
or x = y. Moving permutes cells. (v) By symmetry of the even split under exchanging the two
headings (K -> d - K). QED. Numbers: `walk.py` section 5 confirms mass(t) = e^(-gamma t) and
Delta(t) = e^(-gamma t)(2 p_D - 1)(1 - 2a)^(t-1) to 3e-16 for d = 20, a = 0.1, p_D = 0.8.

**Proof of Proposition 6.** A and S follow from Propositions 4 and Corollary 1 (removal is a = 0:
S = 1; smearing is gamma = 0: A = 1). Cast-point arrival = A S. Smearing at a: (1 - a)^(d-1);
removal at gamma* = -ln(1-a): e^(-gamma* d) = (1 - a)^d; ratio 1/(1 - a) for every d. QED.

**Session table, reproduced** ([COMPUTED] `walk.py` section 2; a = 0.1, even split):

| d | cast points | (1-a)^(d-1) | middle half, d/4 <= k <= 3d/4 | strict d/4 < k < 3d/4 | continuous reading |
|---|---|---|---|---|---|
| 4 | 0.7290 | 0.7290 | 0.2710 | 0.0910 | 0.1810 |
| 16 | 0.2059 | 0.2059 | 0.5217 | 0.4141 | 0.4679 |
| 64 | 0.0013 | 0.0013 | 0.8378 | 0.8089 | 0.8234 |

The session's 73% / 21% / 0.1% agree with Corollary 1 exactly. The session's 27% / 52% / 84%
agree with the inclusive middle half. Two discrepancies to record. First, at d = 4 the inclusive
"middle half" (k = 1, 2, 3) is every interior cell, so 27% there just restates 1 - 73%; it is not
evidence of a middle hump; the strict reading gives 9%. Second, the session's figures need the
convention that no switch happens before the first step; `threadA.md` (another agent's notes)
writes the update with a switch before every tick, which gives cast-point share (1 - a)^d
(65.6%, 18.5%, 0.12%; `walk.py` section 7) and describes the spike weight as about e^(-d/(2T)) with T about 1/(2a),
i.e. e^(-ad) (67.0%, 20.2%, 0.17%): close, but not the exact value. The two conventions differ
only by where the emitted split is set (before or after a first switch); the law and every
proposition above carry over with d - 1 replaced by d.

**Continuum check** ([COMPUTED] section 3): for lambda = a d = 0.4, 1.6, 6.4 (the session's three
cases read as continuum) the continuum atoms are 67.0%, 20.2%, 0.17% and the middle half 16.6%,
44.2%, 80.0%; the lattice values approach these as eps -> 0 (table in the output).

**Removal, smearing, both, per unit emitted** ([COMPUTED] section 4; gamma = 0.05, a = 0.1):

| d | medium | total arrival | removed | sharp arrival | sharp / total | middle half |
|---|---|---|---|---|---|---|
| 4 | removal | 0.8187 | 0.1813 | 0.8187 | 1 | 0 |
| 4 | smearing | 1 | 0 | 0.7290 | 0.7290 | 0.2710 |
| 4 | both | 0.8187 | 0.1813 | 0.5969 | 0.7290 | 0.2219 |
| 16 | removal | 0.4493 | 0.5507 | 0.4493 | 1 | 0 |
| 16 | smearing | 1 | 0 | 0.2059 | 0.2059 | 0.5217 |
| 16 | both | 0.4493 | 0.5507 | 0.0925 | 0.2059 | 0.2344 |
| 64 | removal | 0.0408 | 0.9592 | 0.0408 | 1 | 0 |
| 64 | smearing | 1 | 0 | 0.0013 | 0.0013 | 0.8378 |
| 64 | both | 0.0408 | 0.9592 | 0.00005 | 0.0013 | 0.0342 |

**T6 synthetic test** ([COMPUTED] `t6.py`, output `t6_output.txt`). Twenty places on one
direction at d = 2, 4, ..., 40, each emitting 400 quanta, arrivals counted per strip cell with
Poisson noise; maximum-likelihood fit of (gamma, a), likelihood-ratio tests of gamma = 0 and a = 0
at the 1% level, 20 replicate worlds per truth. Full-strip records: every one of the 60 worlds was
classified correctly (removal 20/20, smearing 20/20, both 20/20), with gamma recovered as
0.0502 +- 0.0011 (truth 0.05) and a as 0.1000 +- 0.0011 (truth 0.1) and 0.0997 +- 0.0023 in the
"both" worlds. Cast-points-only records, even with the emission KNOWN: removal was called removal
2/20 times and "neither" 18/20; smearing was called smearing 13/20; "both" was never called both
(smearing 10, removal 2, neither 8), with the two fitted parameters trading against each other
(spreads 0.015 to 0.035). The exact confound behind this: smearing at a = 0.1 and removal at
gamma* = 0.10536 give cast-point arrivals in the ratio 1.111111 = 1/(1 - a) at d = 2, 8, 32, so with
a known emission only that one constant factor separates them, and with an unknown emission
nothing does. The cleanest measurement is therefore: one direction, several cast lengths, equal
known emission, and the WHOLE strip recorded (at least its total and its two end cells).

## Testable hypotheses

H1 (which medium). Measured: for places on one direction at several cast lengths with equal known
emission, the total arrival over each strip and the share of it on the two cast points. Predicted:
ln(total) linear in d with slope -gamma; ln(cast-point share) linear in d with slope ln(1 - a);
(gamma, a) = (>0, 0) removal, (0, >0) smearing, (>0, >0) both. Refuted by: either log curve bending
(not straight) in d, or arrivals appearing outside the strip, or arriving at a time other than d
(any of which rules out all three media as defined here). Synthetic world: yes (`t6.py` does it).

H2 (sharpness falls as a Markov walk, not as a Gaussian blur of fixed shape). Measured: the landing
profile at one d. Predicted under smearing: two point masses at the strip ends of exact combined
weight (1-a)^(d-1) plus the interior law of Proposition 1, mean at the middle for an even split,
variance d(1-a)/(4a) + O(1). Refuted by: no end masses at small d, or variance growing other than
linearly in d. Synthetic world: yes.

H3 (cast points alone cannot decide). Measured: arrivals at the two cast points only, unknown
emission. Predicted: the fit is equally good for removal at gamma* = -ln(1-a) and smearing at a;
the likelihood-ratio tests cannot separate them (`t6.py`, cast-points-only block: even with known
emission, only 2/20, 13/20 and 0/20 correct calls). Refuted by: a
separation from cast-point data with a free overall emission. Synthetic world: yes.

H4 (R9 repaired). Measured: the emission needed to reach a fixed arrival, against d. Predicted:
exponential in d for sharp arrival under any medium with a > 0 or gamma > 0; flat for total arrival
under pure smearing; about sqrt(d) for a single middle surface cell under smearing. Refuted by: a
flat sharp-arrival cost with a > 0, or a rising total-arrival cost with gamma = 0. Synthetic world:
yes. Whether any real record has "emission" and "arrival" in units that make this measurable is
not settled here.

## What rests on what

- Everything here rests on S3's geometry (the strip, d = r + h - 1, the 45-degree equal casts) as
  restated in E0; the brief marks it as checked by arithmetic and partly in Lean; Lemma 1 re-proves
  the part used. It rests on W1 ([OWNER] "there is only the law that the points in expressionspace
  are cones which must cast a 90 degree angle straight down and straight across to reach two points
  on the cone") for a = 0, gamma = 0 being the base case.
- The walk itself (switching chance a) and removal (gamma) are candidates, not the owner's words.
  The owner's W9 ([OWNER] "the further away from the cone all else equal the more work it takes to
  counteract diffusion before the light reaches the surface") and W4 ([OWNER] "Wouldn't the field
  basically just determine the diffusion gradient?") motivate smearing; the removal form is the
  other assistant's (brief section 3). Proposition 3 shows the walk interpolates the wave law (S4,
  a = 0) and diffusion (large a d), which is the one place this package connects the two.
- R9's repaired version uses only Corollary 1 and Propositions 4 and 5. It does not use S2, S7,
  R3: in particular nothing here says how much the surface sends back or takes in (S2 acts after
  arrival) and nothing about the narrow end near A (R3), because the walk lands on a strip whose
  position depends on (r, h), not on d alone.
- The split p_D between the two headings is free; every statement is given for general p_D or
  marked as even split.
- E5 (strips past the base) is left open by the owner's word quoted there.

## Not done

- I did not decide which medium, if either, the model has; that is the owner's call and the
  separating measurement (H1) is the tool for it.
- No surface feedback: arrivals here are one-way. Coupling to S2 (sent back = rho x arrival) and
  the return walk ("same walk run up and out", `threadA.md`) were not modelled; the reverse
  transfer kernel and its symmetry were not proved.
- Heading-dependent removal was treated only by the one-line tilt formula, not computed.
- Places in other directions theta and arrivals on the base disc (E5 case b) not treated.
- The local central limit theorem for the middle-cell row of E7 is quoted from memory, with
  numerical agreement only; the Goldstein-Kac history is from memory; no source was opened in this
  package.
- No Lean.
