# p01-surface-rule: the surface rule and the ceiling (agent-written, 2026-11-11)

Package folder: `/private/tmp/claude-501/-Users-will-Developer-obelisk/d4e1903d-3bf1-4bc1-9d3d-f31bea4fa4ad/scratchpad/swarm/p01-surface-rule/`
Scripts: `ledger.py` (output `ledger_out.txt`), `hardening.py` (output `hardening_out.txt`).
Command for both: `cd <folder> && PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python <script>.py`.

Scope: S2, R1, T3, T4, and what "structure beneath a patch" must minimally be. Nothing here
is adopted theory; the owner's rule in words is W20 and W17, everything formal is agent-written.

## Verdicts

| id | verdict | label | one line |
|---|---|---|---|
| S2 | HOLDS UNDER STATED CONDITIONS | [PROVED] | The surface rule closes into an exact whole-system ledger, dE/dt = supply − (medium losses + dissipation), provided the medium and the interior are booked too: casting is debited from the place, the medium never delivers more than was cast, and the interior's own output is drawn from its store. |
| S2-form | HOLDS (as one admissible case) | [PROVED] | sent back = rho·arriving, taken in = (1 − rho)·arriving with 0 ≤ rho ≤ 1 is a special case of the general conserving surface (a 2×2 split whose columns sum to 1); rho may depend on the structure, on the arriving amount and on anything else without breaking the ledger. |
| R1 | FAILS AS STATED, REPAIRED VERSION HOLDS | [PROVED] [COMPUTED] | "rho ≤ 1 at the surface" alone does not bound anything (a medium that delivers 1.5× what was cast blows up with rho = 0.99). Repaired: under the whole ledger, a closed system is bounded by its initial energy for all time, with no further assumption; a supplied system grows at most linearly; a bound uniform in time needs one extra assumption, a loss rate that grows with stored energy (stated exactly below). |
| R1-bargain | HOLDS | [PROVED] [COMPUTED] | The section 3 bargain is exactly the ledger's place-block with reflectivity rho_s = k_s·Phi_s / c. Conservation (rho_s ≤ 1) forces the largest gain value of the bargain to be ≤ c, so its threshold can never be crossed, and its trajectories stay bounded for all time (no extra assumption, any T ≥ 0). |
| R1-demo | HOLDS | [COMPUTED] | Same 66-place lattice: the bargain as written at 1.5× threshold grows at rate 0.5000 (predicted 0.5000), sum of intensities 33 → 2.4e14 by t = 60; the conserving version with the same or a 1000× larger asked boost settles at 10.45. |
| T3 | RESOLVED | [PROVED] | The conserving version of "payoff boosted by Phi_A × I" is: the patch returns rho_s·I_s, rho_s ≤ 1; the bargain's Phi_A plays the part of a reflectivity (set by structure), not of the interior's emitted power. A cooperative (super-additive) return survives as rho_s depending on I_s, e.g. R = Phi·I²/(1 + Phi·I), which equals the bargain's Phi·I² for small I and saturates at I. A return larger than the arrivals is allowed only if paid from the interior's store (stimulated release), and is then bounded by that store. R2 survives. |
| T4 | RESOLVED: special case, reconcilable | [PROVED] | The net flow into the interior at patch s is J_s = (1 − rho_s)·I_s − Phi_s. The pressure balance "I against Phi_A" is exactly the sign of J_s when rho_s = 0. For general rho the correct comparison is the taken-in part (1 − rho)·I against Phi; the threshold for "the outside pushes in" rises to I > Phi/(1 − rho), and at rho = 1 the outside never pushes in. With no interior dissipation, the three pressure states are exactly the three signs of the rate of change of the structure beneath the patch. |
| STRUCT | HOLDS UNDER STATED CONDITIONS | [INFERENCE] with [PROVED] parts | Minimally: one non-negative number per patch, measured in energy (the energy held as structure there), plus a rule rho = r(structure) with values in [0,1]; the interior's output through the patch must vanish when that number is zero. Monotone r is what R2 needs, not what well-definedness needs. |
| R2-check | HOLDS UNDER STATED CONDITIONS | [PROVED] [COMPUTED] | With r increasing and interior output growing with structure, a patch under steady arrivals I settles at a unique structure sigma*(I) that is globally attracting and increasing in I: more-lit patches end harder. |
| 3(d) | FAILS AS STATED, REPAIRED | [COMPUTED] [PROVED] | "Caught ∝ area / departure²" exceeds 1 for small departure (625 at d = 0.001 in the example), so it creates energy; the repaired version is the solid-angle fraction, which is ≤ 1/2 for a flat patch and ≤ 1 always. |

