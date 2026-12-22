# p15-sources-sign-blind: order that ignores sign (agent-written, 2026-11-11)

Background survey only. This file proposes no definition, measurement method, formula or
aggregation of activation (brief rule 8). Where a quantity below is set next to the loop of
S7, that is an [INFERENCE] about what the loop produces as a by-product, not a recommendation
that any of them be adopted. Sources were opened through the arXiv reader tool and WebFetch;
how much of each was read is stated at its first use. All numbers come from
`signblind_checks.py` in this folder (output saved as `signblind_checks.out`), run with
`cd <this folder> && PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python signblind_checks.py`.

Sources opened:
- [CC] T. Castellani and A. Cavagna, "Spin-glass theory for pedestrians", arXiv cond-mat/0505032 (2005). Read sections 2.5 to 2.7 (pages 9 to 13), 3.2 to 3.3 (pages 17 to 19) and parts of pages 23, 24, 37, 40.
- [KG] H. G. Katzgraber, "Introduction to Monte Carlo methods", arXiv 0905.1629 (2011). Read sections 3 and 5 (pages 9 to 13, 20 to 22).
- [BA] H. G. Ballesteros et al., "Critical behavior of the three-dimensional Ising spin glass", arXiv cond-mat/0006211 (2000). Read sections I and II (pages 1 to 5).
- [MA] A. Majumdar, "Equilibrium order parameters of nematic liquid crystals in the Landau-De Gennes theory", arXiv 0808.1870 (2009). Read sections 1 to 3.1 (pages 1 to 10) and parts of 3.2.
- [MON] S. Morita, Y. Ozeki and H. Nishimori, "Gauge theory for quantum spin glasses", arXiv cond-mat/0508511 (2005). Read in full (15 pages); used only section 6 (Mattis model) and the gauge definitions of section 2.
- [WC] Wikipedia, "Curie's law" (fetched 2026-11-11, summary read).
- [WS] Wikipedia, "Spin glass" (fetched 2026-11-11, summary read).
- Searched but not opened in readable form: a paper by Sollich, Nishimori, Coolen on the Mattis model (PDF came back unreadable). Nothing below rests on it.

## Verdicts

| id | verdict | label | one line |
|---|---|---|---|
| C1 | HOLDS | SOURCE + PROVED + COMPUTED | The Edwards-Anderson quantity q_EA = mean of each unit's squared bias detects units held to a side whichever side; q_EA >= m^2, with q_EA = 0 exactly when no unit is biased. |
| C2 | HOLDS UNDER STATED CONDITIONS | SOURCE + PROVED | The nematic Q-tensor is the second moment of a head-tail-symmetric orientation distribution; its first (signed) moment vanishes identically; Q = 0 is necessary but not sufficient for full isotropy. |
| C3 | HOLDS | SOURCE + PROVED + COMPUTED | Magnitude forms (abs m, m^2, staggered m, overlap with a hidden pattern) see order that the plain average m misses; in the Mattis model the gauge pattern hides order from m but not from the pattern overlap or q. |
| C4 | HOLDS UNDER STATED CONDITIONS | SOURCE + PROVED + COMPUTED | Susceptibility (response to a push) is distinct from order: the uniform one equals scaled fluctuations of m; the spin-glass one equals V<q^2> = (1/V) sum <s_i s_j>^2 and is sign-blind; a paramagnet has finite nonzero response with zero order. |
| C5 | HOLDS UNDER STATED CONDITIONS | SOURCE + INFERENCE | The paramagnetic (indifferent) state is where every order quantity, signed and sign-blind, vanishes, not merely where m = 0; this holds in zero applied field; a field induces order that is not spontaneous. |
| C6 | HOLDS UNDER STATED CONDITIONS | PROVED + COMPUTED + INFERENCE | For a linearised S7-type loop e = g(Me + b) with M a nonnegative symmetric irreducible overlap matrix, the first pattern is one-signed, the second changes sign, and the response and the fluctuation variance along the first pattern diverge as g*lambda1 -> 1; these are the sign-blind by-products the loop produces without extra machinery. |
| C7 | HOLDS (as a toy) | COMPUTED | A toy strip-overlap matrix built from the S3 cast rule on 78 places reproduces the qualitative S7 picture (one-signed first pattern; second pattern top against bottom, ratio 0.254 plain, 0.234 area-weighted); it is not the S7 matrix. |

## Exact statements

