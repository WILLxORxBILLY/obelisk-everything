# p10-work-and-stirring: work, stirring and preheating (R5, R8, R9)

Agent-written, 2026-11-11, package `p10-work-and-stirring` of the shared brief. Nothing here is the
owner's word except where marked [OWNER]. Scripts and their saved outputs, all in this folder:

- `work.py` (output `work.out`): work measures, the general smearing theorem checked on random
  smoothings, the two-cast walk resolved by cell and heading, monotonicity in cast length and in
  switching chance, removal against smearing, emission needed to register.
- `ignition.py` (output `ignition.out`), with `walkcore.py` (the same walk recursion): the
  barrier model of p09's kind with stirring added (model A), a smooth-barrier model (model B), and a
  composite strip in which a far place stirs and a near place pushes.

Command for each: `cd /private/tmp/claude-501/-Users-will-Developer-obelisk/d4e1903d-3bf1-4bc1-9d3d-f31bea4fa4ad/scratchpad/swarm/p10-work-and-stirring; PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python <script> > <script>.out`
(`work.py` about 10 s, `ignition.py` about 20 s).

The walk conventions are p04's (`../p04-medium/RESULT.md`, E1): a place at cast length d emits one
unit, share p_D heads down and p_X = 1 - p_D across, it takes its first step in its emitted heading,
then d - 1 times it switches heading with chance a and moves one cell; strip index k counts the down
steps (k = 0 the across cast point, k = d the down cast point); removal keeps e^(-gamma) per step.
I re-implemented the recursion rather than importing it; it is the same.

## Verdicts

