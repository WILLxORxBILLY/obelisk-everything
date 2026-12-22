# Independent check of p06-loop-threshold (S7, R14, T2)

Agent-written, 2026-11-11, by the checker (not the owner of the package). Scratch work, unfiled.
All my scripts are in this folder; run each as
`cd /private/tmp/claude-501/-Users-will-Developer-obelisk/d4e1903d-3bf1-4bc1-9d3d-f31bea4fa4ad/scratchpad/swarm/p06-loop-threshold/verify && PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python vN_*.py`
with the saved output next to it as `vN_*.out`. Nothing was written outside this folder.

## What I did

1. Re-ran every package script (`convergence.py`, `footprint_kernel.py`, `run_s7.py`, `split.py`,
   `switchon.py`, `t2.py`) into `rerun_*.out`. Every output is byte-identical to the package's saved
   `.out` file. (`overlap.py` and `surfaceG.py` are libraries with no output.) [COMPUTED]
2. Wrote my own scripts by different methods:
   - `v1_lattice.py`: places enumerated in (r, h); each overlap computed as the integral of w over the
     intersection of two strips by Gauss-Legendre quadrature (no binning, no cumulative sums);
     leading values by Lanczos (`eigsh`) instead of dense `eigh`.
   - `v2_continuum.py`: continuum limits computed directly on the continuum surface kernel (Nystrom on
     composite Gauss rules for the product-form weightings; piecewise-constant Galerkin with the
     logarithmic part integrated exactly for the footprint weighting), instead of refining the lattice.
   - `v3_switch_t2.py`: switching-on by integrating the continuous-time loop du/dt = -u + beta M g(u)
     with `solve_ivp` (the package used fixed-point iteration); T2(i) by 300 random pairs rho <= rho'
     over all five weightings checking the first 10 values; T2(ii) by brute force over all return
     heights and 200 random column-stochastic interiors; the two-direction case rebuilt at place level.
   - `v4_nodes.py`: nodal counts using right eigenvectors of the non-symmetrised product G Q (package
     used the symmetrised operator), robust tolerance, 1450 random profiles per weighting; direct test
     that inv(G) is tridiagonal with negative off-diagonals for product-form weightings.
   - `v5_t2table.py`: key rows of the package's T2 and band-split tables at n = 120 with my own builder.
3. Re-derived each proof by hand (below), looking for the failing step.
4. Sources: the package cites no opened source (it says so, and labels Sturm / Gantmacher-Krein as
   [MEMORY]). I did not open a source either; the steps that rest on standard theorems are listed
   below with their standing.

## Outcomes, claim by claim

### S7a. Session numbers reproduced; convergence

**Outcome: confirmed.** [COMPUTED, `v1_lattice.out`] With my quadrature build at N = 23 (276 places):
uniform lambda1 = 60.9855, lambda2/lambda1 = 0.251074; footprint lambda1 = 321.1544, ratio 0.594774;
area 0.231555; atten (gamma = 2) 0.479089; ringplace 0.215964. All equal the package's to every digit.
So 0.251 and 0.595 are reproduced and are the uniform and footprint weightings respectively.

Continuum limits by my different method [COMPUTED, `v2_continuum.out`]: uniform lambda1 = 0.1013213
(1/pi^2 = 0.1013212), ratio 0.250001; area 0.231495; atten 0.467077; ringplace 0.216007; footprint
0.606029 (Galerkin n = 200 ... 1600: 0.605990, 0.606020, 0.606027, 0.606029). The package's
extrapolated limits ("about 0.2315, 0.4671, 0.2160, 0.6060") all agree to the digits given. The
package's statement that 0.595 is about 2% off its limit is right (0.5948 vs 0.6060, 1.9%).

