# p05-narrow-end: the narrow constitutive end (claim R3, tension T5)

Agent-written, 2026-11-11, unfiled exploratory work. Folder:
`/private/tmp/claude-501/-Users-will-Developer-obelisk/d4e1903d-3bf1-4bc1-9d3d-f31bea4fa4ad/scratchpad/swarm/p05-narrow-end/`.
All commands below are run from that folder as
`PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python <script>`;
the printed output of each run is saved beside the script as `<script>.out`
(`walk.out`, `beam.out`, `population.out`, `extra.out`).

## Verdicts

| id | claim | verdict | label | one line |
|---|---|---|---|---|
| N1 | W18 under S3 alone | FAILS AS STATED, repaired | PROVED | Under the bare right-angle cast a place at height h >= 1 - eps puts half its emission in the cap within eps of A at every departure; narrowness protects nothing. Repaired: W18 needs a medium that spreads or loses. |
| N2 | W18 under S3 + removal S6(a) | FAILS AS STATED, repaired | PROVED | The far-out clause holds (factor e^{-gamma d}) but equally at every height; the "less departed near A" clause fails in total (indifferent to height) and is reversed per unit surface. |
| N3 | W18 under S3 + smearing S6(b) | HOLDS UNDER STATED CONDITIONS | PROVED + COMPUTED | Far places land exponentially little near A; the narrow-end clause holds for the smeared part only, with a floor e^{-lambda d}/2 from unswitched walkers that ignores how narrow the target is; the effect is shared with the wide end. |
| N4 | W18 under the spreading beam, section 3(d) | HOLDS | PROVED + COMPUTED | Return on a band at height h falls as (1 - h)/l^2; the departure needed for a fixed return shrinks as sqrt(1 - h) (computed slope 0.499); far out lands ~1/d^2; both kinds of work. |
| N5 | Weakest assumption making W18 a theorem | HOLDS (theorem) | PROVED | Bounded arrival per unit surface, by a bound phi(d) that falls with departure, implies both clauses of W18 for taken-in and sent-back work alike. Narrow clause minimal form: no concentration onto small caps. |
| N6 | T5: concentrate or starve | RESOLVED, both hold in stated regimes | PROVED + COMPUTED | One place's cast: no concentration per unit surface under spreading, starvation in total in proportion to area. All places together: the across casts aim at the axis, so A is a focus; per unit surface it concentrates like 1/(1 - h) under S3, capped near 1/beta under spreading. Crossover departure d* ~ (1 - h)/beta. |
| N7 | Both kinds of work | HOLDS UNDER STATED CONDITIONS | PROVED | Under S2 taken-in = (1 - rho) x arriving, sent-back = rho x arriving; every upper bound on arriving bounds both; "all else equal" in W18 means equal rho. |

## Exact statements