| Claim | Verdict | Label | One line |
|---|---|---|---|
| R5 (a) "smeared arrivals carry less work" | HOLDS UNDER STATED CONDITIONS | [PROVED] | For every work measure of the form sum of a convex function of the per-cell arrival (free energy relative to an even background; amount above a per-cell barrier), any smoothing that preserves the even background never raises the work (Theorem 1). Needs the even background to be over a FIXED stretch of surface; over the place's own strip it fails (E4). |
| R5 (b) "with the two-cast walk, work falls with cast length" | HOLDS UNDER STATED CONDITIONS | [PROVED] [COMPUTED] | Exactly monotone for every switching chance a when arrivals are counted by cell and by heading of arrival (Theorem 2); counted by cell only, it can rise by at most ln 2 (Corollary 2.1), and it does rise for a >= 0.8 (the two headings meet in one cell); for a <= 0.7 no rise over d <= 400 [COMPUTED]. |
| R5 (c) "more switching smears more" (implicit in S6(b)) | FAILS AS STATED; REPAIRED VERSION HOLDS | [PROVED] [COMPUTED] | Smearing is greatest when a d is about 1.5 to 3.3 (two or three switches over the cast); beyond that, more switching re-concentrates the arrival toward the middle of the strip, and at a = 1 the whole arrival lands on one cell, straight in along the surface normal (Proposition 3). |
| R5 (d) "removal vs smearing" | HOLDS | [PROVED] [COMPUTED] | Removal lowers the amount and leaves the work share unchanged (work falls like e^(-gamma d)); smearing leaves the amount and lowers the share (work falls only like -(1/2) ln d once d >> 1/a, after an early exponential loss of the sharp part) (Proposition 4). |
| R5 (e) "far places mostly stir, however hard they emit" | FAILS AS STATED; REPAIRED VERSION HOLDS | [PROVED] [COMPUTED] | The free-energy work SHARE does not depend on emission, so a far place's share is low however hard it emits: holds. But the AMOUNT of work grows with emission, and against a per-cell barrier a far place does register once it emits more than e*(d), which grows like sqrt(d) under smearing and e^(gamma d) under removal (Proposition 5). |
| R8 preheating (model of p09's kind) | HOLDS UNDER STATED CONDITIONS | [PROVED] [COMPUTED] | Steady uniform stirring s below lam u* is exactly equivalent to lowering the barrier from u* to u* - s/lam, and never crosses it; the critical concentrated push becomes (u* - u0) m(Lambda/(1 - u0/u*)); for wide pushes it falls linearly to zero at self-ignition; stirring can make burnable a medium that otherwise quenches, from u0/u* >= 1 - Lambda/Gmin(ell) (Theorem 6). |
| R8 preheating (smooth barrier) | HOLDS UNDER STATED CONDITIONS | [PROVED] [COMPUTED] | In the lumped Semenov-type balance, stirring s raises the cold state and lowers the unstable one; the push threshold is W0(z) - W_-1(z), z = -delta e^s, falling like 2 sqrt(2 (s_c - s)) and the barrier like (4 sqrt 2 / 3)(s_c - s)^(3/2) near the stirring level s_c at which stirring alone would ignite (Theorem 7). |
| R8 composite (far place stirs, near place pushes) | HOLDS UNDER STATED CONDITIONS | [COMPUTED] | On one strip, a far place (d = 64) emitting steadily below its self-ignition rate lowers the burst a near place (d = 2) needs to ignite, almost exactly in proportion: 1, 0.750, 0.501, 0.251, 0.101 at 0, 25, 50, 75, 90% of that rate. |
| R9 "far out must emit harder to register" | HOLDS UNDER STATED CONDITIONS | [PROVED] [COMPUTED] | Holds when "register" means delivering work (concentration): exactly for the heading-resolved measures, and for the per-cell peak for a <= 1/2 [COMPUTED d <= 400]. Fails for "register" = total arrival under pure smearing (agrees with p04). Under the free-energy measure the extra cost of distance depends on the size of the reference stretch. |

## Exact statements

**Setting.** One direction theta (two places share surface only within one direction, brief S3).
The surface along that direction is a line of cells. A *reference stretch* Omega is a FIXED set of
N surface cells along it, chosen once (for instance the whole generator line in that direction),
large enough to contain every strip considered. An *arrival* is a vector A >= 0 on Omega (amount
landing in each cell from one emission), total E = sum_j A_j, profile p = A / E. A
*heading-resolved arrival* records separately the amount arriving while heading down and while
heading across, A_(j,D), A_(j,X), on the 2N cell-heading pairs; the brief's S3 says mirror
reflection turns down into out and across into up, so the heading at arrival is physically
distinguishable at the surface [INFERENCE from S3].

**Definition 1 (free-energy work).** With a positive constant theta (an energy per carried unit; a
free parameter, not adopted), the work available from A relative to the even background u on Omega
is

  W_theta(A) = theta E D(p || u) = theta sum_j A_j ln(N A_j / E) = theta E (ln N - H(p)),

H the Shannon entropy. The *work share* is omega(A) = D(p || u) / ln N in [0, 1] (1 for an arrival on
one cell, 0 for an even arrival); with the normalisation theta = 1 / ln N, W = omega E is the work
part and S = (1 - omega) E the stirring part. The reading "excess free energy of a distribution over
its equilibrium is kT times relative entropy, and bounds the work extractable" is standard
stochastic thermodynamics [MEMORY: Esposito and Van den Broeck, EPL 2011; not opened]; one opened
passage (Holdijk et al., ICLR 2026, "Learning escorted protocols", one context passage read) states
the companion bound that excess work is at least kT times the relative entropy [SOURCE]. Using it here
is an identification of the arriving profile with a distribution and of the even background with
equilibrium [INFERENCE], not something the model already says.

**Definition 2 (barrier work).** With a per-cell barrier b > 0 (the amount one cell must receive in
one arrival to shift the structure beneath it), W_b(A) = sum_j (A_j - b)_+ is the work part and
S_b(A) = sum_j min(A_j, b) = E - W_b the stirring part. In model A below, b = (u* - u0) times the
cell's width divided by (1 - rho), rho the share sent back (brief S2), for pushes at least half a
unit wide (E6, A4).

Both measures are of the form Phi(A) = sum_j phi(A_j) with phi convex and phi(0) = 0 (phi(x) = x ln x
plus a term fixed by E for W_theta; phi(x) = (x - b)_+ for W_b).

**Theorem 1 (smoothing never raises work).** Let B_i = sum_j S_ij A_j with S_ij >= 0, every row
summing to 1 (each output a weighted average of inputs) and every column summing to 1 (each input
fully passed on). Then E is preserved and Phi(B) <= Phi(A) for every convex phi with phi(0) = 0; in
particular W_theta(B) <= W_theta(A), W_b(B) <= W_b(A), and both stirring parts do not decrease. For
strictly convex phi, equality holds iff for every i all A_j with S_ij > 0 are equal. [PROVED]
[COMPUTED: `work.py` section 1, 4000 random smoothings, largest increase 7e-16, rounding.]

**Theorem 2 (the two-cast walk smears with cast length).** For every a in [0, 1], every split p_D
and every gamma >= 0, the heading-resolved arrival at cast length d + 1 is e^(-gamma) T applied to
the heading-resolved arrival at cast length d, where T satisfies the hypotheses of Theorem 1 on
cell-heading pairs. Hence, per unit emitted, Phi_joint(d) is non-increasing in d for every convex
phi with phi(0) = 0, and W_theta,joint(d) = theta e^(-gamma d) D_joint(d) with D_joint(d)
non-increasing. For 0 < a < 1 and the free-energy measure the decrease is strict at every step at
which some cell holds unequal down and across amounts; at a = 0 and a = 1, T is a relabelling and
D_joint is constant. [PROVED] [COMPUTED: `work.py` sections 2 and 7.]

**Corollary 2.1 (cell-only count).** With the reference uniform on N cells for the cell count and on
2N pairs for the heading-resolved count, D_cell(d) <= D_joint(d) <= D_cell(d) + ln 2. So for
d' >= d, D_cell(d') <= D_cell(d) + ln 2: counted by cell only, the work per unit emitted can rise
with distance by at most theta ln 2. [PROVED] [COMPUTED: `work.py` section 2: the cell entropy is
non-decreasing in d over d <= 400 for a in {0.01, ..., 0.7}; it falls (cell work rises) by up to
0.054, 0.299, 0.460, ln 2 for a = 0.8, 0.9, 0.95, 1. The peak per-cell arrival is non-increasing in
d for a <= 0.5 and rises for a >= 0.6.]