## Exact statements

### Objects (all agent-written; the words they name are the owner's)

- Places: a finite set X of fixed places outside the cone, each with energy held u_x ≥ 0. (The
  section 3 "intensity" is read here as the energy a place holds. If intensity is instead an
  amplitude with energy u², every statement below holds with E = Σu² in place of Σu.)
- Patches: a finite partition S of the cone surface into patches s, each with structure
  sigma_s ≥ 0 beneath it, measured as energy held as structure.
- Emission (what a place casts): e_x ≥ 0, with e_x = 0 when u_x = 0 (candidate: e_x = κ·u_x). Casting
  is debited from the place.
- Medium, inward: K(x,s) ≥ 0 is the fraction of x's cast that arrives at s. Medium budget:
  k_x := Σ_s K(x,s) ≤ 1. Arriving at s: I_s = Σ_x K(x,s)·e_x. Lost in the medium on the way:
  Σ_x (1 − k_x)·e_x ≥ 0. (Removal, S6a: K = footprint·exp(−γ d) with footprint summing to 1 gives
  k_x = exp(−γ d_x). Smearing, S6b, has k_x = 1 and only changes where on the strip it lands.)
- Surface (S2, general conserving form): R_s ≥ 0 sent back, A_s ≥ 0 taken in, R_s + A_s = I_s.
  Candidate form: R_s = rho_s·I_s, A_s = (1 − rho_s)·I_s, rho_s ∈ [0,1]; rho_s may depend on sigma_s,
  on I_s, on time, on anything.
- Interior output: Phi_s ≥ 0, the interior's own field leaving through patch s, with Phi_s = 0 when
  sigma_s = 0. (Two-sided reading: if Psi_s reaches the surface from beneath and a fraction τ_s
  passes out, Phi_s = τ_s Psi_s and the rest stays in the store; the general conserving surface is
  the column-stochastic split (out, in) = [[rho, τ],[1 − rho, 1 − τ]]·(I, Psi). The candidate is τ = 1.)
- Medium, outward: K̂(s,x) ≥ 0, Σ_x K̂(s,x) ≤ 1; place x receives back_x = Σ_s K̂(s,x)(R_s + Phi_s);
  the rest is lost in the medium.
