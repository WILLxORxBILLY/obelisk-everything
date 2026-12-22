# p08 — Held far from equilibrium (claims S8, R4; tensions T7, T8)

Agent-written, 2026-11-11, package `p08-far-from-equilibrium`. Nothing here is adopted, nothing is
theory text. Every number comes from a script in this folder; the command for all of them is

    cd /private/tmp/claude-501/-Users-will-Developer-obelisk/d4e1903d-3bf1-4bc1-9d3d-f31bea4fa4ad/scratchpad/swarm/p08-far-from-equilibrium
    PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python <script>.py

Scripts and saved outputs: `t7_frame.py` → `t7_frame.out`; `t8_scan.py` → `t8_scan.out`;
`wobble.py` → `wobble.out`; `r4_loop.py` → `r4_loop.out`; `r4_window.py` → `r4_window.out`.

Source read in full by this package: Deacon T.W. & García-Valdecasas M. (2023), "A thermodynamic
basis for teleological causality", Phil. Trans. R. Soc. A 381: 20220282,
[doi:10.1098/rsta.2022.0282](https://doi.org/10.1098/rsta.2022.0282), full text retrieved from
PubMed Central (PMC10277768), sections 1–8 and abstract. Below: "D&GV". Schrödinger's *What Is
Life?* was NOT reopened by this package; statements attributed to it rest on `threadF.md` and are
labelled [MEMORY].

## Verdicts

| id | claim | verdict | label | one line |
|---|---|---|---|---|
| T7-a | The section 3 bargain is relaxation to rest | HOLDS UNDER STATED CONDITIONS | [PROVED] [COMPUTED] | Gradient flow of F: F falls, rest point has no net flow anywhere, no rotation, no lasting cycle; requires c > largest overlap value q1, else runaway (no rest at all). |
| T7-b | The same ingredients, recast with a source and a sink, describe a state held away from rest | HOLDS | [PROVED] [COMPUTED] | Field enters as supply s_i = Σ_s K(i,s) B(s) from the surface, loss λ to a background; steady state carries currents; entropy production σ = 2.957 in the test geometry. |
| T7-c | Condition that separates the two | HOLDS | [PROVED] [COMPUTED] | Held away ⟺ s_i/(λ_i π_i) is not the same at all linked places ⟺ some cycle through the reservoir has non-zero affinity ⟺ σ > 0. |
| T7-d | A measurement that detects it | HOLDS UNDER STATED CONDITIONS | [PROVED] [COMPUTED] | Cross-correlation of two places is time-asymmetric; its initial slope equals the net flow between them (independent units). |
| S8-a | Staying away needs a steady supply and somewhere for disorder to go | HOLDS | [PROVED] [COMPUTED] | No supply: runs down; no loss: no steady state; both: steady state with σ ≥ 0. |
| S8-b | A regularity over n units wobbles by about 1/sqrt(n) | FAILS AS STATED, REPAIRED | [PROVED] [COMPUTED] | Exact: relative wobble = 1/sqrt(Σ m_i) = 1/sqrt(n·m̄) (Poisson); near the loop threshold n is replaced by n_eff = n(1 − gμ/λ). |
| S8-c | Minimum size of a pattern | HOLDS UNDER STATED CONDITIONS | [PROVED] [COMPUTED] | n ≥ (z_α+z_β)²(m_p+m_b)/(m_p−m_b)²; at n = z²(m_p+m_b)/Δ² detection is 50/50 (computed 0.49–0.50). |
| S8-d | A pattern lives on a push from outside and ends with it | HOLDS UNDER STATED CONDITIONS | [PROVED] [COMPUTED] | Linear recast: s → 0 ⇒ everything → 0; loop model: P = 0 ⇒ total budget strictly falls to zero. |
| S8-e | "Equilibrium is expression diffused to sameness, which is apathy" | FAILS AS STATED, REPAIRED | [PROVED] [INFERENCE] | Equilibrium = no net flow (detailed balance). It is uniform only with no field held; with a fixed field it is patterned (Boltzmann-like). Calling it "apathy" is an interpretation this package does not make. |
| R4 | The closed loop interior-field / outside-work has the shape of D&GV's linked pair | FAILS AS STATED, REPAIRED | [PROVED] [COMPUTED] [SOURCE] | Closed loop alone runs down (Lyapunov proof). With an independent outside supply, a threshold on the outside, and S2's split, a toy patch meets 4 of D&GV's 6 criteria, only inside a window of supply; 2 not met or not tested. |
| T8 | W8 "low energy = within a shared cast" vs "lowest state = patternless" | RESOLVED: both hold, in different situations | [PROVED] [COMPUTED] | Patternless is the minimum with no field held; W8 is the marginal cost (∂F/∂u_i) and the minimum relative to a held field; the field itself must be held, so in the long run without supply the patternless state wins. |

## Exact statements

**Setting (all candidate encodings of this package).** A finite set of places i = 1..n outside the
cone, in one direction θ (S3), at (r_i, h_i) with r_i + h_i > 1. Surface points s with heights
h_s. Transfer weight K(i,s) = footprint(i,s)·exp(−γ d_i), d_i = r_i + h_i − 1, footprint uniform on
the strip 1 − r_i ≤ h_s ≤ h_i (section 3, S3). Intensity u_i ≥ 0. Overlap matrix
Q_ij = Σ_s K(i,s) Φ_A(s) K(j,s); Q_ij > 0 exactly when i and j light a common surface point where
Φ_A > 0 (so only places in the same direction θ with overlapping strips). q1 = largest eigenvalue
of Q.

**The bargain (section 3, the other assistant's form).** F[u] = (c/2) Σ u_i² − (1/2) uᵀQu +
T Σ u_i ln u_i, and du/dt = −∇F (each place changes in place; nothing passes between places).

**T7-a.** (i) Along any solution, dF/dt = −|∇F|² ≤ 0, with equality only at rest points ∇F = 0.
(ii) If c > q1, F is strictly convex on u > 0, has exactly one minimiser u*, every solution
converges to it, and the linearisation there is −Hess F, a symmetric negative-definite matrix:
real decay rates, no rotation, no periodic orbit. (iii) Read as exchange with one common bath
(the net exchange at place i is −∂F/∂u_i), the rest point has zero net exchange at every place;
with added noise of strength θ the stationary law is ∝ exp(−F/θ) and its probability current is
exactly zero. That is equilibrium in the strict sense (detailed balance). (iv) If c < q1, F is
unbounded below along the top overlap mode; the flow runs away (no rest state at all). Computed:
c = 2q1 converges (|∇F| = 7e-16, Jacobian eigenvalues real, largest −7.63); c = 0.5q1 diverges
(max u ≈ 1e6 when stopped).

**T7-b (the recast).** Same places and the same K, Φ_A and T. Three changes of reading:
- *Source.* What the surface sends out at s, B(s) (the interior's field Φ_A(s), plus under S2 the
  part ρ(s) of what arrives that is sent back), reaches place i along the strip i lights:
  supply s_i = Σ_s K(i,s) B(s) > 0. (A place gets back from exactly the strip it lights, S3.)
- *Sink.* Each place loses at rate λ_i > 0 to a background reservoir ("no longer differentiated
  expression"), and under S2 the part (1 − ρ) of its arrival is taken in by the interior (a second
  sink for the outside, which is the interior's intake; see R4).
- *Moves.* Expression passes between linked places with rates k_ij ≥ 0 that are in balance with
  a profile π > 0 (π_i k_ij = π_j k_ji). Here T u ln u is kept where it belongs physically: it is
  the entropy of the moves; with π_i ∝ exp(−V_i/T) the moves are the transport (master-equation)
  gradient flow of Σ u_i V_i + T Σ (u_i ln u_i − u_i) [MEMORY: Maas 2011 / JKO for this reading].

Mean equation: dm_i/dt = s_i − λ_i m_i + Σ_j (k_ji m_j − k_ij m_i). Flows: supply s_i, loss
λ_i m_i, net current J_ij = k_ij m_i − k_ji m_j. Entropy production rate (units of the
Boltzmann-like constant; dissipated free energy per unit time is T·σ):

σ = Σ_{pairs} (k_ij m_i − k_ji m_j) ln[(k_ij m_i)/(k_ji m_j)] + Σ_i (s_i − λ_i m_i) ln[s_i/(λ_i m_i)].

Statement: for λ > 0 the steady state m* is unique and positive (connected linkage), and σ(m*) ≥ 0.

**T7-c (the separating condition).** On a connected set of places, the following are equivalent
at the steady state: (1) σ = 0; (2) every individual flow balances its reverse (all J_ij = 0 and
s_i = λ_i m_i); (3) s_i/(λ_i π_i) is the same number at every place; (4) every cycle
reservoir → i → j → reservoir has zero affinity, A_ij = ln[(s_i/(λ_i π_i))/(s_j/(λ_j π_j))] = 0.
Otherwise the state is held away from equilibrium (σ > 0). When the moves themselves break
balance (no π exists), the state is held away a fortiori; the general test is Kolmogorov's: the
extended chain (places + reservoir) is in equilibrium iff every cycle's forward and backward rate
products are equal [MEMORY for the name; proof given here only for the case stated].
Key point for T7: a steady state is equilibrium not when the *net* change is zero (that is true of
every steady state) but when *each* flow balances its own reverse. The bargain's rest has one
flow per place, so zero net change forces zero flow; the recast has three or more flows per place
that cancel only in sum.

**T7-d (measurement).** Independent units of expression (linear recast): for two places i ≠ j,
C_ij(τ) = Cov(N_i(t), N_j(t+τ)) = m_i P_ij(τ), P = exp(τG). (a) If the state is equilibrium,
C_ij(τ) = C_ji(τ) for all τ. (b) d/dτ [C_ij − C_ji] at τ = 0 equals J_ij, the net flow i → j.
So: record two places' fluctuations; a time-asymmetric cross-correlation (one place's fluctuation
tends to be followed by the other's more than the reverse) detects being held away, and its initial
slope measures the flow. One place's own record is not enough (its autocorrelation is always
symmetric in τ).

**S8-a.** In the recast with total M = Σ m_i: dM/dt = Σ s_i − Σ λ_i m_i. No supply (s = 0):
m(t) → 0 exponentially. No loss (λ = 0, no other sink) and Σ s > 0: M grows without bound, no
steady state. Both present: a unique steady state, held away iff T7-c fails.

**S8-b (repaired).** Linear recast with independent units: the stationary counts at distinct
places are independent Poisson variables with means m_i. For a region R of n places, the total
N_R is Poisson with mean Σ_R m_i, so its relative wobble is exactly 1/sqrt(Σ_R m_i) =
1/sqrt(n·m̄_R). The wobble is 1/sqrt(n) only in units where each place holds one unit on average;
the count of units, not of places, is what matters. The T u ln u term fixes the unit: the Gaussian
curvature of F at the minimum is T/m, i.e. variance m in units of T. Near the loop threshold
(linear loop with gain g on an overlap matrix M, top value μ, loss λ, noise 2D per place), the
pattern mode's variance is D/(λ − gμ): the effective number of independent places is
n_eff = n(1 − gμ/λ) (exact for the mode; approximate for the plain sum).

**S8-c.** A region of n places with mean m_p per place, set against a background region of n
places with m_b: the difference of totals has mean nΔ (Δ = m_p − m_b) and variance n(m_p + m_b).
Expected z-score = Δ sqrt(n)/sqrt(m_p + m_b). Detection at level z_α with power 1 − β needs
n ≥ (z_α + z_β)² (m_p + m_b)/Δ². Accuracy ε for a regularity needs n·m̄ ≥ 1/ε². Near threshold,
replace n by n_eff.

**S8-d.** Recast: with s ≡ 0 the steady state is m = 0 (for λ > 0). Loop model (R4): with outside
supply P = 0 the total W strictly decreases to 0.

**S8-e (repaired).** Equilibrium here means: every flow balances its reverse. (i) With no field
(Q = 0) the bargain's unique minimiser is the same value at every place (patternless). (ii) With a
fixed field the equilibrium is patterned by the field alone (in the transport reading,
m_i ∝ exp(−V_i/T), matching the existing Lean result `drift_settled`); it carries no flows. (iii)
A pattern that carries flows needs the recast. Whether the patternless state is "apathy" is not a
model statement; activation is given from outside and this package does not identify it with any
state of expression.

**R4 (repaired).** D&GV's criteria, as read in the source (abstract, sections 6–8):
C1 each component is a far-from-equilibrium self-organizing process driven by its own gradient,
terminal (self-undermining) on its own; C2 each produces the other's supportive boundary
conditions; C3 each limits the other's running down (prevents its termination); C4 they are
linked by a shared substrate: what one gives off is what the other needs; C5 the pair develops to
a target state that is not terminal for either, and returns to it when disturbed (repair); C6 the
unifying constraints persist through replacement of material, and the form can be carried to new
material (reproduction, multiple realisability). Their summary sentence: "each produces the
supportive and limiting boundary constraints for the other" [SOURCE, section 8].
Statement: (a) The closed loop (energy moves only interior → field → outside → arrival → taken in
→ interior, with any losses, no outside supply) cannot meet C5: its total energy is non-increasing
and it runs down to the zero state. (b) Under five added conditions — A1 an independent outside
supply P for the outside process; A2 a threshold (self-amplification) in the outside process; A3
S2's split with the sent-back fraction ρ set by the structure beneath the patch; A4 work taken in
builds structure with diminishing intake as ρ → 1; A5 P inside a window — a one-patch toy meets
C2, C3, C4, C5. C1 is met by the outside process and not by the interior side in its plain form;
C6 is not tested.

**T8.** (i) Field-free: the minimiser of F is patternless. (ii) With a held field, the marginal
cost of intensity at place i is ∂F/∂u_i = c u_i + T(ln u_i + 1) − (Qu)_i: being inside a cast
shared with expressed places lowers it by exactly (Qu)_i, and at rest u_i is a strictly increasing
function of (Qu)_i. (iii) The field is the interior's output and needs a budget (R4): when the
supply that holds it stops, the field runs down and (i) takes over. W8 is the statement about
energy relative to a held field (and about the local, marginal cost); "patternless" is the
statement about the absolute lowest state, with nothing held.

## Proofs and computations

**P1 (T7-a).** (i) d/dt F(u(t)) = ∇F·u' = −|∇F|². (ii) Hess F = cI − Q + T diag(1/u_i). Since Q is
symmetric (Q = K diag(Φ_A) Kᵀ, Φ_A ≥ 0, so also positive semidefinite) its largest eigenvalue is
q1; for c > q1, Hess F ⪰ (c − q1)I ≻ 0 on u > 0, so F is strictly convex. F → +∞ as |u| → ∞
(quadratic with positive coefficient) and ∂F/∂u_i → −∞ as u_i → 0⁺ (from T ln u_i), so the
minimiser is interior and unique, and the flow stays in u > 0 and in the bounded sublevel set; by
(i) and LaSalle's principle every solution converges to the unique rest point. The linearisation
is −Hess F, symmetric, so its eigenvalues are real and negative. A periodic orbit would need
F(u(t+τ)) = F(u(t)) with u non-stationary, impossible by (i). (iii) A rest point has ∂F/∂u_i = 0 for
all i, i.e. zero net exchange at every place in the single-bath reading. With dynamics
du = −∇F dt + sqrt(2θ) dW, the Fokker–Planck current is J = −p∇F − θ∇p; for p ∝ exp(−F/θ),
∇p = −p∇F/θ, hence J ≡ 0. (iv) If c < q1, take v the top eigenvector of Q (Perron: may be chosen
≥ 0, Q has non-negative entries); along u = t v (with v > 0 on its support) F(tv) =
(t²/2)(c − q1)|v|² + O(t ln t) → −∞. Computed in `t7_frame.py` (Part A): see `t7_frame.out` lines
[A]. The rest state correlates with the top overlap mode, corr = 0.960.

**P2 (field-free minimiser uniform; T8-i, S8-e-i).** With Q = 0, F = Σ f(u_i),
f(u) = (c/2)u² + T u ln u, strictly convex, and identical at every place. The unconstrained
minimiser solves f'(u_i) = 0 at each i; f' is strictly increasing, so the solution is one value
u* for all i. With a fixed total Σu_i = N the Lagrange condition f'(u_i) = μ again gives one
value. Computed: spread 0.0 (`t7_frame.out`, [A0]); `t8_scan.out` shows the rest state's max/min
ratio falling 2.264, 1.433, 1.187, 1.069, 1.000 as the field is scaled 1, 0.5, 0.25, 0.1, 0.

**P3 (T8-ii).** ∂F/∂u_i = c u_i + T(ln u_i + 1) − (Qu)_i by differentiation (Q symmetric). At rest
c u_i + T(ln u_i + 1) = (Qu)_i, and the left side is strictly increasing in u_i, so u_i is a
strictly increasing function of (Qu)_i (`t8_scan.out`: correlation 1.000 at every field scale
> 0). (Qu)_i = Σ_s K(i,s) Φ_A(s) I(s) with I = Kᵀu: the field-weighted cast that place i shares at
its own strip.

**P4 (T7-b, T7-c, S8-a).** Write G for the single-unit generator, G_ij = k_ij (i ≠ j),
G_ii = −Σ_j k_ij − λ_i; the mean equation is m' = s + Gᵀm. Row sums of −G are λ_i > 0, so −G is
strictly row-diagonally dominant with positive diagonal and non-positive off-diagonal: a
non-singular M-matrix, so (−Gᵀ)⁻¹ ≥ 0 entrywise, positive when the linkage is connected; hence
m* = (−Gᵀ)⁻¹ s > 0 is the unique steady state and every solution converges to it (all eigenvalues
of G have negative real part by Gershgorin). σ ≥ 0: each term has the form (x − y) ln(x/y) ≥ 0
with equality iff x = y. (1)⇒(2): σ = 0 forces k_ij m_i = k_ji m_j on every link and
s_i = λ_i m_i at every place. (2)⇒(3): balanced links give m_i/m_j = k_ji/k_ij = π_i/π_j, so on a
connected set m = aπ, and s_i = λ_i a π_i, so s_i/(λ_i π_i) = a everywhere. (3)⇒(2): if
s_i = a λ_i π_i, then m = aπ satisfies the mean equation (link terms vanish by balance, source and
loss cancel), and by uniqueness it is m*. (2)⇒(1) trivially. (3)⇔(4): the cycle
reservoir → i → j → reservoir has forward rates s_i, k_ij, λ_j and backward rates s_j, k_ji, λ_i;
using k_ij/k_ji = π_j/π_i its affinity is ln[(s_i λ_j π_j)/(s_j λ_i π_i)] = the expression in (4);
all vanish on a connected set iff the ratio is constant. S8-a: sum the mean equation over places
(link terms cancel). Computed (`t7_frame.py`, Part B; 115 places, 10 surface points, γ = 1,
Φ_A(s) = 1 − h_s/2, λ = 0.2, unit hop rates, B = Φ_A): total supply 53.8391 = total loss 53.8391;
σ = 1.694 (moves) + 1.263 (reservoir) = 2.957; largest neighbour current 0.233; the ratio
s_i/(λπ_i) ranges 0.796 to 4.637; the cycle affinity on the first link computed from rates
(0.0535) equals the formula (0.0535). Control with s ∝ λπ: σ = 1e-29, steady state flat to 6e-16
([B0]).

**P5 (T7-d).** Independent units: a unit at i at time t is at j at t + τ with probability
P_ij(τ); with Poisson stationary counts (P6), Cov(N_i(t), N_j(t+τ)) = m_i P_ij(τ). Under balance
with m = aπ: diag(π)G is symmetric (off-diagonal by balance, diagonal trivially), so
diag(π)Gᵏ = (Gᵀ)ᵏ diag(π) for every k, hence diag(π)exp(τG) is symmetric, i.e. m_i P_ij = m_j P_ji.
Slope: P_ij(τ) = δ_ij + τ G_ij + O(τ²), so d/dτ(m_i P_ij − m_j P_ji)|₀ = m_i k_ij − m_j k_ji = J_ij.
Computed ([C]): at τ = 1e-4 the antisymmetric part divided by τ matches the currents to relative
4.2e-4 (the deviation grows with τ as expected: 0.19 at τ = 0.05); equilibrium control
asymmetry 2.6e-16 ([C0]).

**P6 (S8-b).** Independent units with Poisson supply s_i, loss λ_i, moves k_ij. The generating
function G(z,t) = E Π z_i^{N_i} obeys
∂_t G = Σ_i s_i (z_i − 1) G + Σ_i λ_i (1 − z_i) ∂_i G + Σ_{i,j} k_ij (z_j − z_i) ∂_i G.
Try G = exp(Σ m_i (z_i − 1)), so ∂_i G = m_i G. The right side over G is
Σ_i (z_i − 1)(s_i − λ_i m_i) + Σ_i z_i (Σ_j k_ji m_j − m_i Σ_j k_ij); the second sum equals
Σ_i (z_i − 1)(Σ_j k_ji m_j − m_i Σ_j k_ij) because Σ_i (Σ_j k_ji m_j − m_i Σ_j k_ij) = 0. So the
right side is Σ_i (z_i − 1)·(mean-equation right side at i) = 0 at the steady means: the product of
independent Poisson laws is stationary (and, the chain being irreducible on counts, the unique
one). Variance = mean and independence give Var N_R = Σ_R m_i. Link to T u ln u: ln Poisson(k; m)
= −[k ln(k/m) − k + m] + O(ln k) (Stirling), and the bracket is (1/T)[F_i(k) − F_i(m)] for
F_i(u) = T(u ln u − u) + u V_i with m = exp(−V_i/T); its curvature at m is T/m. Computed
(`wobble.py` Part 1, exact event-by-event run on a ring of 40 places, 2900 samples): var/mean per
place 0.937–1.071; relative wobble of regions of 1, 4, 10, 30 places 0.546, 0.310, 0.214, 0.123
against 1/sqrt(Σm) = 0.548, 0.309, 0.210, 0.124; largest correlation between distinct places
0.074 (sampling). Near threshold (Part 3): A = −λI + gM symmetric, Lyapunov equation
AΣ + ΣAᵀ + 2DI = 0 gives Σ = −D A⁻¹, so the top mode has variance D/(λ − gμ); computed 1, 2, 10,
100 at gμ/λ = 0, 0.5, 0.9, 0.99 (formula identical); the plain sum's n_eff = 60, 30.9, 6.4, 0.65
(prediction n(1 − gμ/λ) = 60, 30, 6, 0.6).

**P7 (S8-c).** The difference of two independent Poisson totals has the stated mean and variance;
the normal approximation gives the bound. Computed (`wobble.py` Part 2): at n = z²(m_p+m_b)/Δ²
(z = 2) the fraction exceeding z is 0.499, 0.494, 0.494 for (m_p, m_b) = (3,2), (1.2,1), (30,20)
(n_min = 20, 220, 2), and at four times that n it is 0.979, 0.978, 0.979 — confirming that the
plain formula is the 50 % point and the power-corrected one is needed for reliable detection.

**P8 (R4-a: the closed loop runs down).** Any loop model whose only exchanges are (field from the
interior store to the outside), (arrival at the surface), (sent back to the outside), (taken in
to the interior store) and losses (medium, background, interior decay) conserves energy at each
exchange and loses it in each loss. With W the sum of all stores, W' = −(sum of loss flows) ≤ 0,
and the loss flows are positive whenever any store is positive (each store has a loss or drains
into one that does). So W is a Lyapunov function, and by LaSalle the only invariant set in
{W' = 0} is the zero state: everything runs down. The explicit toy (`r4_loop.py`) has
W = x + ρ + S and W' = P − λx − (1 − ηc)(1 − ρ)κx − ερ − δS (checked: sum of rates equals the
formula, 1.599000 = 1.599000); with P = 0 the run ends at 1e-13 or below with W non-increasing
(`r4_loop.out` [5]). The pure return loop on the places (`t7_frame.py` Part D) is in detailed
balance (pairwise net flux 8e-18) and relaxes to a flat profile when lossless; with ρ = 0.6 and
medium removal its largest growth rate is −0.595 (it decays).

**P9 (R4-b: the repaired pair, toy for one patch).** Equations (candidate forms):
x' = g S h(x) + φρ − (1 − ρ)κx − λx, h(x) = x²/(1 + x²);
ρ' = η(1 − ρ)κx·c(ρ) − (φ + ε)ρ, c ≡ 1 (plain) or (a0 + ρ)/(a0 + 1) (structure helps build structure);
S' = P − g S h(x) − δS.
Arriving κx splits as S2: ρκx sent back, (1 − ρ)κx taken in; η of the intake is stored; the
interior emits field φρ from its store. Parameters g = 1, κ = 2, λ = 0.1, η = 0.8, φ = 0.3,
ε = 0.05, δ = 0.1, a0 = 0.1. Results (`r4_loop.out`, `r4_window.out`):
- Target state at P = 2: x = 16.82, ρ = 0.987, S = 1.82, all linear decay rates negative (largest
  real part −0.100) [1]. A dark state (0, 0, P/δ) is also stable; ignition needs a seed x ≈ 0.083
  (plain) or 0.105 (self-catalysing) [2].
- Repair (C5): structure knocked to 10 % of target → returns to the same target; outside
  intensity knocked to 30 % → returns [3].
- Mutual supply (C2): cut the field and the sending back to the outside → x → 0 with its supply S
  full and unused (20.0); cut the work taken in → ρ → 0 [4].
- Mutual limiting (C3): at the target the outside draws 1.82 per unit time from its own supply;
  holding the same intensity with nothing sent back would need 35.3 (×19.4) — the interior's
  return keeps the outside from exhausting its gradient and from falling to the dark state [6].
  Conversely the interior's intake shrinks as ρ → 1 (its own self-limiting), but the outside's
  intensity grows with ρ and keeps intake at 0.43 > 0 with ρ = 0.987 < 1 [6].
- Shared substrate (C4): the outside's loss across the surface (its intake (1 − ρ)κx) is the
  interior's input; the interior's output (field φρ and sent-back ρκx) is the outside's input. This
  is S2's split read as D&GV's "waste of one is the ingredient of the other" (the mapping is
  [INFERENCE]; the fit is structural).
- Window (A5): with no supply of its own beyond P, the outside alone has no stable lit state for
  P ≤ 2 (fixed points absent for P ≤ 1; unstable for P = 1.5, 2), while the coupled patch is lit
  for 0.3 ≤ P ≤ 2 (and beyond). For P = 3 the outside alone holds a stable lit state (x = 1.22):
  there the interior only enhances, it is not required. For P ≤ 0.2 neither lights. So mutual
  necessity holds in the window 0.3 ≲ P ≤ 2 for these parameters [7, r4_window].
- C1: the outside process has its own gradient (S), a threshold and depletes its gradient (S
  falls from 20 to 1.8): a self-organizing, self-undermining process in D&GV's sense. The interior
  side in plain form is a store filled by work, not a self-organizing process; the self-catalysing
  variant changes nothing qualitative (target x = 16.77, ρ = 0.987). Neither form exhibits the
  interior's own pattern-forming; R6/R10 (a barrier with release) is the candidate that would give
  it one, not tested here.
- C6 (persistence through replacement of material, reproduction): not represented in a one-patch
  toy; not tested.

**Note on scope.** The toy reads ρ at once as structure, as the sent-back fraction and as the
interior's stored budget at the patch. That triple identification is a convenience of the toy,
not a proposal.

## Testable hypotheses

1. **Held away vs at rest (T7-c/d).** Measure: the cross-correlation of fluctuations at two
   linked places, C_ij(τ) − C_ji(τ). Prediction: zero for all τ at rest; non-zero when the supply
   profile is not matched to the moves, with initial slope equal to the net flow. Refuted if a
   synthetic world with supply mismatch (σ > 0 by construction) shows symmetric cross-correlations
   within sampling error, or a balanced world shows asymmetry. Synthetic test: yes (independent
   units, `t7_frame.py` is the exact calculation; a stochastic run would be the empirical check).
2. **Supply removal ends patterns (S8-d).** Measure: pattern contrast after the surface supply is
   switched off. Prediction: contrast decays to zero at the slowest rate of the moves-plus-loss
   generator; it does not persist. Refuted if contrast persists without supply in a model with
   positive losses. Synthetic: yes.
3. **Wobble scales with units, not places (S8-b).** Measure: relative variance of a region's total
   against Σ m_i. Prediction: Var/mean = 1 per region far from the threshold. Refuted by
   over-dispersion far from threshold in a world of independent units. Synthetic: yes (done once).
4. **Wobble rises before a switch (S8-b, W11).** Measure: variance and correlation time of the
   pattern mode as the loop gain approaches threshold. Prediction: variance ∝ 1/(λ − gμ), effective
   independent places n(1 − gμ/λ) → 0: a pattern's envelope grows noisier and slower *before* it
   switches. Refuted if variance stays flat as the gain approaches the switching value. Synthetic:
   yes. (Critical slowing down as an early warning is a known phenomenon [MEMORY]; its use here is
   [INFERENCE].)
5. **Minimum size (S8-c).** Measure: detection rate of a planted region of n places with
   contrast Δ. Prediction: 50 % at n = z²(m_p + m_b)/Δ², rising to 1 − β at the power-corrected n.
   Refuted by a different crossover in a Poisson world. Synthetic: yes (done).
6. **Closed loop runs down (R4-a).** Measure: total energy in a loop world with no outside supply.
   Prediction: strictly decreasing to zero. Refuted by any persisting state without supply.
   Synthetic: yes (done).
7. **Mutual necessity window (R4-b).** Measure: whether the outside alone (sent-back fraction held
   at zero) and the coupled patch hold a lit state, across outside supply P. Prediction: a window
   of P where only the coupled patch is lit; below it neither, above it the outside alone suffices.
   Refuted if no such window exists for any parameters with a threshold outside process. Synthetic:
   yes (done for one parameter set).
8. **Repair (R4-b, C5).** Measure: return to the target after the structure under a patch is
   knocked down. Prediction: return to the same target inside the window; outside it, collapse to
   the dark state if the knock pushes below ignition. Synthetic: yes (done once).

## What rests on what

- T7 rests on section 3's functional (not the owner's words; the owner liked the picture, W15)
  and on S3 (strip geometry, for K and Q). The recast uses S2's split (W20: [OWNER] "whatever
  energy the cone doesn't reflect, it absorbs") only to name the second sink; T7-c holds with or
  without it.
- S8 rests on W10 ([OWNER] "i'm positive that its all gradients all the time") and W4 for the
  "field sets the gradient" reading; the "diffusion needs no force" point is Schrödinger via
  `threadF.md` [MEMORY]; in the model it is the fact that symmetric moves give net flow only from
  count differences (P4).
- S8-b/c rest on treating expression as made of independent units at rest; with interaction (the
  loop) the Poisson law is replaced by P6's linear-response form. Which unit expression is counted
  in is not settled anywhere; T in the bargain fixes it if the bargain is adopted.
- S8-e and T8: the field-imposed equilibrium matches the existing Lean result (DriftDiffusion,
  `drift_settled` / `drift_settled_log_gradient`, agent-written, outside the build root, read only).
- R4 rests on S1 (two fields meet only at the surface, W19), S2 (W20, W17), S7 (threshold loop) for
  A2, and on D&GV [SOURCE]. The repair adds A1 (an independent supply), which nothing in the
  owner's words supplies yet: where the outside's own gradient comes from is open.
- T8 rests on W8 ([OWNER] "seeking a low energy state is actually the tendency towards being
  WITHIN the cast of a cone that is sharing the same space") and on R4 (the field needs a budget).
- Not touched: activation (settled; not defined or measured here), the cone's shape, L3, residual
  space and density lines. The question of casts landing on "nothing" does not arise here.

## Not done

- Schrödinger's text was not reopened; the [MEMORY] items attributed to it rest on another
  agent's notes. Deacon's *Incomplete Nature* was not read. Schnakenberg's entropy-production
  formula, Kolmogorov's criterion and the graph-transport gradient-flow reading are recalled, not
  re-checked against sources (the facts actually used are proved here for the case stated).
- The recast was computed on one geometry (115 places, one direction θ, γ = 1, one field profile).
  No full three-dimensional cone, no ρ varying along the surface in the NESS calculation.
- The stochastic check of T7-d was done by exact formula, not by a long stochastic run on the
  cone geometry (the stochastic Poisson check was done on a ring).
- R4: one parameter set; the window was scanned only in P. C6 (persistence through material
  replacement, reproduction) not represented. The interior side was not given a pattern-forming
  process of its own; R6/R10 would be the place to try.
- No Lean was written (rule 1 forbids building in the repository; nothing was drafted either).
- The bargain's case q1 > c (runaway) was shown, not repaired; R1's ceiling under S2 is
  package-external.