**Proposition 3 (switching smears most at a d of order 2 to 3).** At fixed d the cell entropy of
the arrival, as a function of a in (0, 1), rises from ln 2 at a = 0 to a maximum at a*(d) and
then falls; at a = 1 and even d it is 0 (the whole arrival on the middle cell). [PROVED for a = 0
and a = 1] [COMPUTED: `work.py` section 4: a*(d) d = 1.50, 1.97, 2.40, 2.78, 3.07, 3.33 for
d = 8, 16, 32, 64, 128, 256, with maximum entropy within 0.1 of ln(d+1), the even spread over the
strip.] Plainly: a walk that alternates down, across, down, across is going straight in toward the
surface (the 45-degree surface makes that the surface normal), so heavy switching is a third sharp
cast, landing at the middle of the strip; the most smeared arrival comes from a few switches. The
variance d(1 - a)/(4a) (p04, Prop. 2) falls with a throughout; spread in cells is widest as a
approaches 0, where the two end masses still hold most of the arrival.

**Proposition 4 (removal against smearing, per unit emitted, fixed reference of N cells).**
- Removal only (a = 0): W_theta = theta e^(-gamma d) ln(N/2) (cell count); the profile and the work
  share omega = 1 - ln 2 / ln N do not change with d.
- Smearing only (gamma = 0): the amount is 1 at every d; W_theta = theta (ln N - H_cell(d)) with
  H_cell(d) = (1/2) ln(2 pi e d (1 - a)/(4a)) + o(1) as d -> infinity for 0 < a < 1, so the work
  falls like -(theta/2) ln d; at short range the share on the two cast points falls like
  (1 - a)^(d-1) (p04, Cor. 1).