- Supply P_x ≥ 0 from outside the system (S8's steady supply), dissipation D_x ≥ 0 at places and
  D_s ≥ 0 in the interior (each zero when its stock is zero), and optionally any redistribution
  among places or among patches whose sum is zero (diffusion, W4; lateral flow in the interior).
- Dynamics: du_x/dt = P_x − e_x + back_x − D_x (+ redistribution);
  dsigma_s/dt = A_s − Phi_s − D_s (+ redistribution).
- Total energy E = Σ_x u_x + Σ_s sigma_s.

### S2 (the surface rule as a whole-system ledger)
Statement. Along any solution, dE/dt = Σ_x P_x − [Σ_x (1 − k_x)e_x + Σ_s (1 − Σ_x K̂(s,x))(R_s + Phi_s)
+ Σ_x D_x + Σ_s D_s]. Every bracketed term is ≥ 0. Conditions: the medium budget (k_x ≤ 1,
Σ_x K̂ ≤ 1), casting debited, interior output debited from the store, and R_s + A_s = I_s.

### R1 (the ceiling), repaired
- R1a (closed). If P ≡ 0 and the solution stays non-negative, then 0 ≤ u_x(t) ≤ E(t) ≤ E(0) for all
  t ≥ 0. No extra assumption. Non-negativity holds whenever every outflow vanishes at a zero stock and
  the rates are locally Lipschitz (standard invariance of the non-negative orthant for such systems,
  [MEMORY]); the scripts check it at every step.
- R1b (supplied, finite horizon). If Σ_x P_x(t) ≤ P̄, then E(t) ≤ E(0) + P̄·t. No exponential growth is
  possible. No extra assumption.
- R1c (supplied, uniform in time). Extra assumption needed: a loss rate that grows with the stored
  energy, Loss ≥ δ·E for some δ > 0. Then E(t) ≤ max(E(0), P̄/δ) for all t. A sufficient form: e_x ≥ κ·u_x,
  Phi_s ≥ φ·sigma_s, and every crossing of the medium loses at least a fraction λ > 0 (k_x ≤ 1 − λ and
  Σ_x K̂(s,x) ≤ 1 − λ); then δ = λ·min(κ, φ). Under removal with places a positive cast length d_min
  from the surface (true on any lattice), λ = 1 − exp(−γ d_min) > 0. Without it the bound fails:
  an interior that neither radiates nor dissipates grows linearly without limit (B5).
- R1d (the intensities alone, uniform in time). If e_x = κ·u_x with κ > 0, the interior output is
  bounded, Σ_s Phi_s ≤ Φ̄, and the round-trip return fraction q := max_x Σ_s K(x,s)·rho_s·Σ_y K̂(s,y)
  is at most q̄ < 1 at all times, then Σ_x u_x(t) ≤ max(Σu(0), (P̄ + Φ̄)/(κ(1 − q̄))). (Under removal
  q̄ ≤ (1 − λ)² < 1 even if rho → 1.) This holds even when the structure itself grows without bound.
- R1e (the bargain). Section 3: F[u] = (c/2)Σu² − (1/2)Σ_s Phi_s I_s² + T Σ u ln u, I = Kᵀu,
  du/dt = −∇F = −c u + G u − T(ln u + 1), G = K diag(Phi) Kᵀ (places × places, symmetric, entries ≥ 0).
  (i) As written: if λ_max(G) > c, then for every T ≥ 0 there is y₁ such that every start with
  v·u(0) > y₁ (v the non-negative top eigenvector of G) has v·u(t) ≥ v·u(0)·exp((λ_max − c)t/2): unbounded.
  (ii) Exact correspondence: with c = κ, Phi of the interior's own output set to zero, return along the
  same strip K̂(s,x) = K(x,s)/k̃_s where k̃_s := Σ_y K(y,s), and T = 0, the bargain's flow is identical to
  the ledger's place equation with reflectivity rho_s = k̃_s·Phi_s / c.
  (iii) Conserving coefficients: if rho_s ≤ 1 for all s (i.e. Phi_s ≤ c / k̃_s), then λ_max(G) ≤ c·max_x k_x ≤ c,
  and every trajectory of the bargain stays bounded for all time, for every T ≥ 0. Equality
  λ_max = c needs a lossless medium and rho = 1 on every lit patch (computed: exactly 1.000000000000).

### T3 (conserving version of the boosted payoff)
Statement. The bargain's gain "Phi_A × I" conserves energy if and only if it is read as a return
rho_s·I_s with rho_s ≤ 1 (by R1e(ii), rho_s = k̃_s Phi_s / c). Any nonlinear conserving return has the form
R_s = rho_s(I_s, sigma_s, …)·I_s with 0 ≤ rho_s ≤ 1. The family R_s = Phi_s I_s² / (1 + Phi_s I_s) equals
the bargain's quadratic payoff to leading order for small I_s and is conserving at all I_s
(R_s/I_s = Phi_s I_s/(1 + Phi_s I_s) < 1). A return exceeding the arrivals, R_s + Phi_s > I_s, is
conserving only as release from the store, Phi_s = β(I_s, sigma_s) with Phi_s = 0 at sigma_s = 0; the
whole surge is then bounded by E(0) (R1a).

### T4 (pressure balance against the rho rule)
Statement. Net inward flow at s: J_s := A_s − Phi_s = (1 − rho_s) I_s − Phi_s. With D_s = 0 and no lateral
flow, dsigma_s/dt = J_s. Section 3's three states (I = Phi balanced; Phi > I interior leads; I > Phi
exterior pushes in) coincide with sign(J_s) if and only if rho_s = 0. For rho_s ∈ (0,1) the exact
correspondence is: balanced ⇔ I_s = Phi_s/(1 − rho_s); exterior pushes in ⇔ I_s > Phi_s/(1 − rho_s);
for rho_s = 1 the exterior never pushes in. The section 3 conservation line I + Phi_A = R + T is
consistent with S2 when R is read as everything leaving outward (reflected plus the interior's
transmitted field) and T as everything going in (A); it contradicts S2 when Phi_s > 0 and R, T are read
as reflected-only and taken-in-only.