**Common setting.** [INFERENCE, stated as definitions] Cone surface Sigma: r = 1 - z,
0 <= z <= 1, apex A at z = 1. A place x = (r, h, theta) outside, departure d = r + h - 1 > 0
(S3: both arms have this length). Surface per unit height at height z: 2 pi (1 - z) in the
brief's measure; true area carries a further constant factor sqrt 2 (the 45 degree slant), which
cancels in every ratio below. The cap of depth eps: C_eps = {z >= 1 - eps}, brief-measure area
pi eps^2 (true sqrt2 pi eps^2). The band B(h, Delta) = {|z - h| <= Delta/2}, brief-measure area
exactly 2 pi (1 - h) Delta (the integrand is linear). A place emits e (take e = 1), half per
arm unless stated. mu_x is the measure of x's emission arriving on Sigma; what does not arrive is
either removed (S6(a)) or lands on nothing (a case enumerated below, no rule imposed).
W18 is read as two clauses [INFERENCE: reading of the owner's sentence]:
 (W18a) the departure from which a given return R can be got from a band near A shrinks as the
 band approaches A;
 (W18b) places far out land little on the narrow end, both of work taken in and of work sent back.

**N1 (S3 alone).** With arms that land exactly at their cast points, the fraction of x's
emission landing in C_eps is N(r, h) = 1/2 [h >= 1 - eps] + 1/2 [r <= eps], independent of d.
For every d > 0 there is a place at departure d with N >= 1/2. Per unit surface S3 is a point
mass on the generator theta_x (unbounded density). Repaired statement: under S3, W18 holds only
if "far out" is read as "at a height below 1 - eps", i.e. it is about height, not departure.

**N2 (S3 + removal).** N(r, h) = e^{-gamma d} (1/2 [h >= 1 - eps] + 1/2 [r <= eps]). (W18b) holds
with rate e^{-gamma d} uniformly in the target, so it is not a narrow-end effect. In total, the
departure giving a fixed return on a band is the same at every height: (W18a) fails. Per unit
surface, with a place that keeps an angular cell of width dtheta, the across-arm density on its
landing band is e^{-gamma d}/(2 (1 - h) dtheta Delta); a fixed per-area return then needs
d = d0 + (1/gamma) ln((1 - h0)/(1 - h)), which grows toward A: (W18a) is reversed.

**N3 (S3 + smearing).** Walk of S6(b): switching chance a per cell, cell 1/N, rate lambda = aN
per unit length. The mass landing at heights >= 1 - eps from a place at height h is
P(k <= (h - 1 + eps) N) with k the number of down-steps. (i) It falls exponentially in d once
d > 2 eps (the bulk lands near the strip's midpoint h - d/2). (ii) It never falls below the
unswitched across walker, (1/2)(1 - a)^{n-1} -> (1/2) e^{-lambda d}, which lands exactly at height
h whatever eps is. (iii) In the meridian half-plane the map (r, h) -> (h, r) swaps down and across
and the narrow end with the wide end, so (i)-(ii) hold identically for the base band.
Statement that holds: under smearing, W18b holds with rate e^{-lambda d}; W18a holds for the
smeared part (to put the bulk within depth eps of A requires d <= 2 eps) but not for the
unswitched part; and the cause is the end of the strip range, not small area.

**N4 (spreading beam).** Each arm is a pencil of directions uniform in solid angle over a cone of
half-angle beta about the arm (beta = 0 is S3), solid angle Omega = 2 pi (1 - cos beta).
 (a) Exact bound: the arrival per unit true surface from one place satisfies
 J_x(s) <= 2 e / (Omega d^2) for every s on Sigma, at every height.
 (b) In the overspill regime (beam footprint wider than the target), arriving on a target T at
 distance l is (e/2) A_perp(T)/(Omega l^2) to leading order, A_perp the silhouette area of T seen
 along the arm. For the band at the place's own height, A_perp = 2 (1 - h) Delta, so
 return = rho (1 - h) Delta / (Omega l^2) and a fixed return R needs
 l* = sqrt((1 - h) Delta rho / (Omega R)), i.e. l* proportional to sqrt(1 - h).
 For the cap, A_perp = eps^2 (across arm) or pi eps^2 (down arm): proportional to cap area.
 This is the 3(d) form "area there over departure squared", with l (distance to the axis for the
 across arm) in place of d; they agree when d >> 1 - h.
 (c) Crossover: the cast lands whole near height h while beta d < c (1 - h) (c of order 1) and
 starves beyond, so d*(h) ~ (1 - h)/beta.

**N5 (theorem).** Assumption BI(phi): for every place x and every s on Sigma,
dmu_x/dA (s) <= phi(d(x)) e(x), with phi nonincreasing and phi(d) -> 0 as d -> infinity.
Then for every surface region S: mu_x(S) <= phi(d) e |S|, and under S2 with any rho(s) in [0,1]
both taken-in tau_x(S) and sent-back sigma_x(S) are <= phi(d) e |S|. Consequently
 (W18b) sup over places with d >= d0 of sigma_x(C_eps), tau_x(C_eps) <= phi(d0) e sqrt2 pi eps^2,
 which tends to 0 as d0 grows and as eps shrinks;
 (W18a) a return R on B(h, Delta) is possible from departure d only if
 phi(d) >= R / (e 2 sqrt2 pi (1 - h) Delta), i.e. d <= dbar_R(h) := sup{d : phi(d) >= that},
 and dbar_R(h) is nonincreasing in h and becomes impossible (empty) once
 R > phi(0+) e 2 sqrt2 pi (1 - h) Delta.
Minimality: the narrow-end clause, quantified over all small targets, is equivalent to uniform
non-concentration, lim_{eps -> 0} sup_{d(x) >= d0} mu_x(C_eps)/e(x) = 0 for every d0 > 0; any
medium with a point mass on Sigma at a fixed fraction (S3, S3 + removal, the unswitched part of
smearing) violates it and W18a with it. BI(phi) is the weakest local, checkable condition I found
that gives it with a rate (the area law); it need only hold near A. Without phi -> 0 the far-out
clause fails (S3).

**N6 (T5).** Three exact statements, which together dissolve the tension:
 (i) One place, per unit surface: under spreading the density is bounded by 2e/(Omega d^2) at every
 height; the narrow end does not concentrate one place's cast. Under S3 the density is a point mass
 (concentration is the beta -> 0 limit).
 (ii) One place, in total: the amount caught by a near-A target is at most density x area, and in
 the overspill regime equal to it up to the incidence factor; the narrow end starves in proportion
 to its area.
 (iii) All places together (uniform per unit volume, 0 <= h <= 1, 1 - h < r <= R, rotationally
 symmetric): under S3 the arrival per unit height at depth D = 1 - h' is T(D) = pi (R^2 + D^2)/2 and
 per unit surface T/(2 pi D) = (R^2 + D^2)/(4 D), which grows without bound toward A. The cause is
 focusing: every across arm points at the axis, so an annulus of places of area pi (R^2 - D^2)
 feeds a circle of length 2 pi D. Removal keeps the focus (scaled); spreading caps it at roughly
 1/beta; smearing removes it except in a thin layer of depth of order 1/lambda right at A.
Resolution: "a small area concentrates arriving energy" is true of the converging population
seen per unit surface and of near places (d < d*(h)); "far out lands little" is true of one far
place's cast in total. They are statements about different quantities and different departures.

**N7 (both kinds of work).** Under S2 with sent-back = rho x arriving and taken-in =
(1 - rho) x arriving, rho in [0,1] per patch: every upper bound on arriving is an upper bound on
each kind; every equality (overspill regime) carries over with the factor rho or 1 - rho. W18's
"all else equal" is satisfied by equal rho at the heights compared; with unequal rho the bound of
N5 still holds because rho <= 1.

## Proofs and computations

**Proof of N1.** [PROVED] Under S3 the down arm of x = (r, h) lands at height 1 - r if r <= 1 and on
nothing if r > 1; the across arm lands at height h if 0 <= h <= 1, and on nothing if h > 1. Each
carries e/2. So the mass in C_eps is (e/2)[h >= 1 - eps] + (e/2)[1 - r >= 1 - eps]. Take
x = (1 - h + d, h) with h = 1 - eps/2: for every d > 0 it is outside the cone at departure d and
puts e/2 in C_eps. The mass sits on the single generator theta_x, so it has no density with
respect to area. Computed confirmation: `beam.py` part A, rows beta = 0.00: cap fraction 0.5 for
d = 0.1 ... 4 (h = 0.97, eps = 0.1), with the down arm landing on nothing for r > 1 (miss 0.5).
[COMPUTED, `beam.py`, `beam.out`]

**Proof of N2.** [PROVED] Multiply each arm's mass by e^{-gamma d}; the indicator part is as in N1, so
for fixed d the total in any target near A does not depend on how narrow the target is, only on
whether the cast point lies in it. Per unit surface: a place holding angular cell dtheta lands its
across arm on the patch of brief-measure area (1 - h) dtheta Delta (band thickness Delta); the
density is (e/2) e^{-gamma d}/((1 - h) dtheta Delta). Setting it equal to its value at (h0, d0) and
solving gives d = d0 + (1/gamma) ln((1 - h0)/(1 - h)), increasing as h -> 1. Population check:
`population.py` shows removal keeps the per-surface rise toward A (top bin / mid bin 8.0 for
gamma = 2 and 4.1 for gamma = 5, R = 1) while shrinking all totals. [COMPUTED, `population.out`]

**Proof of N3.** [PROVED for (ii), (iii); COMPUTED for (i)] (ii) The walker that starts across and
never switches takes n = dN across steps and lands at height h; its probability is
(1/2)(1 - a)^{n - 1} (first step in the held direction, a switch chance before each of the
n - 1 later steps), and with a = lambda/N this tends to (1/2) e^{-lambda d}. It lies in C_eps for
every eps >= 1 - h. (iii) Write the walk in the meridian half-plane with u = r, v = h. Swapping
u <-> v swaps the down and across moves, preserves the switching law and the start mixture
(1/2, 1/2), maps the surface line u + v = 1 to itself, and maps landing height z to 1 - z; so the
law of landing height from (r, h) mirrored is the law from (h, r). (i) `walk.py` computes the exact
landing law by dynamic programming. It first reproduces the brief's S6(b) numbers for a = 0.1:
d = 4: 0.7290 at the two cast points, 0.2710 in the middle half; d = 16: 0.2059 and 0.5217;
d = 64: 0.0013 and 0.8378. Then with N = 200, lambda = 10, eps = 0.1, place at h = 1, the fraction
landing in the cap is 1.0, 1.0, 1.0, 0.513, 0.293, 0.083, 0.010, 0.0024 for
d = 0.02, 0.05, 0.1, 0.2, 0.3, 0.5, 0.8, 1.0; the mirror (wide end) column is identical. At
d = 0.5 the fraction falls with the cap depth (0.335, 0.083, 0.026, 0.009, 0.0057, 0.0043 for
eps = 0.2 ... 0.005) toward the floor 0.0031 = (1/2)(0.95)^{99}. [COMPUTED, `walk.py`, `walk.out`]
Population (`population.py`, `extra.py`): with smearing the per-surface arrival near A falls below
the mid-height value (top-bin/mid 0.44 at R = 1, bins of 0.05) and, resolved to single cells of
1/400 (`extra.py` part 1), stays near 0.5-0.6 down to depth 0.02, then rises like 1/D only within
about 0.01 of A (per-area 0.76 at D = 0.011, 1.68 at D = 0.0038, 8.5 in the last cell), the rise
coming from the unswitched walkers (predicted T(0) about pi/lambda^2 = 0.031; measured T 0.040 at
D = 0.0038). [COMPUTED, `extra.out`]

**Proof of N4(a).** [PROVED] Directions are uniform in solid angle over the beam, so each arm carries
energy (e/2)/Omega per steradian inside the beam and none outside. A surface element dA at distance
l from x with incidence angle alpha subtends dA cos(alpha)/l^2 steradians; a ray is counted only at
its first hit, so the energy on dA is at most (e/2) cos(alpha) dA/(Omega l^2) <= (e/2) dA/(Omega l^2).
Every point of Sigma is at distance at least d/sqrt2 from x: in the meridian plane the distance to
the line r + z = 1 is (r + h - 1)/sqrt2, and moving off the meridian only increases distance since
r^2 + rho^2 - 2 r rho cos(phi) >= (r - rho)^2. Hence per arm J <= e/(Omega d^2) and for both arms
J <= 2e/(Omega d^2). Integrating over C_eps (true area sqrt2 pi eps^2) gives the rigorous cap bound
min(1, 2 sqrt2 pi eps^2/(Omega d^2)), printed as "rigorous" in `beam.out`; it holds at every row
(it is loose by a factor of about 17 at d = 4 because it ignores incidence and uses the closest
possible distance).

**Proof of N4(b).** [PROVED to leading order in beta; COMPUTED check] For small beta the arm's
energy per unit area across the beam at distance l is (e/2)/(Omega l^2) uniformly over the
footprint disc of radius about beta l. When the target's silhouette lies inside the footprint, the
caught energy is that density times the silhouette area. Seen along the across arm, the cone near
height z has horizontal width 2(1 - z), so a band of thickness Delta at height h has silhouette
2(1 - h) Delta, and the cap is the 90 degree wedge of depth eps, area eps^2; seen from above, the cap
is a disc of area pi eps^2. Return on the band: (e/2) 2 (1 - h) Delta rho/(Omega l^2); setting it to
R gives l* as stated. Checks [COMPUTED, `beam.py`]: part A, h = 0.97, eps = 0.1, the cap fraction
against the overspill formula (column "asym"): beta = 0.1, d = 1, 2, 4: 0.1599, 0.0410, 0.0101
against 0.1592, 0.0398, 0.0099; beta = 0.2, d = 1, 2, 4: 0.0415, 0.0103, 0.0026 against 0.0398,
0.0100, 0.0025. Part B, beta = 0.1, Delta = 0.02, R = 0.01, l* for h = 0.5, 0.7, 0.8, 0.9, 0.95, 0.98
gives a log-log slope of 0.499 against 1 - h (overspill law 0.5); the measured l* = d* + (1 - h)
(5.42, 4.33, 3.50, 2.54, 1.69, 1.12) lie within -5 to +1 percent of the formula (5.64, 4.37, 3.57,
2.52, 1.78, 1.13), which is inside the 10 percent step of the departure grid used to find d*. Part C: per unit true
surface on the band, the peak density is flat in height at fixed d (d = 1: 11.10, 11.24, 11.55 at
h = 0.5, 0.8, 0.95; d = 3: 1.31, 1.27, 1.33), about cos 45 degrees times the beam density, while the
total on the band falls toward A at large d (d = 3: 0.0213, 0.0132, 0.0034).

**Proof of N4(c).** [COMPUTED, `beam.py` part A] At h = 0.97 (1 - h = 0.03) the across arm stays whole
(cap fraction about 0.5) up to d = 0.5 for beta = 0.05, d = 0.2 for beta = 0.1, d = 0.1 for
beta = 0.2, and falls beyond, consistent with d* proportional to (1 - h)/beta. [INFERENCE for the
general form, from the footprint radius beta d against the local width 1 - h.]

**Best case per departure.** [COMPUTED, `extra.py` part 2] Maximum over place height h in [0.6, 1]
of the fraction landing in C_0.1, for d = 0.05, 0.1, 0.2, 0.5, 1, 2, 4:
S3: 1, 1, 0.5, 0.5, 0.5, 0.5, 0.5; removal gamma = 2: 0.90, 0.82, 0.34, 0.18, 0.068, 0.0092, 0.0002;
smearing lambda = 10: 1, 1, 0.51, 0.083, 0.0024, 0, 0; beam beta = 0.1: 1, 0.5, 0.5, 0.40, 0.159,
0.043, 0.010; beam beta = 0.2: 1, 0.5, 0.45, 0.17, 0.047, 0.010, 0.0026. Only S3 stays flat; the beam
falls as 1/d^2 (ratios 3.7 and 4.2 per doubling at beta = 0.1), removal and smearing exponentially.

**Proof of N5.** [PROVED] mu_x(S) = integral over S of dmu_x/dA <= phi(d) e |S|. Under S2,
sigma_x(S) = integral over S of rho dmu_x and tau_x(S) = integral over S of (1 - rho) dmu_x, each at
most mu_x(S) since 0 <= rho <= 1. With |C_eps| = sqrt2 pi eps^2 (true area) this gives W18b. If
return R reaches B(h, Delta) from x then R <= phi(d) e |B| = phi(d) e 2 sqrt2 pi (1 - h) Delta, so
phi(d) >= R/(e 2 sqrt2 pi (1 - h) Delta); the right side increases as h -> 1, and since phi is
nonincreasing the set of admissible d shrinks: dbar_R(h) is nonincreasing, and empty once the right
side exceeds phi(0+). Minimality: if for some d0 and c > 0 there are places with d >= d0 and
mu_x(C_eps) >= c e for arbitrarily small eps, then the return available from departure >= d0 does
not shrink with the target, which is the negation of W18a over all small targets; conversely the
non-concentration condition is exactly what W18a asserts there. N1-N3 exhibit point masses; N4
satisfies BI with phi(d) = 2/(Omega d^2). BI need only hold on a neighbourhood of A for the
narrow-end conclusions. [The step "BI is the weakest checkable condition" is INFERENCE: I did not
prove that no weaker local condition gives an area-law rate.]

**Proof of N6(iii).** [PROVED, checked by quadrature] Across arms landing at height h' come from
places at height h' with D < r <= R: volume per unit height pi (R^2 - D^2), carrying half, gives
pi (R^2 - D^2)/2. Down arms landing at h' come from places at r = D with h' < h <= 1: volume
2 pi D x D per unit r, half, gives pi D^2. Sum pi (R^2 + D^2)/2; divide by 2 pi D. `population.py`
reproduces it (top bin/mid 15.51 = 10.006/0.6451 at R = 1). Spreading population [COMPUTED]: per
unit surface top bin/mid bin = 10.2, 6.0, 2.8 for beta = 0.05, 0.1, 0.2 at R = 1 (6.97, 3.40, 1.47 at
R = 2), against 15.5 (18.0) for S3; the cap ceiling scales roughly as 1/beta, matching a focusing
gain of min(r/D, about 1/beta) [INFERENCE for the gain formula]. Lands on nothing in the population:
spreading 2-8 percent at R = 1, 43-49 percent at R = 2 (mostly down arms beside the base).
[COMPUTED, `population.out`]

**Return to the emitting place.** [PROVED under an added assumption, not part of the brief's
models] If a patch re-sends its sent-back energy as a beam of solid angle Omega' toward x, and x
presents cross-section sigma_x, x receives at most rho mu_x(S) sigma_x/(Omega' l^2). In the overspill
regime the round trip then scales as A(S)/l^2 x sigma_x/l^2, i.e. as l^{-4}: the far-out clause is
stronger for what a place gets back than for what it lands.

**Lands on nothing (enumerated, no rule imposed).** Down arm of a place with r > 1 (passes beside
the base); across arm of a place with h > 1 (passes above A) or h < 0; spread rays that pass beside
the narrow end (miss 0.65-0.87 at h = 0.97, d >= 1 in `beam.out`); smearing walkers that reach the
base plane before the surface (44 percent of the R = 2 population).

## Testable hypotheses

All are testable in a synthetic world (the scripts here are first instances); none can be tested on
real records without a way of measuring arrival on the surface, which nothing approved supplies.

- **H1 (area law at the narrow end).** Measured: return on a band of fixed thickness at height h from
  a place at that height, against its distance l. Predicted under any spreading medium: return
  proportional to (1 - h)/l^2; equal-return distance proportional to sqrt(1 - h). Refuted if the
  log-log slope of equal-return distance against 1 - h is not 1/2 within error (computed once:
  0.499).
- **H2 (which medium: the per-surface profile near A).** Measured: arrival per unit surface against
  depth below A from a rotationally even population. Predicted: S3 and removal rise like 1/D without
  bound; spreading rises but saturates near 1/beta; smearing dips below mid-height values and rises
  only within about 1/lambda of A. Refuted for a medium if its profile has the other shape. This
  separates the four media (it also answers part of T6).
- **H3 (far-out share).** Measured: the largest fraction of one place's emission that lands within
  eps of A, over heights, at departure d. Predicted: flat at 1/2 under S3, ~1/d^2 under spreading,
  ~e^{-c d} under removal or smearing. Refuted if a medium claimed to be spreading gives a flat or
  exponential curve.
- **H4 (crossover).** Measured: the departure at which a cast aimed at height h stops landing whole.
  Predicted: proportional to (1 - h)/beta. Refuted if it does not shrink linearly toward A.
- **H5 (both kinds of work alike).** With rho fixed and equal across heights, taken-in and sent-back
  near A have the same dependence on d and h. Refuted only if S2's linear split is wrong; in a
  synthetic world this is true by construction, so it tests the code, not the world.

## What rests on what

- N1-N4 rest on S3 (the cast geometry, from [OWNER] W1 "cast a 90 degree angle straight down and
  straight across"), on the brief's S6(a), S6(b) and section 3(d) (the other assistant's forms, not
  the owner's), and on the surface measure 2 pi (1 - h) per unit height.
- N5 rests only on S2's split with rho in [0,1] ([OWNER] W20 "whatever energy the cone doesn't
  reflect, it absorbs"; the rho form is the candidate of section 3(c)) and on the hypothesis BI; it
  does not need S3.
- N7 rests on S2 as above.
- The reading of W18 as two clauses is mine ([INFERENCE]); the clauses use the owner's words
  [OWNER] W18 "must be less departed from it to generate the same reflection" and "far out ...
  will therefore not naturally land on much constitutive work being done -- whether that means
  work being done to the constitutive end interior, or work being reflected back".
- N6 bears on section 3's "small area concentrates" (the other assistant's) and on [OWNER] W17
  "lower towards material there is more surface area ... on the more constitutive end less surface
  area".
- Feeds R9 (far out must emit harder): under spreading, holding a fixed return needs emission
  growing like l^2/(1 - h); under removal like e^{gamma d}. Feeds T6 through H2.
- Nothing here uses activation, the third level, or any rule about landing on nothing.

## Not done

- No proof that BI is the weakest condition yielding an area-law rate; only that uniform
  non-concentration is equivalent to W18a over all small targets and that BI implies it.
- The overspill formula N4(b) is leading order in beta; I did not bound the next-order term, and
  the equal-return distances were located only on a grid with 10 percent steps.
- Smearing was run only on the meridian (no spread around the axis); a smearing walk that also
  spreads in theta was not built. Removal and spreading together (phi = e^{-gamma d}/d^2) were not
  computed, only noted as covered by N5.
- The focusing-gain formula min(r/D, about 1/beta) for the spreading population is inferred from
  the computed ratios, not derived.
- Reflection direction: I counted sent-back as a total into expressionspace and gave only a
  conditional bound for what returns to the emitting place; mirror reflection (S3's "down turns
  into out") and its destination were not traced.
- Rho was held equal across heights; no model of how structure beneath A differs from structure
  lower down was used (W17's catalyst remark not touched).
- Places above A (h > 1) were excluded from the populations except as a lands-on-nothing case.
- Nothing was reviewed independently; Monte Carlo errors were not estimated beyond fixed seeds
  (sample sizes 6e4 to 2e6 rays per point).