Notation for C1 to C5 (lattice models, standard physics usage, not this model's terms): N
units i with values s_i = +1 or -1 (Ising) or unit vectors p (nematic); <.> is the average
over the equilibrium measure (thermal average), restricted to one pure state where the source
says so; an overline is the average over quenched disorder.

**C1 (Edwards-Anderson overlap).** [SOURCE, CC eqs. 24 to 26, 30 to 32] The magnetisation
m = (1/N) sum_i <s_i> is "zero at all temperatures" in a spin glass with unbiased disorder,
because the local magnetisations m_i = <s_i> are frozen "in different directions"; the
Edwards-Anderson parameter q_EA = (1/N) sum_i <s_i>^2 is nonzero when the m_i are, and is a
special case of the overlap q_ab = (1/N) sum_i <s_i>_a <s_i>_b between states a and b; the
paramagnetic state has self-overlap zero (CC page 12). [SOURCE, KG eq. 33] In simulation the
same order is measured from two copies with the same disorder and independent histories,
q = (1/N) sum_i s_i^alpha s_i^beta. What it distinguishes: m measures net alignment to one
side; q_EA measures how firmly each unit is held, to whichever side. Statement proved here:
for any numbers m_i in [-1, 1], q_EA >= m^2, with equality iff all m_i are equal, and
q_EA = 0 iff every m_i = 0. [PROVED, P1] [COMPUTED: ring of 10 with random-sign field,
m = +0.3575, q_EA = 0.1923.]

**C2 (nematic order).** [SOURCE, MA section 2, eqs. 1 to 9] Orientations p on the unit sphere
with a distribution psi satisfying psi(p) = psi(-p) ("indistinguishability of the states p and
-p"); the first moment vanishes for that reason; the order parameter is the normalised second
moment Q = integral (p ⊗ p - I/3) psi(p) dp, symmetric and traceless; isotropic psi gives Q = 0;
perfect alignment along the pair (e, -e) gives Q = e ⊗ e - I/3; uniaxial Q = s(n ⊗ n - I/3) with
scalar order s; eigenvalues lie in [-1/3, 2/3]. What it distinguishes from the signed
counterpart: the polar order <p> cannot see alignment of headless rods, since it is zero for
every psi with psi(p) = psi(-p); Q sees alignment along an axis regardless of which end points
which way. Condition stated here: Q = 0 does not imply psi uniform. [PROVED, P8]

**C3 (magnitude forms; hidden-pattern order).** (a) [SOURCE, KG section 3.1] With
antiferromagnetic coupling the ordered state is "staggered", so plain m stays near zero while
the order is in the staggered pattern. (b) [SOURCE, MON section 6, eqs. 67, 72, 73] In the
Mattis model the couplings are a gauge transform of a pure model by a site pattern; the
uniform order is the product m = m_cl0(K_p) m_0(K) of the pattern's own order and the pure
system's order, while the spin-glass order is q = m_0(K)^2, independent of the pattern; three
phases follow: paramagnet (both zero), ferromagnet (both nonzero), Mattis spin glass (m = 0,
q nonzero). (c) Classical Ising version proved here: for H = -J sum xi_i xi_j s_i s_j -
eps sum xi_i s_i on any graph, the overlap with the pattern (1/N) sum xi_i <s_i> equals the
pure ferromagnet's magnetisation in field eps, the plain m equals that value times
(1/N) sum xi_i (on a vertex-transitive graph), and q_EA and every <s_i s_j>^2 are unchanged.
[PROVED, P3; COMPUTED: m0 = 0.649312 = pattern overlap; plain m = 0.259725 = m0 * mean(xi);
q_EA 0.421607 in both.] (d) In a finite system in zero field every <s_i> = 0 by the flip
symmetry, so any order shows only in sign-blind form (|m|, m^2, two-point or two-copy
quantities). [COMPUTED: max |<s_i>| = 2.8e-16 with chi_SG = 8.58 against 1 for fully
independent units.] That simulators therefore report <|m|> rather than <m> is [MEMORY]
(Newman and Barkema's textbook), not checked.

**C4 (susceptibility and response).** [SOURCE, KG eq. 18] chi = (L^d / kT)(<m^2> - <m>^2):
the uniform response equals the scaled fluctuation of m. [SOURCE, BA eqs. 2 to 4, 8] Overlap
field q_i = s_i^(1) s_i^(2), total overlap q = (1/V) sum q_i, spin-glass susceptibility
chi_q = V <q^2>, which is the zero-momentum value of the overlap correlation function.
Proved here: for two independent copies with the same disorder, V<q^2> = (1/V) sum_ij
<s_i s_j>^2, a sum of squared correlations, hence blind to the sign of each correlation.
[PROVED, P2; COMPUTED: 2.374275 both ways.] [SOURCE, KG section 5.1] At the spin-glass
transition "the susceptibility shows a cusp" (the uniform one); [SOURCE, BA section I] the
transition is "signalled by the behavior of the non-linear susceptibility". [SOURCE, WC]
Curie's law chi = C/T for a paramagnet holds "only ... for high temperatures and weak magnetic
fields": the indifferent state responds, finitely, with M = 0 at H = 0. What it distinguishes:
order is a property of the state; response is a property of how the state moves under a push.
A system can respond strongly with no order (near a threshold), and a sign-blind response
(chi_SG) can diverge while the signed one (uniform chi) only shows a cusp.

**C5 (the paramagnet as the opposite of order).** [SOURCE, CC page 12; eq. 58; page 24] The
paramagnetic state has self-overlap zero; q_0 = 0 "is always solution" and "is the
paramagnetic solution"; above the static transition the overlap distribution is trivial,
P(q) = delta(q). [SOURCE, WS] the glassy phase has m = 0 but q nonzero, so the full phase
description needs both m and q. [SOURCE, MA eq. 4] the isotropic liquid has Q = 0.
Statement: the indifferent state is the one in which all order quantities, signed and
sign-blind, vanish (m, staggered m, pattern overlaps, q_EA, Q); m = 0 alone also holds in
antiferromagnets, spin glasses, Mattis spin glasses and nematics (polar moment), so m = 0 does
not identify indifference. Conditions: zero applied field and, for the thermodynamic
statements, the infinite-size limit with pure states (CC section 2.5). [SOURCE, CC page 23]
q_0 = 0 is "correct in absence of external magnetic field": a field induces mutual overlap,
so under a field the opposite of order is not reached, and field-induced order must be
separated from spontaneous order. [INFERENCE] Read across: "indifferent" means each unit is
held by nothing to either side (all m_i = 0, C1), which is a stronger condition than "the
sides balance" (m = 0).

**C6 (by-products of the S7 loop) — conditions, then statement.** Model as stated in the brief,
S7: emissions e (one per place, in one direction theta), e = g(Me + b), M the overlap of lit
strips (geometry only), b what the interior sends. Assumptions added here: (i) linearise g to a
constant gain g >= 0; (ii) M = A W A^T with A the place-to-surface incidence and W >= 0 a
weighting along the surface, so M is symmetric, entrywise nonnegative and positive
semidefinite; (iii) M is irreducible (the overlap graph is connected; true if one place's strip
meets every other strip, as the place at r = 1, h = 1 does in the toy). Statements [PROVED,
P4 to P7]: (a) the largest characteristic value lambda1 is simple and its pattern v1 has all
entries strictly positive (the whole plane moving together); every other pattern changes sign;
(b) for 0 <= g lambda1 < 1, e = g (I - gM)^-1 b, the response matrix g(I - gM)^-1 =
sum_k g^{k+1} M^k is entrywise nonnegative, and its value along v1 is g/(1 - g lambda1), which
diverges as g lambda1 -> 1; (c) with independent noise of size sigma added each step,
e_{t+1} = gMe_t + noise, the stationary covariance is sigma^2 (I - g^2 M^2)^-1 and the
variance along pattern k is sigma^2/(1 - g^2 lambda_k^2); (d) two copies driven by the same b
and independent noise have time-averaged overlap (1/P) sum_i ebar_i^(1) ebar_i^(2) =
(1/P) sum_i ((I - gM)^-1 b)_i^2, zero when b = 0. [COMPUTED: response along v1 equals
g/(1 - g lambda1) to the printed digits at g lambda1 = 0.5, 0.9, 0.99, 0.999; covariance
relative error 0.044 (plain) and 0.043 (area-weighted) over 40000 steps; mode variances 0.0278
and 0.0104 as predicted; two-copy overlap 0.00643 against predicted 0.00648 with drive, 0.00000
without.] [INFERENCE] Which survey quantities the loop yields by itself: the loop gain
g lambda1 and its margin 1 - g lambda1; the response (susceptibility) g(I - gM)^-1, in
particular its divergence at threshold; the variance of fluctuations along each pattern (the
size of a pattern regardless of sign); the magnitude of each pattern amplitude. An
Edwards-Anderson-type two-copy overlap needs a second copy or long time averages under noise,
so it is a by-product only of a stochastic run, and under a common drive b it measures
drive-induced, not spontaneous, order (the analogue of C5's field-induced overlap). A
nematic-type quantity needs a unit variable with head-tail equivalence; S7's emissions are
intensities e >= 0 and contain none, so the loop does not produce one. Caveat: because e >= 0,
"which side a unit takes" exists in S7 only as the sign of a deviation from a reference state,
or the sign of a pattern amplitude beyond the first; the sign-blind/signed distinction of the
survey applies to those deviations, not to e itself.

**C7 (toy matrix).** Places on a 12 by 12 grid of (r, h) in (0, 1]^2 with r + h > 1 (78
places), each lighting the strip [1 - r, h] (S3), M_xy = integral over the shared strip of a
weight w(z), w = 1 or w = 1 - z. [COMPUTED] lambda1 = 18.6405, lambda2 = 4.7286, ratio 0.254
(plain); 9.7769, 2.2841, ratio 0.234 (area-weighted); Perron pattern all positive (minimum
entries 6.3e-3 and 3.7e-4); second pattern takes both signs, correlation with height +0.696
and +0.648. The near-equality 0.254 against S7's 0.251 is noted, not explained; the grids and
weightings differ.

## Proofs and computations

**P1 (C1).** Let m_i in [-1, 1]. By Cauchy-Schwarz, ((1/N) sum m_i)^2 <= (1/N) sum m_i^2,
equality iff all m_i equal. q_EA = (1/N) sum m_i^2 is a sum of nonnegative terms, so it is 0
iff every m_i = 0. Hence m = 0 (balance) is implied by, but does not imply, q_EA = 0 (no unit
held). Computed check: `signblind_checks.py`, Part B, first line.

**P2 (C4).** q = (1/V) sum_i s_i^(1) s_i^(2), so q^2 = (1/V^2) sum_{i,j} s_i^(1) s_j^(1) s_i^(2)
s_j^(2). The two copies are independent with the same measure, so <q^2> = (1/V^2) sum_{i,j}
<s_i s_j>^2, and V<q^2> = (1/V) sum_{i,j} <s_i s_j>^2. Each term is a square, so the
quantity does not change if any unit's sign convention is flipped (s_i -> -s_i flips the sign
of <s_i s_j> for every j, not its square). Computed: Part B, second line (2.374275 both ways,
exact enumeration of 2^10 states).

**P3 (C3c).** Substitute sigma_i = xi_i s_i, a bijection of configurations since xi_i^2 = 1.
Then xi_i xi_j s_i s_j = sigma_i sigma_j and xi_i s_i = sigma_i, so the Mattis energy becomes
the ferromagnet's energy -J sum sigma_i sigma_j - eps sum sigma_i and the Boltzmann weights
correspond one to one. Therefore <xi_i s_i> = <sigma_i>_F, <s_i> = xi_i <sigma_i>_F,
<s_i>^2 = <sigma_i>_F^2, and <s_i s_j>^2 = <sigma_i sigma_j>_F^2. On a vertex-transitive graph
<sigma_i>_F = m0 for all i, so the pattern overlap is m0, plain m = m0 (1/N) sum xi_i, and q_EA
= m0^2 in both. This is the classical counterpart of [MON] eqs. 72 and 73. Computed: Part B,
third and fourth lines; fifth line shows the zero-field finite-size case.

**P4 (C6a).** M is symmetric with nonnegative entries and irreducible, so by the
Perron-Frobenius theorem its spectral radius lambda1 is a simple eigenvalue with a strictly
positive eigenvector v1 ([MEMORY] for the theorem statement; standard). M = A W A^T with
W >= 0 is positive semidefinite, so all lambda_k >= 0 and the spectral radius is lambda1. Any
other eigenvector v_k is orthogonal to v1: sum_i v1_i v_k,i = 0 with every v1_i > 0 and
v_k nonzero forces v_k to have entries of both signs.

**P5 (C6b).** e = g(Me + b) gives (I - gM)e = gb. For 0 <= g < 1/lambda1 the eigenvalues
1 - g lambda_k lie in (0, 1], so I - gM is positive definite and e = g(I - gM)^-1 b. The
Neumann series (I - gM)^-1 = sum_{k>=0} (gM)^k converges since the spectral radius of gM is
g lambda1 < 1, and each term is entrywise nonnegative, so a push b >= 0 raises every e_i. In
the eigenbasis the response along v1 is g/(1 - g lambda1), unbounded as g lambda1 -> 1.

**P6 (C6c).** With e_{t+1} = Ae_t + sigma z_t, A = gM symmetric, z_t independent standard
normal, and spectral radius g lambda1 < 1, the stationary covariance solves C = A C A + sigma^2 I;
the solution is C = sigma^2 sum_k A^{2k} = sigma^2 (I - A^2)^-1, convergent for the same
reason. Along v_k it equals sigma^2/(1 - g^2 lambda_k^2).

**P7 (C6d).** In the script each copy follows e_{t+1} = gMe_t + b + noise. The mean obeys
ebar = gM ebar + b, so ebar = (I - gM)^-1 b for both copies; independent zero-mean noise does
not enter the time-averaged means in the long-time limit, so the two-copy overlap of means
tends to (1/P) sum ebar_i^2, which is 0 iff b = 0 (I - gM is invertible).

**P8 (C2 condition).** Let psi put mass 1/6 on each of +-e1, +-e2, +-e3. Then psi(p) = psi(-p),
the second moment is (1/3)(e1 ⊗ e1 + e2 ⊗ e2 + e3 ⊗ e3) = I/3, so Q = 0, yet psi is not uniform
(it is concentrated on six points). So Q = 0 says the second moment is isotropic, not that the
distribution is; higher even moments carry further order (cubic order here).

**Computations.** `signblind_checks.py` (this folder), output `signblind_checks.out`. Part A:
toy M (C7), Perron and sign checks (C6a), response at four gains (C6b), 40000-step noisy loop
(C6c), two-copy overlap with and without drive (C6d), for two weightings. Part B: exact
enumeration on a ring of 10 Ising units (C1, C3, C4). Random seed 20261111.

## Testable hypotheses

All are about a synthetic world (the loop of S7 or the toy above), so a synthetic world can
test each.

- H1. Measured: the total response of emissions to a small uniform increase in b, as the gain
  g is raised toward 1/lambda1. Predicted: it grows as 1/(1 - g lambda1) and is finite and
  nonzero at every gain below threshold (a responsive but unordered state). Refuted if it
  saturates below threshold, or if it is zero far below threshold.
- H2. Measured: with b = 0 and symmetric noise, the two-copy overlap of time-averaged
  deviations, and the stationary variance along the first two patterns. Predicted: overlap
  tends to 0 with run length while the variances stay at sigma^2/(1 - g^2 lambda_k^2) > 0.
  Refuted if the overlap stays bounded away from 0 with b = 0 below threshold (which would
  mean the loop holds units to a side with no drive).
- H3. Measured: across many runs with different noise seeds, the signed average and the average
  magnitude of the second-pattern amplitude, at gains where the first two patterns are close.
  Predicted: if the setup is symmetric under swapping top and bottom, the signed average is
  near 0 while the magnitude average is clearly positive (order hidden from the signed
  quantity, as in C3). Refuted if signed and magnitude averages agree. If the setup has no such
  symmetry the prediction does not apply, and that is itself checkable.
- H4. Measured: the two-copy overlap under a common drive b with mixed-sign entries, against
  (1/P) sum ((I - gM)^-1 b)_i^2. Predicted: agreement (computed once here: 0.00643 against
  0.00648). Refuted if the overlap exceeds the prediction systematically, which would signal
  order not explained by the drive.

## What rests on what

- C1 to C5 rest only on the opened sources and the proofs here; none rests on the owner's words.
- C6 rests on the brief's statement of S7 (the loop e = g(Me + b) and "M the overlap of strips")
  and on S3 for the strip picture; the added assumptions (linear gain, M = A W A^T, irreducibility)
  are this package's and are stated. If the S7 gain is nonlinear, (b) to (d) hold only for small
  deviations about a fixed point, with M replaced by the local slope matrix.
- C7 rests on S3 as written in the brief (strip from height 1 - r to h) and on restricting
  places to r <= 1, h <= 1; places with r > 1 (whose down arm passes below the base) are left
  out of the toy, not ruled on (brief rule 8, last item).
- Nothing here bears on, or proposes, what activation means [OWNER-settled, brief rule 8]. The
  survey's "paramagnet" sits beside the settled word that the opposite of activation is apathy,
  not opposition; any use of that parallel is for the owner, not this package.

## Not done

- The S7 matrix itself (276 cells, two weightings) was not rebuilt; C7 is a separate toy at 78
  places. The second-to-first ratio was not compared size by size.
- The unreviewed sketch that opening the door to the interior lowers the threshold (S7, T2) was
  not examined.
- Edwards and Anderson's 1975 paper, Binder's cumulant paper, de Gennes's book and the Newman
  and Barkema textbook were not opened; their content is used only through the opened reviews,
  and the use of <|m|> in simulations is [MEMORY].
- No nonlinear (saturating) gain was simulated, so nothing is said about the loop above
  threshold; H3 is untested.
- No sources outside lattice and field models (for instance measures of polarisation used in
  opinion models) were surveyed, by the scope of the task.