### STRUCT (what "structure beneath a patch" must minimally be)
For the candidate rule to be well defined and conserving: (M1) a definite state sigma_s for every
patch at every time, including the bare state; (M2) a map r from that state into [0,1] (rho_s = r(sigma_s),
possibly also depending on I_s); (M3) an energy content ε(sigma_s) ≥ 0 so that "taken in is work that
changes the structure" is a ledger line: dε(sigma_s)/dt = A_s − Phi_s − D_s (+ lateral); minimal choice
sigma_s ∈ [0, ∞), ε(σ) = σ; (M4) Phi_s = 0 when ε(sigma_s) = 0; (M5) patches partition the surface (or
sigma is a density per unit surface area, the patch's store being area × density; a band at height h
has area proportional to (1 − h), which is where the narrow constitutive end enters). Not needed
for well-definedness but needed for R2: r non-decreasing. Not sufficient for R6 (a barrier needs at
least a second number per patch; out of scope here).

### R2 survives (single patch)
With rho = σ/(σ + σ_h), Phi = φ·σ (φ > 0), constant arrivals I > 0, D = 0: dσ/dt = σ_h I/(σ + σ_h) − φσ has
the unique root σ* = (−σ_h + sqrt(σ_h² + 4σ_h I/φ))/2, globally attracting on [0, ∞), increasing in I; so
rho* = σ*/(σ* + σ_h) increases with I.

## Proofs and computations

**P1 (S2 ledger identity).** Sum the place equations: Σ du_x/dt = ΣP − Σe + Σ_x back_x − ΣD_x. Now
Σ_x back_x = Σ_s (Σ_x K̂(s,x))(R_s + Phi_s) = Σ_s (R_s + Phi_s) − ℓ_out with ℓ_out = Σ_s (1 − Σ_x K̂(s,x))(R_s + Phi_s).
Sum the interior: Σ dsigma_s/dt = Σ A_s − Σ Phi_s − Σ D_s. Add: the Phi terms cancel; Σ(R_s + A_s) = Σ I_s =
Σ_x k_x e_x = Σ e − ℓ_in with ℓ_in = Σ(1 − k_x)e_x. So dE/dt = ΣP − ℓ_in − ℓ_out − ΣD_x − ΣD_s. Redistributions
add zero. Each loss term is ≥ 0 by the medium budget and D ≥ 0. ∎ Numerically the transfer-form
Euler scheme in `ledger.py` closes this ledger to ≤ 4.4e−10 over 40 000 steps (B1–B5, column "ledger residual").

**P2 (R1a, R1b).** From P1, dE/dt ≤ ΣP. With P ≡ 0, E is non-increasing; all stocks are ≥ 0, so
u_x ≤ E ≤ E(0). With ΣP ≤ P̄, integrate: E(t) ≤ E(0) + P̄t. ∎