- Both: the product, W_theta = theta e^(-gamma d) (ln N - H_cell(d)).
[PROVED for the removal and product forms] [MEMORY for the local central limit theorem behind the
asymptotic] [COMPUTED: `work.py` section 3: H_cell = 4.2316 against 4.2327 at d = 128, 4.9391
against 4.9392 at d = 512; with N = 513, a = 0.1, gamma = 0.05 the work per unit emitted is 5.55,
3.45, 2.38, 1.30 (smearing) and 5.28, 2.49, 0.226, 0.00000 (removal) at d = 1, 16, 64, 512.]

**Proposition 5 (emission needed to register work against a per-cell barrier).** A place at cast
length d with emission e delivers barrier work, W_b > 0, iff e > e*(d) = b e^(gamma d) / max_k
P_(a,d)(k). Under removal only, e*(d) = 2b e^(gamma d). Under smearing only, e*(d) ~ b sqrt(2 pi d
(1 - a)/(4a)) for d >> 1/a, and in the early range it is set by the end masses, 2b (1-a)^(-(d-1)),
whichever is smaller. Above e*(d) the work share W_b / E rises toward 1 as e grows, for any d.
[PROVED for the threshold condition and the removal form; asymptotic MEMORY plus COMPUTED]
[COMPUTED: `work.py` section 5: e*/b = 2.00, 9.71, 30.6, 60.4 (smearing a = 0.1), 2.10, 4.45, 49.1,
7.2e5 (removal gamma = 0.05) at d = 1, 16, 64, 256; section 6: at e/b = 50, 100, 1000 the far place
(d = 64) has work share 0.20, 0.52, 0.94; below e/b = 31 it is 0; the near place (d = 2) has 0.94,
0.97, 0.997.]

**R5, repaired statement (agent-written).** Assume (i) a fixed reference stretch of surface with an
even background; (ii) the medium is the two-cast walk with switching chance a and removal gamma
(S6, either or both); (iii) work is measured by the free-energy work of Definition 1 or the barrier
work of Definition 2. Then at equal emission, the work delivered per unit emitted does not increase
with cast length d: exactly for heading-resolved arrivals, for every a; for cell-only arrivals up
to theta ln 2, and with no rise at all for a <= 0.7 in the range computed. The work *share*
(free-energy measure) depends only on d, a and gamma, not on how hard the place emits; so far
places have a low share however hard they emit. The work *amount* does grow with emission, and a
far place does restructure once it emits more than e*(d) (Proposition 5); what distance costs is a
factor in emission, growing like sqrt(d) under smearing and like e^(gamma d) under removal.

**Theorem 6 (R8, model of p09's kind).** Model A (from `../p09-combustion/front1d.py`, its own
words: "once shifted past the barrier, it releases"), with a stirring input s(x) >= 0 added:

  du/dt = D u_xx + Q k sigma chi - lam u + s(x),  dsig/dt = -k sigma chi,
  chi(x, t) = 1 from the first moment u(x, .) reaches the barrier u*, else 0.