Proof P2 (uniform exact lattice formula) re-derived: a place with down-arm bin A and across-arm bin B
covers bins A+1..B; it covers both m <= m' iff A in {0..m-1} and B in {m'..N}, giving
G = m(N+1-m'); this is (N+1) T^(-1) with T = tridiag(-1,2,-1); eigenvalues of T are
4 sin^2(n pi/(2N+2)). The formula lambda_n = (N+1)/(4N sin^2(n pi/(2N+2))) and the ratio
1/(4 cos^2(pi/(2N+2))) follow. [PROVED, checked] The continuum statement (kernel
min(t,t')(1 - max(t,t')), eigenfunctions sin(n pi t), values 1/(n^2 pi^2), place patterns
(cos n pi a - cos n pi b)/(n pi)) is also correct; I checked the place-pattern integral and the sign
of the second pattern on the strips [0, 1/2] and [1/2, 1].

Footprint kernel: I re-derived int_{a<t} int_{b>t'} (b-a)^(-2) db da = ln(t'/(t'-t)) + ln(1-t)
= ln(t'(1-t)/(t'-t)) for t < t'. Confirmed, and my Galerkin on this kernel reproduces the lattice limit.

### S7b. Pattern shapes

**Outcome: confirmed with correction.** (i) first pattern positive everywhere and simple: confirmed
(Perron-Frobenius; irreducible because the place r = h = 1 lights the whole strip; `v1` finds
min v1 > 0 for all five weightings). (ii) symmetric weightings give an even first pattern centred at
exactly 1/2 and an odd second pattern with node at 1/2: confirmed (the swap (a,b) -> (1-b,1-a) maps the
lattice to itself and commutes with M when w(1-t) = w(t) and c is symmetric).
(iii) product form gives simple values and n - 1 sign changes: confirmed numerically (0 violations in
about 1440 random profiles each for uniform, area, atten, ringplace, `v4_nodes.out`), and the key
structural step is confirmed directly: inv(G) is tridiagonal to 1e-14 with strictly negative
super-diagonal for all four product forms. The final step (Sturm oscillation for Jacobi matrices) is
standard but is [MEMORY] in the package and I did not open a source; it remains a cited-from-memory
step, honestly labelled.

Correction to the wording "centred exactly at half height **only when** the weighting is symmetric
under swapping the down and across arms" (Verdicts table, S7b): only "if" is proved, not "only if".
Counter-instance: the area weighting (w = 1 - t, not symmetric) with send-back share rho = t gives
first-pattern centre 0.5000 (`t2.out` area row "rho=t"; `v4_nodes.out`), because the effective weight
t(1 - t) is symmetric. Corrected statement: "the first pattern is centred exactly at half height
whenever the effective surface weight w(t) rho(t) and the place factor are unchanged by swapping the
two arms; otherwise it generally moves (0.38 for the area weighting with rho = 1)."

Note on the session's phrase "centred near half height": the package uses two different centre
measures (run_s7 uses v1^2-weighted strip midpoints, giving 0.446 for area; convergence.py uses the
w-weighted surface pattern, giving 0.373 at N = 23 and 0.382 in the limit). Both are honest but the
reader should know they differ. My surface-based centre at N = 23 is 0.3733 (area), 0.4750 (ringplace),
0.5000 (the three symmetric ones), matching `convergence.out`.

### S7c. Switching-on condition for a saturating g

**Outcome: confirmed with correction (two small gaps, the statement holds).** I re-derived P4 line by
line. Nonexistence for beta lambda1 <= 1 (pairing with v1 > 0 and g(y) < beta y), existence for
beta lambda1 > 1 (monotone iteration from eps v1), uniqueness among positive states (the scaling
argument using g(sy) > s g(y)), and the no-threshold result with f > 0 are all correct.
Gaps: (1) convergence to 0 at exactly beta lambda1 = 1 is asserted but only the strict case is
argued; it does hold (v1.T(e) < v1.e for every nonzero e >= 0, so v1.e_k decreases to a limit and a
compactness argument forces every limit point to be 0), so this is a missing line, not an error.
(2) The proof assumes M symmetric (pairing with v1 as both left and right vector). T2(ii) then applies
"threshold = 1/lambda1(M_B)" to the non-symmetric loop operator M_B = Ks B W Ks^T. The argument carries
over using the left Perron vector for nonexistence and the right one for existence when M_B is
irreducible; but M_B need not be irreducible (the rank-one interior "return everything at height t*"
gives zero rows for places whose strip misses t*). For that case the onset value 1/rho(M_B) still holds
for existence (monotone iteration from eps times a nonnegative right Perron vector), while the
uniqueness and "positive everywhere" parts do not carry over as stated. Corrected statement:
"For non-symmetric M_B the onset gain is 1/rho(M_B) (spectral radius); uniqueness and positivity of
the switched-on state hold when M_B is irreducible."

Numerics by a different method [COMPUTED, `v3_switch_t2.out`, ODE integration]: N = 23 uniform,
beta* = 1/60.9855 = 0.016397. At 0.95 and 0.995 times beta* the state decays to 2e-14 and 3e-10; at
1.005 times beta* a positive state appears (|e| = 1.38 for tanh, 0.059 for y/(1+y), min e > 0);
with f = 1e-3 at 0.3 beta* a positive state exists. Agrees with `switchon.out`.

### S7d / T2(i)-(ii). Does taking in raise or lower the threshold?

**T2(i) (taking in, nothing returned): confirmed.** Proof re-derived: M_rho' - M_rho = Ks W (R'-R) Ks^T
is positive semidefinite, so every value is monotone (Courant-Fischer); bounds rho_min, rho_max follow
the same way; the strictness argument (left Perron vector of the irreducible A' = G Q_rho', then
(A'-A)x = 0 forcing x > 0 and A' = A since G > 0 entrywise) is correct. Random-pair test: 300 pairs,
all five weightings, first 10 values: 0 order violations, 0 strictness failures (`v3_switch_t2.out`).
The hardening corollary is correct under an assumption the package leaves implicit: rho changes slowly
compared with the loop's own settling (quasi-static); "switches on once beta >= beta*(s)" needs that.

**T2(ii) (taking in, some returned): confirmed with correction.** The local-return case
(rho_eff = rho + gamma(1 - rho)) is right; my check gives 0.75 and 1.25 of the mirror's value for
gamma = 0.5 and 1.5 at rho = 0.5. The passive bound lambda1(B W G) <= max column sum of W G is right
(spectral radius of a nonnegative matrix is at most its largest column sum, and B's columns sum to at
most 1). Continuum value: int min(t,t')(1-max(t,t')) dt = t'(1-t')/2, maximum 1/8, so the largest
possible drop below the mirror is pi^2/8 = 1.2337 for the uniform weighting. My brute force over all
60 return heights gives 1.2331 at n = 60 (equal to the column-sum bound at that n); 200 random
column-stochastic interiors reach at most 0.8686.
Corrections: (a) "that bound is reached **only** by sending everything back at half height": "only" is
not proved (the inequality's equality case was not analysed); say "is reached by". (b) The Verdicts row
for T2 says "raise (passive interior)". That is inconsistent with the package's own T2(ii): a passive
interior that moves energy between heights CAN lower the threshold below the mirror's (up to pi^2/8).
The correct row is: "raise when nothing taken in comes back (W20 read as work kept); a passive interior
can lower it below the mirror's by at most a factor pi^2/8 (uniform weighting); a larger drop needs an
interior that gives back more than it took in." (This matches the S7d row, which is worded correctly.)
(c) The bound pi^2/8 is specific to the uniform weighting; for other weightings it is
max_t' int w(t) G(t,t') dt / lambda1, not computed in the package.