**P3 (R1c).** Under the sufficient form, Loss ≥ ℓ_in + ℓ_out ≥ λΣe + λΣ(R + Phi) ≥ λκΣu + λφΣσ ≥ δE, δ = λ·min(κ, φ).
So dE/dt ≤ P̄ − δE, and by comparison E(t) ≤ P̄/δ + (E(0) − P̄/δ)e^{−δt} ≤ max(E(0), P̄/δ). ∎ Necessity of some
such assumption: in B5 the interior has φ = 0 and D = 0; E rises from 40.0 to 100.6 between t = 50 and
t = 400, still rising at slope 0.13 (and in a fully lossless arrangement E = E(0) + P̄t exactly).

**P4 (R1d).** Σ_x du_x/dt ≤ P̄ − κΣu + Σ_x back_x, and Σ_x back_x ≤ Σ_s (Σ_y K̂(s,y)) rho_s I_s + ΣPhi ≤
Σ_x κu_x Σ_s K(x,s) rho_s Σ_y K̂(s,y) + Φ̄ ≤ q̄κΣu + Φ̄. So d(Σu)/dt ≤ (P̄ + Φ̄) − κ(1 − q̄)Σu; compare as in P3. Under
removal, Σ_s K(x,s) ≤ 1 − λ and Σ_y K̂(s,y) ≤ 1 − λ, so q̄ ≤ (1 − λ)². ∎ In B5 the largest place intensity
stays at 2.02 while the structure grows.

**P5 (R1e(i), the bargain as written is unbounded above threshold).** G is symmetric with non-negative
entries, so (Perron–Frobenius, [MEMORY], standard) it has a top eigenvalue λ = λ_max(G) with an eigenvector
v ≥ 0, v ≠ 0; let V = Σv_x, y = v·u. Then dy/dt = −c y + vᵀG u − TΣv_x(ln u_x + 1) = (λ − c) y − TV − TΣv_x ln u_x.
By concavity of ln (Jensen with weights v_x/V), Σv_x ln u_x ≤ V ln(y/V). So dy/dt ≥ f(y) := (λ − c)y − TV(1 + ln(y/V)).
If λ > c, since ln grows slower than y there is y₁ with f(y) ≥ ((λ − c)/2)y for all y ≥ y₁; then y(0) > y₁ gives
y(t) ≥ y(0)e^{(λ−c)t/2}, and max_x u_x ≥ y/V → ∞. (Positivity: as u_x → 0 the term −T ln u_x → +∞, so u stays
positive for T > 0; for T = 0 the flow is linear with off-diagonal entries ≥ 0, which preserves u ≥ 0, and
y(t) = y(0)e^{(λ−c)t}.) Global existence: the right side grows at most linearly plus a logarithm. ∎

**P6 (R1e(ii), the correspondence).** Ledger place equation with P = 0, D = 0, Phi = 0, e = κu,
R_s = rho_s I_s, K̂(s,x) = K(x,s)/k̃_s: du_x/dt = −κu_x + Σ_s (K(x,s)/k̃_s) rho_s κ Σ_y K(y,s)u_y. The bargain at T = 0:
du_x/dt = −c u_x + Σ_s K(x,s) Phi_s Σ_y K(y,s) u_y. They coincide term by term iff c = κ and Phi_s = κ rho_s / k̃_s,
i.e. rho_s = k̃_s Phi_s / c. ∎ (Patches no place reaches, k̃_s = 0, contribute nothing to either.)

**P7 (R1e(iii), the threshold is out of reach under conservation).** If Phi_s ≤ c/k̃_s for all lit s, the
column sum of G at x is Σ_y Σ_s K(y,s)Phi_s K(x,s) = Σ_s K(x,s) Phi_s k̃_s ≤ c Σ_s K(x,s) = c k_x ≤ c. For a
non-negative matrix the spectral radius is at most its largest column sum, and for symmetric non-negative G
the spectral radius is λ_max; so λ_max(G) ≤ c and cI − G is positive semi-definite. Boundedness: for T > 0,
F is non-increasing along the gradient flow (dF/dt = −|∇F|²), and F(u) ≥ TΣu_x ln u_x; since u ln u ≥ −1/e,
each u_x ln u_x ≤ F(u(0))/T + (|X| − 1)/e, which bounds every u_x for all time. For T = 0,
d|u|²/dt = −2uᵀ(cI − G)u ≤ 0. ∎