Let u0 solve D u0'' - lam u0 + s = 0 (u0 = s/lam for uniform s) and assume max u0 < u*. Then:
(a) u = u0, sigma = sigma0, chi = 0 is a steady state: stirring alone never crosses the barrier and
releases nothing; (b) for any initial push psi, (u, sigma, chi) solves the stirred problem iff
(v = u - u0, sigma, chi) solves the unstirred problem with the position-dependent barrier
u* - u0(x), from v(0) = psi; (c) for uniform stirring and push M psi (psi of unit amount), the
critical amount is M*(s) = (u* - u0) m(psi; Lambda / (1 - u0/u*), ell), where m(psi; Lambda, ell) is
the critical amount at unit barrier and Lambda = Q sigma0 / u*; (d) a travelling front exists iff
Lambda / (1 - u0/u*) >= Gmin(ell) (p09's front condition with the lowered barrier), so stirring
makes burnable a medium that quenches without it, once u0/u* >= 1 - Lambda / Gmin(ell);
(e) for a push at least half a unit wide (Lambda = 3, ell = 0.1 or 0.4), the critical amount equals
the local floor, M* = (u* - u0) times the width: the push threshold falls linearly with stirring and
reaches zero only at u0 = u*. [PROVED (a)-(d), given p09's front condition for (d)] [COMPUTED:
`ignition.py` A1-A4.]

**Theorem 7 (R8, smooth barrier).** Lumped balance x' = F(x) = delta e^x - x + s, 0 < delta, with a
push raising x instantly by w from the cold state. For s < s_c = ln(1/delta) - 1 there are exactly
two steady states, x_c = s - W0(z) (stable) and x_u = s - W_-1(z) (unstable), z = -delta e^s in
(-1/e, 0), W0 and W_-1 the two real branches of the Lambert function. Stirring alone never crosses:
x stays at x_c. A push ignites (x runs away) iff w > w*(s) = x_u - x_c = W0(z) - W_-1(z), which
decreases in s, with w*(s) = 2 sqrt(2 (s_c - s)) (1 + O(s_c - s)) and barrier
Delta U = U(x_u) - U(x_c) = (4 sqrt 2 / 3)(s_c - s)^(3/2) (1 + O((s_c - s)^(1/2))), U' = -F. At s = 0
the critical delta is 1/e, Semenov's classic value [MEMORY for the name and history]. [PROVED]
[COMPUTED: `ignition.py` B1: exponents 0.5000 and 1.5000 fitted over s_c - s from 1e-6 to 1e-2;
the ODE threshold agrees with x_u - x_c to five digits except at s_c - s = 1e-4, 0.02838 against
0.02828, where the run is near-critical and slow.]

## Proofs and computations

**Proof of Theorem 1.** Rows sum to 1, so B_i is a weighted average of the A_j and, phi being
convex, phi(B_i) <= sum_j S_ij phi(A_j) (Jensen). Summing over i and using that columns sum to 1,
sum_i phi(B_i) <= sum_j phi(A_j). Totals: sum_i B_i = sum_j A_j sum_i S_ij = E. For W_theta,
W_theta(A) = theta [sum_j A_j ln A_j + E ln(N/E)]; the second term depends only on E, and x ln x is
convex with 0 ln 0 = 0. For W_b, (x - b)_+ is convex and vanishes at 0. The stirring parts are E
minus the work, so they do not fall. Equality for strictly convex phi requires equality in every
Jensen step, i.e. all A_j with S_ij > 0 equal, for each i. The index set may be infinite (finitely
supported vectors), which Theorem 2 uses. QED.

**Proof of Theorem 2.** The one-step map of the walk (switch, then move) is
D'(k+1) = (1-a) D(k) + a X(k), X'(k) = (1-a) X(k) + a D(k), on pairs (k, heading), k an integer,
then multiplied by e^(-gamma). As a weight matrix: the source (k, D) sends 1 - a to (k+1, D) and a
to (k, X); the source (k, X) sends 1 - a to (k, X) and a to (k+1, D). Each source sends total 1
(columns sum to 1). The target (k+1, D) receives 1 - a from (k, D) and a from (k, X); the target
(k, X) receives 1 - a from (k, X) and a from (k, D): each target receives total weight 1 (rows sum
to 1). So T satisfies Theorem 1's hypotheses on the pairs. The arrival at cast length d + 1 is the
state after d + 1 steps from the same emission; the arrival at cast length d is the state after d
steps; positions shift on the surface, but Phi does not depend on where the cells are. Hence
Phi_joint(T A) <= Phi_joint(A). Removal: W_theta is homogeneous of degree 1 in A, so the factor
e^(-gamma) multiplies it; W_b(cA) <= W_b(A) for c <= 1. Strictness for the free-energy measure:
the target (k+1, D) averages D(k) and X(k) with both weights positive when 0 < a < 1, so equality
fails whenever D(k) != X(k) for some k (strict convexity of x ln x). At a = 0 T moves each heading
rigidly, at a = 1 it swaps headings and moves: both are relabellings. QED.

**Proof of Corollary 2.1.** Chain rule: H_joint = H_cell + H(heading | cell), and
0 <= H(heading | cell) <= ln 2. With D_cell = ln N - H_cell and D_joint = ln(2N) - H_joint,
D_joint - D_cell = ln 2 - H(heading | cell) in [0, ln 2]. Then for d' >= d,
D_cell(d') <= D_joint(d') <= D_joint(d) <= D_cell(d) + ln 2. QED. The rise is real at large a: at a
= 1 and even d both halves land on the middle cell with opposite headings (H_cell = 0,
H_joint = ln 2), at odd d on two neighbouring cells.

**Proof of Proposition 3 (end points).** a = 0: the arrival is p_D on the down cast point and p_X on
the across point (H = ln 2 for the even split). a = 1: the headings alternate deterministically, so
after d steps (d even) the number of down steps is d/2 whichever heading came first: one cell.
In between, entropy is continuous in a; the interior maximum is computed (`work.py` section 4).

**Proof of Proposition 4.** Removal only: by Theorem 2's proof the profile is the two-point cast
times e^(-gamma d); W_theta is homogeneous, so W = e^(-gamma d) theta (ln N - ln 2). Smearing only:
the amount is conserved (p04, Prop. 5(i)) and W = theta (ln N - H_cell). Both: p04's Prop. 4
(arrival = e^(-gamma d) times the walk law) and homogeneity. The asymptotic for H_cell is the local
central limit theorem for the number of down steps of a two-state Markov chain with variance
d(1 - a)/(4a) + O(1) (p04, Prop. 2), under which H = (1/2) ln(2 pi e Var) + o(1) [MEMORY]; agreement
is computed. QED for the exact parts.

**Proof of Proposition 5.** W_b > 0 iff some cell receives more than b, i.e. iff
e e^(-gamma d) max_k P(k) > b. Removal only: max_k P(k) = 1/2 (even split). For e above threshold,
W_b / E = sum_k (P_k - b/(e e^(-gamma d)))_+ / 1 increases to 1 as e grows. QED.

**Proof of Theorem 6.** (a) With chi = 0 and u = u0, D u0'' - lam u0 + s = 0 makes du/dt = 0; sigma
does not change; u0 < u* so chi stays 0. (b) Substitute u = u0 + v: D u_xx - lam u + s =
D v_xx - lam v + (D u0'' - lam u0 + s) = D v_xx - lam v; the release term and sigma's equation are
unchanged; and u >= u* iff v >= u* - u0(x). So the latch fires at the same moments. (c) For uniform
u0, put v = (u* - u0) v~. Then dv~/dt = D v~_xx + (Q / (u* - u0)) k sigma chi - lam v~, with barrier
1, i.e. the unstirred unit-barrier problem with Lambda' = Q sigma0 / (u* - u0) =
Lambda / (1 - u0/u*). A push M psi in u is a push M psi / (u* - u0) in v~; it ignites iff
M / (u* - u0) >= m(psi; Lambda', ell). (d) p09's travelling-front relation (in its scaled units,
which take the barrier as the unit) applies to the v~ problem with Lambda'. QED. Note the boundary
condition: the far field must also be at u0, which holds for the steady background.
[COMPUTED: `ignition.py` A1: stirred and lowered-barrier simulations agree to 1.5e-15 for
u0/u* = 0.3, 0.6. A2: with Lambda = 3, unstirred media with ell = 0.3, 0.4, 0.5, 1.0 quench
(Gmin = 3.149, 3.589, 4.000, 5.828), and become burnable from u0/u* = 0.047, 0.164, 0.250, 0.485.
A3: box push of width 1 on the half-line, M* = 1.000, 0.801, 0.601, 0.400, 0.200 at
u0/u* = 0, 0.2, 0.4, 0.6, 0.8, matching (1 - f) m(Lambda/(1 - f)) to the bisection tolerance; at
ell = 0.4 the unstirred M* is infinite (quenches) and the stirred values are the same as at
ell = 0.1. A4: critical amount against push width w, unstirred: 0.853, 0.857, 1, 2, 4, 8, 16 for
w = 0.2, 0.5, 1, 2, 4, 8, 16; at u0/u* = 0.5: 0.244, 0.250, 0.5, 1, 2, 4, 8.] A4 is R5 inside the
interior: a deposit spread over width w needs amount (u* - u0) w, in proportion to how smeared it
is, while a concentrated one needs a fixed amount about 0.85 (u* - u0) at Lambda = 3; a push of
width 16 needs 19 times the amount of a push of width 0.2.

**Proof of Theorem 7.** F is strictly convex (F'' = delta e^x > 0), so it has at most two zeros, F < 0
between them and F > 0 outside. Zeros: delta e^x = x - s; with y = x - s, -y e^(-y) = -delta e^s = z,
so y = -W(z); two real solutions iff -1/e < z < 0, i.e. s < s_c. For x in (x_c, x_u), F < 0 and x
returns to x_c; for x > x_u, F > 0 and x increases without bound (in finite time, since F grows
like e^x). So the threshold is x_u - x_c. Near the fold put x0 = ln(1/delta): F(x0) = 1 - x0 + s =
-(s_c - s), F'(x0) = 0, F''(x0) = 1, so F = -(s_c - s) + (x - x0)^2 / 2 + O((x - x0)^3); the zeros are
x0 +- sqrt(2 (s_c - s)) to leading order and
Delta U = -integral F dx = integral over |y| <= sqrt(2 eps) of (eps - y^2/2) dy = (4 sqrt 2 / 3) eps^(3/2),
eps = s_c - s. W0 - W_-1 decreases in s because z decreases toward -1/e as s rises, where the
branches meet. QED.

**Composite on one strip** ([COMPUTED] `ignition.py` C). Model A with Lambda = 3, ell = 0.1,
rho = 0 (everything arriving is taken in), one surface cell = one unit of interior length, 120
cells. A far place at cast length 64 (a = 0.1) emits steadily; its strip covers 65 cells, and its
landing profile, times its emission rate e_f, is the stirring input s(x); the steady background u0
solves D u0'' - lam u0 + s = 0 (computed by a linear solve). Self-ignition rate (u0 reaches u*):
e_f,crit = 3.234. A near place at cast length 2 (a = 0.1) at the middle of the far strip emits one
burst; its three cells receive 0.45, 0.10, 0.45 of it. Critical burst e_n* = 2.223, 1.668, 1.113,
0.558, 0.224 at e_f / e_f,crit = 0, 0.25, 0.5, 0.75, 0.9 (ratios 1, 0.750, 0.501, 0.251, 0.101).
The unstirred value is 1/0.45, the local floor; stirring at a fraction f of self-ignition lowers it
to about (1 - f)/0.45. The far place alone, at up to 90% of e_f,crit, never ignites (Theorem 6(a)).

## Testable hypotheses

All of these can be tested in a synthetic world (a lattice of places and surface cells with the
walk of S6 and an interior of model A or B); none has been run on real records.

H1 (work share falls with distance at equal emission). Measured: for places in one direction at
cast lengths d = 1 ... 256, equal emission, the arrival profile on a fixed stretch of surface; from
it D(p || u) and the work share. Predicted: share constant in d under removal; falling in d under
smearing, with H_cell close to (1/2) ln(2 pi e d (1 - a)/(4a)) beyond d of a few 1/a; heading-resolved
share never rising. Refuted by: a heading-resolved share that rises with d (would show the medium
is not a walk of this kind), or a constant share with a > 0.

H2 (most smearing at a few switches). Measured: landing entropy at fixed d while the switching
chance is varied. Predicted: maximum at a d between about 1.5 and 3.3 (d = 8 ... 256); for larger a,
arrivals bunch at the strip's middle; at a near 1, nearly all in one or two cells. Refuted by:
entropy that keeps rising with a.

H3 (emission needed to restructure). Measured: the smallest emission at which a place at cast length
d makes some cell exceed a fixed per-cell barrier. Predicted: 2b e^(gamma d) under removal; about
b sqrt(2 pi d (1 - a)/(4a)) under smearing for d >> 1/a; product under both. Refuted by: a cost flat
in d with a > 0 or gamma > 0.

H4 (preheating, latch-type barrier). Measured: in an interior with a latch barrier (model A), the
critical concentrated push while a far place supplies steady stirring at a fraction f of its
self-ignition level. Predicted: critical push proportional to 1 - f (for pushes not narrower than
the burn's own length scale); no ignition from stirring alone for f < 1; a medium that quenches
unstirred becomes burnable from f = 1 - Lambda / Gmin(ell). Refuted by: a critical push that does
not fall with f, or stirring alone igniting below f = 1.

H5 (preheating, smooth barrier: the square-root law). Measured: the same, with a smooth
self-heating interior (model B). Predicted: critical push 2 sqrt(2 (s_c - s)) near the
self-ignition level and barrier (4 sqrt 2 / 3)(s_c - s)^(3/2). The linear law (H4) against the
square-root law (H5) tells which kind of barrier an interior has: a test of p09's latch assumption
itself.

H6 (smeared deposit needs more). Measured: critical deposited amount against the width of the
deposit, interior model A. Predicted: flat for widths below about half a unit, then (u* - u0) times
the width. Refuted by: wide deposits igniting at amounts below (u* - u0) times the width.

## What rests on what

- Geometry: brief S3 (strip, d = r + h - 1, 45 degrees) and W1 ([OWNER] "there is only the law that
  the points in expressionspace are cones which must cast a 90 degree angle straight down and
  straight across to reach two points on the cone"), for a = 0, gamma = 0 as the base case.
- The medium: S6(a) removal and S6(b) the two-cast walk, both candidates, neither adopted; the walk
  law and its moments are p04's (`../p04-medium/RESULT.md`, Props. 1, 2, 4, 5), which I used and
  re-checked only where my numbers depend on them.
- The surface: what reaches the interior is the share taken in, (1 - rho) times the arrival (brief
  S2, the owner's rule in words: [OWNER] "whatever energy the cone doesn't reflect, it absorbs. and
  absorbed energy is work that then changes the interior structure"). The composite takes rho = 0.
- The barrier: model A is p09's (`../p09-combustion/front1d.py`, read at 12:53 on 11 Nov; its
  RESULT.md was not yet written), so Theorem 6(d) rests on p09's front condition. The owner's image
  is [OWNER] "almost like there is a threshold beyond which factspace becomes combustible". Model B
  is my own alternative.
- The free-energy reading of "work" (Definition 1) is an identification, not in the approved text;
  the barrier reading (Definition 2) is the one that connects to model A.
- Not used: S7 (the loop), R3 (the narrow end), activation in any form, the third level, the angle
  test. The cases where a strip runs past the base (p04, E5) are left open by the owner's word
  ([OWNER] "i don't yet want to impose any rule on whether the cast from expressionspace onto the
  cone can't land on "nothing""); everything here assumes the strip lies on the surface.

## Not done

- Monotonicity of the cell-only arrival in d for a <= 1/2 is computed (d <= 400, eight values of
  a), not proved; only the ln 2 bound is proved for cell-only counts.
- The local central limit theorem used in Propositions 4 and 5 is from memory, with numerical
  agreement only. Esposito and Van den Broeck and Semenov are from memory; the one source opened
  was a single passage.
- Fluctuating stirring was not modelled: stirring here is a steady mean input. With fluctuations,
  stirring alone can cross the barrier by chance (Kramers-type escape, from memory), so "lowers the
  barrier without crossing it" then holds only over a window short against the escape time.
- Stirring that slowly burns fuel before ignition (Arrhenius-type pre-burn) is not in either model;
  model A has no release below the barrier and model B has no fuel depletion.
- The composite is one dimension, one far place, one near place, rho = 0, one cell = one interior
  unit; the surface's varying circumference with height and other directions theta are not treated.
- How the surface's heading-resolved arrival maps to reflection (down to out, across to up) and
  whether the interior can tell headings apart is not decided; Theorem 2 is stated for both counts.
- No Lean.