### T2(iii). Merge or split

**(a) coupling graph: confirmed.** Entries of M_rho are integrals of rho w c over overlaps, so taking
in only deletes couplings; return adds a nonnegative term, so it only adds couplings. Across directions
only the interior can couple (R14). Two-direction numbers rebuilt at place level, n = 60
(`v3_switch_t2.out`): equal directions, no crossing: two equal leading values (0.08520), separate;
30% crossing: shared in-phase leading pattern (share 0.500), out-of-phase value 0.07242, ratio
0.850 = 0.68/0.80, which I also get by hand (in phase rho_eff = 0.6 + 0.5 x 0.4 = 0.8; out of phase
0.6 + 0.5 x 0.4 x (1 - 2 x 0.3) = 0.68). Unequal (0.7, 0.6) with crossing: share 0.676 in the harder
direction (package 0.676 at N = 100). The package's absolute values (0.08352 at N = 100) differ from
mine only by lattice size.
Caveat on wording: "taking in can only split; sending back can only merge" is a statement about the
coupling graph (who shares with whom), not about patterns; the package says so in (a) but the
Verdicts row compresses it. Keep the qualifier.

**(b) within one direction, product form: confirmed (numerically and structurally; final Sturm step
[MEMORY]).** See S7b(iii).

**(c) near-splitting and footprint reordering: confirmed.** Band-gap rows recomputed at n = 120
(`v5_t2table.out`): uniform 0.694 / 0.404 / 0.086 at band widths 0.1 / 0.5 / 0.9 (package at N = 200:
0.694 / 0.402 / 0.084); area grows (0.753 / 0.806 / 0.879); atten 0.421 / 0.103 / 0.008; footprint
0.287 / 0.057 / 0.002. "No positive lower bound" is supported by the trend, not proved; it should carry
[COMPUTED], not [PROVED]. Footprint reordering reproduced independently: 7 violations in 1451 random
profiles at n = 40, the first with node counts (0, 2, 1) at value ratios 1 : 0.488 : 0.338 (well
separated, so not a near-degeneracy artifact).