**C1 (`ledger.py`, part A; output in `ledger_out.txt`).** N = 12 lattice, one direction, 66 places with
both arms on the cone, 12 patches (the top patch is lit by no place), γ = 1, c = 1, T = 0.05, u(0) = 0.5.
λ_max(G) at Phi = 1 is 3.55364, so the uniform threshold is Phi* = 0.2814. At 0.8·Phi*: sum u settles at
11.2154. At 1.5·Phi*: sum u = 3.3e3, 4.9e5, 7.2e7, 1.1e10, 1.6e12, 2.4e14 at t = 10…60; measured late growth rate
0.5000 against the predicted λ_max − c = 0.5000. Conserving coefficients (Phi_s capped at c/k̃_s) with asked
boosts of 1.5, 10 and 1000 × Phi*: λ_max(G) = 0.744, 0.747, 0.747 ≤ 1, largest column sum 0.920 (= max k_x,
as P7 says), sum u settles at 10.40–10.45. Edge case γ = 0 and rho = 1 everywhere: λ_max(G) = 1.000000000000.
A side observation: at 0.8·Phi* the implied rho reaches 1.23 on some patch and the bargain is still bounded,
so rho ≤ 1 everywhere is sufficient, not necessary, for the bargain's boundedness; the exact line is
λ_max(G) = c.

**C2 (`ledger.py`, part B).** Full ledger, γ = 1, κ = 1, rho = σ/(σ + 1), return along the same strip with the same
attenuation.
B1 closed, Phi = 0.2σ: E falls 46.84 → 0.226 by t = 40, never rising; residual ≤ 2.4e−13.
B2 closed, cooperative rho = [σ/(σ+1)]·[I/(I+0.05)]: E 46.84 → 0.278; residual ≤ 7.9e−14.
B3 closed, stimulated release Phi = min(5Iσ/(σ+0.01), 90σ), large store σ = 20 on every patch: E 280.8 → 20.03,
never above E(0) (the 20.0 left is the store of the top patch, which nothing lights, so nothing triggers it).
B4 supplied, P̄ = 2 on the farthest places, Phi = 0.2σ: E settles at 7.552, under the proven bound 125.07
(δ = 0.016; the bound is not tight).
B5 supplied, interior never radiates: E keeps rising (P3), max u stays 2.02 (P4).
B6 the surface conserves (rho = 0.99) but the medium delivers 1.5× what is cast: E 46.8 → 5.4e3 by t = 10.

**C3 (`ledger.py`, part C).** A flat disc of radius 0.05 seen face-on: area/(4πd²) = 0.0025, 0.0625, 0.25, 1.56,
6.25, 625 at d = 0.5, 0.1, 0.05, 0.02, 0.01, 0.001, against the exact solid-angle fraction
(1/2)(1 − d/√(d² + a²)) = 0.0025, 0.0528, 0.146, 0.314, 0.402, 0.490. Proof that the repair conserves: the
solid-angle fraction of any patch is the share of directions from the place that hit it, and shares of
disjoint direction sets sum to at most 1. ∎

**C4 (`hardening.py`, output `hardening_out.txt`).** σ_h = 1, φ = 0.2. Closed-form σ* and a simulated σ after
400 time units (from σ(0) = 50; the run from σ(0) = 0 is computed but only the last is printed) agree to
six decimals for I = 0.01…5; rho* = 0.046, 0.268, 0.537, 0.642, 0.730, 0.819, increasing in I. Proof of the
statement: g(σ) = σ_h I/(σ + σ_h) − φσ is strictly decreasing on [0, ∞) with g(0) = I > 0 and g → −∞, so it has one
root σ*, positive above it, negative below it, hence globally attracting for the scalar flow; σ* solves
φσ² + φσ_hσ − σ_h I = 0, the positive root, increasing in I. ∎

## Testable hypotheses

1. **Linear, not exponential, under supply.** Measured: total energy E(t) of a synthetic world (or total
   expression where a supply can be metered). Predicted: E(t) − E(0) ≤ ∫ supply; no self-sustained exponential
   growth. Refuted by: sustained growth at a rate that exceeds the metered supply. Synthetic test: yes
   (this package's scripts are one); on real records only where the supply can be measured, which is open.
2. **The bargain's runaway is a reflectivity above 1.** Measured: in a synthetic world fitted with the
   bargain, the implied rho_s = k̃_s Phi_s / c. Predicted: runaway occurs only when the spectral condition
   λ_max(G) > c holds, which requires some rho_s > 1. Refuted by: runaway with all rho_s ≤ 1. Synthetic: yes
   (and P7 says it cannot be refuted there; it is a check on any implementation).
3. **More-lit patches end harder.** Measured: steady rho_s against steady arrivals I_s per patch, in a
   synthetic ledger with r increasing and interior output growing with structure. Predicted: rho* increasing
   in I. Refuted by: a lit patch whose steady reflectivity falls as its arrivals rise. Synthetic: yes.
4. **The pressure state is the sign of structural change.** Measured: J_s = (1 − rho_s)I_s − Phi_s and the change
   in structure beneath s. Predicted: equal signs when interior dissipation and lateral flow are negligible;
   the outside pushes in only when I_s > Phi_s/(1 − rho_s), not when I_s > Phi_s. Refuted by: structure growing
   at a patch where (1 − rho)I < Phi with no lateral inflow. Synthetic: yes.
5. **A surge is paid from the store.** Measured: in an episode where the outward flow from a patch exceeds
   what arrives there, the drop in structure beneath it. Predicted: outward excess ≤ structure released
   (plus anything delivered laterally). Refuted by: an excess with no matching drop. Synthetic: yes.

## What rests on what

- S2 as a ledger rests on W20 ("whatever energy the cone doesn't reflect, it absorbs. and absorbed energy is
  work that then changes the interior structure", [OWNER]) and on booking the medium and the interior too; the
  latter is agent-written ([INFERENCE]); W20 speaks of the surface only.
- The candidate rho form is section 3c (the other assistant's, not the owner's). R2's direction (soft takes in,
  replete sends back) is W17, which the owner marked tentative.
- R1a–R1d rest on S2 plus the medium budget, debited casting and store-paid interior output. R1c's uniform bound
  rests additionally on a loss that grows with stored energy (under removal, on γ > 0 and a positive minimum
  cast length). Under smearing (S6b) alone there is no medium loss, so R1c needs dissipation elsewhere.
- R1e rests on section 3's bargain as quoted in the brief and on reading Phi_A as a reflectivity (T3).
- T4 rests on S2 and on section 3a/3b (the other assistant's).
- The cast geometry is used only to build the example kernel: cast length d = r + h − 1 matches the approved
  departure d = r − (1 − h) ([APPROVED] `theory/CURRENT-POSITION.md` line 61); the strip is S3 (brief).
- Feeds: R2 (survives, under r increasing), R6/R10 (stimulated release is the conserving home of a surge; a
  barrier is not modelled), T1 (not resolved here), S7 (the loop's threshold: P7 implies that under
  conservation the linear place-to-place loop cannot exceed gain 1 on its own; a pattern switching on would
  need supply or store-paid release; [INFERENCE] for S7's own setting, not checked against p-S7 work).

## Not done

- The places' own spreading (the bargain's T u ln u term) is not an energy transfer; I did not write a
  conserving replacement in the scripts. Any zero-sum redistribution among places (lattice diffusion) leaves
  every proof above unchanged, but no such run is saved.
- Places whose down arm would pass below the base were left out of the example lattice, not legislated.
- Non-negativity invariance (R1a) and Perron–Frobenius (P5) are cited from memory as standard, not proved here.
- Only one lattice size (N = 12) and one γ; no sweep. Smearing (S6b) was not combined with the ledger.
- No reading of sources; nothing here is checked against literature.
- T1, T5–T8, R6's barrier, and the narrow-end question (R3) are outside this package; STRUCT only notes where
  surface area would enter.