T2 table rows (lambda1 relative to the mirror) recomputed at n = 120: uniform rho = t 0.521, step
0.659, band 0.643, zero below 0.3 0.872; area rho = t 0.418, rho = 1 - t 0.614; atten and footprint
rows agree to within 0.002 of the package's N = 200 values. The area-weighting observation
(softness at the wide end costs more than near A) is confirmed numerically; its link to W17/W18 is
labelled [INFERENCE] in the package, correctly.

### R14. Sharing only within a direction

**Outcome: confirmed under the stated condition.** Under S3 both arms stay in the meridian half-plane
at angle theta, so every strip lies on the generator at theta; two generators meet only at the apex,
measure zero, so M is block-diagonal by direction for every weighting and every rho. The condition
(strips of zero angular width; any spreading around the axis would change it) is stated in the
package's "What rests on what". The repaired wording (cross-direction coupling only through the
interior) is a correct consequence.

## Rules 6, 7, 8

- **Rule 6 (labels).** No [MEMORY] or [INFERENCE] item is presented as proved or sourced: the Sturm /
  Gantmacher-Krein step is marked [MEMORY], the convergence rate of the footprint lattice and the
  W17/W18 link are marked [INFERENCE], no [SOURCE] is claimed and "No literature was opened" is stated.
  Two lapses of form: the Verdicts table gives two labels per row ("COMPUTED, PROVED"), where the rule
  asks for exactly one per statement; and many sentences in "Exact statements" carry no label of their
  own (the label sits on the matching proof section). Also two items labelled PROVED are only
  computed: "the gap has no positive lower bound" (T2(iii)c) and "reached only by" (T2(ii)). Standard
  theorems used without a label (Perron-Frobenius, Courant-Fischer, column-sum bound on the spectral
  radius) are textbook facts I re-checked in use; strictly they would carry [MEMORY].
- **Rule 7 (language).** Searched the result for "people", "human", "voter", "coalition", "subject":
  none. The result speaks of places, strips, surface and interior only. Kept.
- **Rule 8 (settled matters).** Activation is not used or defined; no "activation energy"; the cone's
  shape is used as fixed; no cylinder; L3 not used. On the open "lands on nothing" question: places with
  r > 1 or h > 1 (an arm misses the surface) are left out of M. The package states this as a modelling
  choice, not a rule, and lists it under "Not done". One phrase leans further than that ("each such case
  is simply 'lights no strip under S3'"); better to enumerate the readings (lights nothing; lights a
  strip truncated at the base, from 0 to h; lights only the across-arm point) and note that the
  reported numbers are for the first reading only. The session's 276-cell lattice is exactly this
  choice, which is why the numbers match. Kept in substance, with that wording note.

## Not checked

- No published source was opened by me; the Sturm oscillation step stays [MEMORY] (strongly supported
  numerically and by the verified tridiagonal structure).
- I did not compute the passive-interior bound for the non-uniform weightings.
- I did not test including places with r > 1 or h > 1 under any of the alternative readings above.
