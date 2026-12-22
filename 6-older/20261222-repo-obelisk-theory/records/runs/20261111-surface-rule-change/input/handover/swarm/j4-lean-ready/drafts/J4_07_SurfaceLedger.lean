/-
NOT COMPILED. Draft Lean text written by package j4-lean-ready (agent-written, 2026-11-11).
No `lake` or `lean` was run. Nothing here is adopted.

Layer 2. Imports: Mathlib only (finite types of places and patches; no repository geometry is
needed for the statements; the kernel `K` is where S3's strip and S6's medium would enter).

What it formalises (all confirmed, several with the checker's correction, which is the statement
used):
  p01 S2     the whole-system ledger identity, every loss term non-negative
  p01 S2-form any split R + A = I with R, A ≥ 0 is admissible (the ρ form is one case)
  p01 R1a,b  closed: E never rises; supplied: E(t) ≤ E(0) + P̄ t
  p01 R1c    CORRECTED by p01/verify: losses ≥ P̄ whenever E ≥ E₁ ⇒ E(t) ≤ max(E(0), E₁)
             (Loss ≥ δE is one sufficient form); R1d is the same comparison lemma
  p01 R1e(ii) the bargain's flow is the ledger's place flow with ρ_s = k̃_s Φ_s / c
  p01 R1e(iii) CORRECTED: given the medium budget k_x ≤ 1 and Φ_s k̃_s ≤ c, uᵀ G u ≤ c |u|²
             (so the bargain's threshold is out of reach); no spectral theory needed
  p01 T3     a cooperative conserving return R = Φ I²/(1 + Φ I) < I (a new super-linear model,
             NOT the bargain's small-I form; p01/verify)
  p01 T4     CORRECTED: J = (1-ρ) I - Φ; when Φ > 0, sign J agrees with sign (I - Φ) for every I
             iff ρ = 0 (the identification of "pressure balance" with sign J is INFERENCE)
  p01 R2     one patch: σ' = σ_h I/(σ+σ_h) - φσ has a unique root σ*, increasing in I
  p13 R2-c   CORRECTED (r continuous): s' = k(1 - r(s)) I - λ s with r non-decreasing has exactly
             one rest state; a second stable state needs k I sup(-r') > λ
  p05 N5,N7  CORRECTED: a density bound φ(d) per unit surface bounds every region, both kinds of
             work alike; the admissible departures for a return R on a band shrink toward A
             (an upper envelope, p05/verify)
  p07 P07-2, P07-3(c), P07-8, P07-10 (confound identity), H2 fold window 0 < ε < 1/27
             (proved by p07/verify)

Agent-added readings inherited: S2's split "sent back = ρ × arriving, taken in = (1-ρ) ×
arriving" (the other assistant's form 3c; the rule in words is the owner's W20, a statement in the
brief, recorded in an uncommitted ledger row since, p17/verify X5); booking the medium and the
interior on the same ledger (p01's addition); the bargain of section 3 (the other assistant's);
every build law (κ, λ, y(ρ), K1, H2) is an agent construction, none derived from the model.
-/
import Mathlib

namespace Obelisk.J4.SurfaceLedger

open Finset

noncomputable section

variable {X S : Type*} [Fintype X] [Fintype S]

/-! ## 1. The ledger (p01 S2) -/

/-- ADDED candidate encoding, adopts nothing. Places `X` (energy held `u`), patches `S` (energy held
as structure `σ`). `K x s`: share of x's cast arriving at s; `Kh s x`: share of what leaves s that
reaches x. `e`: cast; `R`, `A`: sent back, taken in; `Φ`: the interior's own output; `P`: supply;
`Dx`, `Ds`: dissipation. Hypothesis: S2 with the medium and the interior booked. Test: p01 H1
(linear, not exponential, growth under metered supply). -/
structure Ledger (X S : Type*) where
  K : X → S → ℝ
  Kh : S → X → ℝ
  e : X → ℝ
  R : S → ℝ
  A : S → ℝ
  Φ : S → ℝ
  P : X → ℝ
  Dx : X → ℝ
  Ds : S → ℝ

namespace Ledger

variable (L : Ledger X S)

def arriving (s : S) : ℝ := ∑ x, L.K x s * L.e x
def du (x : X) : ℝ := L.P x - L.e x + ∑ s, L.Kh s x * (L.R s + L.Φ s) - L.Dx x
def dσ (s : S) : ℝ := L.A s - L.Φ s - L.Ds s
def lossIn : ℝ := ∑ x, (1 - ∑ s, L.K x s) * L.e x
def lossOut : ℝ := ∑ s, (1 - ∑ x, L.Kh s x) * (L.R s + L.Φ s)

/-- **S2 as a whole-system ledger.** If at every patch sent back + taken in = arriving, then
`Σ du + Σ dσ = supply - (medium losses + dissipation)`. -/
theorem ledger (hsplit : ∀ s, L.R s + L.A s = L.arriving s) :
    ∑ x, L.du x + ∑ s, L.dσ s =
      ∑ x, L.P x - (L.lossIn + L.lossOut + ∑ x, L.Dx x + ∑ s, L.Ds s) := by
  -- expand; Σ_x Σ_s Kh s x (R+Φ) = Σ_s (Σ_x Kh) (R+Φ) (sum_comm); Σ_s (R + A) = Σ_s arriving
  -- = Σ_x (Σ_s K x s) e x (sum_comm); the Φ terms cancel; ring_nf / linarith.
  sorry

/-- Every loss term is non-negative under the medium budget. -/
theorem losses_nonneg (hK : ∀ x, ∑ s, L.K x s ≤ 1) (hKh : ∀ s, ∑ x, L.Kh s x ≤ 1)
    (he : ∀ x, 0 ≤ L.e x) (hRΦ : ∀ s, 0 ≤ L.R s + L.Φ s) (hDx : ∀ x, 0 ≤ L.Dx x)
    (hDs : ∀ s, 0 ≤ L.Ds s) :
    0 ≤ L.lossIn + L.lossOut + ∑ x, L.Dx x + ∑ s, L.Ds s := by
  -- sums of products of non-negative factors (sum_nonneg, mul_nonneg)
  sorry

end Ledger

/-! ## 2. Ceilings (p01 R1a-d), as comparison lemmas on the total -/

/-- **R1a/R1b.** If `E' ≤ P̄` on `[0, t]`, then `E t ≤ E 0 + P̄ t` (closed: P̄ = 0, E never rises). -/
theorem ceiling_linear (E E' : ℝ → ℝ) (P : ℝ) (hE : ∀ t, HasDerivAt E (E' t) t)
    (hle : ∀ t, E' t ≤ P) (t : ℝ) (ht : 0 ≤ t) : E t ≤ E 0 + P * t := by
  -- image_sub_le_mul_sub_of_deriv_le (or Convex.image_sub_le_mul_sub_of_deriv_le) on [0, t]
  sorry

/-- **R1c, corrected (p01/verify).** If `E' ≤ 0` whenever `E ≥ E₁`, then `E t ≤ max (E 0) E₁` for
all `t ≥ 0`. (Loss ≥ δE with supply ≤ P̄ is the case `E₁ = P̄/δ`; R1d is the same lemma applied
to `Σ u` with `E₁ = (P̄ + Φ̄)/(κ(1 - q̄))`.) -/
theorem ceiling_uniform (E E' : ℝ → ℝ) (E₁ : ℝ) (hE : ∀ t, HasDerivAt E (E' t) t)
    (hcap : ∀ t, E₁ ≤ E t → E' t ≤ 0) (t : ℝ) (ht : 0 ≤ t) : E t ≤ max (E 0) E₁ := by
  -- Suppose E t > M := max (E 0) E₁. Let s := sSup {τ ∈ [0,t] | E τ ≤ M}; on (s, t] E > M ≥ E₁,
  -- so E' ≤ 0 there and E t ≤ E s = M (continuity), contradiction. (Or: `image_le_of_liminf_slope_
  -- right_le_deriv_boundary` with the constant bound.)
  sorry

/-! ## 3. The section 3 bargain against the ledger (p01 R1e) -/

/-- The bargain's coupling matrix `G x y = Σ_s K x s Φ_s K y s`. -/
def bargainG (K : X → S → ℝ) (Φ : S → ℝ) (x y : X) : ℝ := ∑ s, K x s * Φ s * K y s

/-- **R1e(ii).** With `c = κ`, the return along the same strip `Kh s x = K x s / k̃ s`
(`k̃ s = Σ_y K y s`) and `ρ_s = k̃_s Φ_s / c`, the ledger's return to x equals the bargain's
coupling term. Patches no place reaches (`k̃ s = 0`) contribute zero to both. -/
theorem bargain_eq_ledger (K : X → S → ℝ) (hK : ∀ x s, 0 ≤ K x s) (Φ : S → ℝ) (c : ℝ) (hc : c ≠ 0)
    (u : X → ℝ) (x : X) :
    ∑ s, (if ∑ y, K y s = 0 then 0 else K x s / ∑ y, K y s) *
        (((∑ y, K y s) * Φ s / c) * ∑ y, K y s * (c * u y)) =
      ∑ y, bargainG K Φ x y * u y := by
  -- per s: if k̃ s = 0 then every K y s = 0 (non-negative summands) so both sides vanish;
  -- else (K x s / k̃) (k̃ Φ / c) (c Σ K y s u y) = K x s Φ Σ K y s u y. Then sum_comm.
  sorry

/-- **R1e(iii), corrected (p01/verify: uses the medium budget).** If `K ≥ 0`, `Φ ≥ 0`,
`Σ_s K x s ≤ 1` for every x and `Φ_s k̃_s ≤ c` (conserving coefficients, ρ_s ≤ 1), then the
bargain's coupling never beats the cost: `uᵀ G u ≤ c |u|²` for every u. So `c I - G` is positive
semi-definite and the bargain's runaway threshold `λ_max(G) > c` cannot be crossed. -/
theorem bargain_quadratic_le (K : X → S → ℝ) (hK : ∀ x s, 0 ≤ K x s) (Φ : S → ℝ)
    (hΦ : ∀ s, 0 ≤ Φ s) (c : ℝ) (hbud : ∀ x, ∑ s, K x s ≤ 1)
    (hcons : ∀ s, Φ s * ∑ y, K y s ≤ c) (u : X → ℝ) :
    ∑ x, ∑ y, u x * bargainG K Φ x y * u y ≤ c * ∑ x, u x ^ 2 := by
  -- column sums: Σ_y G x y = Σ_s K x s Φ_s k̃_s ≤ c Σ_s K x s ≤ c (needs c ≥ 0: from hcons with
  -- non-negative left side, or add it).  u_x G_xy u_y ≤ G_xy (u_x² + u_y²)/2 (AM-GM, G ≥ 0);
  -- sum and use symmetry of G: Σ_x u_x² Σ_y G_xy ≤ c Σ u_x².
  sorry

/-! ## 4. Patch-level statements -/

/-- **T3.** A cooperative return that conserves: `R = Φ I² / (1 + Φ I)` is below the arrivals. -/
theorem coop_return_lt (Φ I : ℝ) (hΦ : 0 ≤ Φ) (hI : 0 < I) : Φ * I ^ 2 / (1 + Φ * I) < I := by
  -- Φ I² < I (1 + Φ I) ⟺ 0 < I
  sorry

/-- **T4, corrected.** With `Φ > 0` and `ρ ∈ [0, 1]`, the net inward flow `J = (1-ρ) I - Φ` has the
sign of `I - Φ` for every `I ≥ 0` iff `ρ = 0`. -/
theorem pressure_sign_iff (ρ Φ : ℝ) (hΦ : 0 < Φ) (hρ0 : 0 ≤ ρ) (hρ1 : ρ ≤ 1) :
    (∀ I : ℝ, 0 ≤ I → (0 < (1 - ρ) * I - Φ ↔ 0 < I - Φ)) ↔ ρ = 0 := by
  -- (←) trivial. (→) if ρ > 0 take I = 2Φ when ρ = 1, else I = Φ (1 + ρ/2)/(1 - ρ/2)... any I
  -- with Φ < I ≤ Φ/(1-ρ): then I - Φ > 0 but (1-ρ)I - Φ ≤ 0.
  sorry

/-- **R2 (one patch, p01).** `g σ = σ_h I/(σ + σ_h) - φ σ` is strictly decreasing on `[0, ∞)`,
positive at 0, and has the single root `σ* = (-σ_h + sqrt(σ_h² + 4 σ_h I/φ))/2`. -/
theorem patch_root (σh φ I : ℝ) (hσ : 0 < σh) (hφ : 0 < φ) (hI : 0 < I) :
    let σs := (-σh + Real.sqrt (σh ^ 2 + 4 * σh * I / φ)) / 2
    0 < σs ∧ σh * I / (σs + σh) - φ * σs = 0 ∧
      ∀ σ, 0 ≤ σ → σh * I / (σ + σh) - φ * σ = 0 → σ = σs := by
  -- σ* is the positive root of φσ² + φσ_hσ - σ_h I = 0; uniqueness from strict monotonicity.
  sorry

/-- ... and `σ*` (hence `ρ* = σ*/(σ* + σ_h)`) is strictly increasing in `I`: more-lit patches end
harder. -/
theorem patch_root_mono (σh φ : ℝ) (hσ : 0 < σh) (hφ : 0 < φ) :
    StrictMonoOn (fun I => (-σh + Real.sqrt (σh ^ 2 + 4 * σh * I / φ)) / 2) (Set.Ioi 0) := by
  -- Real.sqrt_lt_sqrt
  sorry

/-- **p13 R2-c (H), corrected (r continuous).** With `r` continuous, non-decreasing, values in
`[0,1]`, `k, λ > 0`, `I ≥ 0`, the rest states of `s' = k(1 - r s) I - λ s` on `[0, ∞)` are exactly
one point (so no hysteresis under hardening). -/
theorem hardening_unique_rest (r : ℝ → ℝ) (hr : Continuous r) (hmono : Monotone r)
    (h01 : ∀ s, 0 ≤ r s ∧ r s ≤ 1) (k lam I : ℝ) (hk : 0 < k) (hl : 0 < lam) (hI : 0 ≤ I) :
    ∃! s, 0 ≤ s ∧ k * (1 - r s) * I - lam * s = 0 := by
  -- f(s) strictly decreasing (−λ s term), f 0 ≥ 0, f s ≤ k I - λ s → -∞; IVT on [0, kI/λ].
  sorry

/-- **p13 R2-c (S), necessary condition.** If `k I (-r') ≤ λ` everywhere then `f` is non-increasing,
so two stable rest states separated by an unstable one are impossible. -/
theorem softening_needs (r r' : ℝ → ℝ) (hr : ∀ s, HasDerivAt r (r' s) s) (k lam I : ℝ)
    (hle : ∀ s, k * I * (-r' s) ≤ lam) :
    Antitone (fun s => k * (1 - r s) * I - lam * s) := by
  -- derivative -k I r' s - λ ≤ 0; antitone_of_deriv_nonpos
  sorry

/-! ## 5. The narrow end, as a measure statement (p05 N5, N7; corrected by p05/verify) -/

open MeasureTheory

/-- A density bound per unit surface bounds every region; both kinds of work (sent back with
density ρ ≤ 1, taken in with 1 - ρ) are bounded alike. -/
theorem arrival_le {Ω : Type*} [MeasurableSpace Ω] (ν μ : Measure Ω) (c : ENNReal)
    (hμ : μ ≤ c • ν) (ρ : Ω → ENNReal) (hρ : Measurable ρ) (hρ1 : ∀ ω, ρ ω ≤ 1) (T : Set Ω) :
    μ T ≤ c * ν T ∧ (μ.withDensity ρ) T ≤ c * ν T := by
  -- first: Measure.le_iff' / Measure.smul_apply; second: withDensity_apply_le with ρ ≤ 1,
  -- withDensity ρ ≤ μ, then the first.
  sorry

/-- **W18a in envelope form (corrected).** If a return `R > 0` on a band at height `h` needs
`R ≤ φ(d) e κ (1 - h)` (band area ∝ 1 - h) with `φ ≥ 0` non-increasing, then the set of admissible
departures at height `h'` ≥ `h` is contained in that at `h`: the upper envelope shrinks toward A.
(It says nothing about the actual iso-return departure of a given medium, p05/verify.) -/
theorem admissible_shrinks (φ : ℝ → ℝ) (hφ : ∀ d, 0 ≤ φ d) (R e κ h h' : ℝ) (he : 0 ≤ e)
    (hκ : 0 ≤ κ) (hh : h ≤ h') :
    {d | R ≤ φ d * e * κ * (1 - h')} ⊆ {d | R ≤ φ d * e * κ * (1 - h)} := by
  -- 1 - h' ≤ 1 - h and the other factors are non-negative
  sorry

/-! ## 6. Soft and hard (p07), with p07/verify's corrections -/

/-- **P07-2/P07-8 bookkeeping.** Under `ρ' = κ (1 - ρ) I` with `I = R/ρ` (fixed return `R`), the
surplus emission `I - R` equals the work taken in `(1 - ρ) I`, and `∫ ρ/(1-ρ) dρ = G(ρ₁) - G(ρ₀)`
with `G x = -log(1 - x) - x`. -/
theorem surplus_eq_taken_in (R ρ : ℝ) (hρ : ρ ≠ 0) : R / ρ - R = (1 - ρ) * (R / ρ) := by
  field_simp; ring

theorem constant_return_time (ρ₀ ρ₁ : ℝ) (h0 : 0 ≤ ρ₀) (h01 : ρ₀ ≤ ρ₁) (h1 : ρ₁ < 1) :
    ∫ x in ρ₀..ρ₁, x / (1 - x) = (-Real.log (1 - ρ₁) - ρ₁) - (-Real.log (1 - ρ₀) - ρ₀) := by
  -- x/(1-x) = 1/(1-x) - 1; integral_comp_sub_left / integral_inv; or FTC with the derivative of G
  sorry

/-- **P07-3(c).** `ρ' = κ (1-ρ) I - λ ρ` has the explicit solution
`ρ t = ρ* + (ρ₀ - ρ*) e^{-(κI+λ) t}`, `ρ* = κI/(κI+λ)`. -/
theorem m1_solution (κ I lam ρ₀ : ℝ) (hpos : 0 < κ * I + lam) (t : ℝ) :
    let ρs := κ * I / (κ * I + lam)
    HasDerivAt (fun t => ρs + (ρ₀ - ρs) * Real.exp (-(κ * I + lam) * t))
      (κ * (1 - (ρs + (ρ₀ - ρs) * Real.exp (-(κ * I + lam) * t))) * I -
        lam * (ρs + (ρ₀ - ρs) * Real.exp (-(κ * I + lam) * t))) t := by
  -- HasDerivAt.const_add, .const_mul, Real.hasDerivAt_exp.comp; ring with ρs's definition
  sorry

/-- **P07-10 (strengthened by p07/verify).** Plain saturation with an outside that emits more as
its return grows, `(1-ρ)(I₀ + βρ)`, is literally the self-reinforcing law K1 with `κI ↦ β`,
`ε = I₀/β`: no record of ρ(t) alone can tell them apart. -/
theorem confound_K1 (ρ I₀ β : ℝ) (hβ : β ≠ 0) : (1 - ρ) * (I₀ + β * ρ) = β * (1 - ρ) * (I₀ / β + ρ) := by
  field_simp; ring

/-- **H2 fold window (proved by p07/verify).** The rest states of
`ρ' = κ(ε + ρ²)(1-ρ) I - λρ` fold where `2r³ - r² + ε = 0`; this has two roots in `(0, 1)` iff
`0 < ε < 1/27`: the two-state window exists exactly then, whatever κ and λ. -/
theorem fold_window (ε : ℝ) :
    (∃ r₁ r₂ : ℝ, 0 < r₁ ∧ r₁ < r₂ ∧ r₂ < 1 ∧ 2 * r₁ ^ 3 - r₁ ^ 2 + ε = 0 ∧
      2 * r₂ ^ 3 - r₂ ^ 2 + ε = 0) ↔ (0 < ε ∧ ε < 1 / 27) := by
  -- g r = 2r³ - r²: g 0 = 0, strictly decreasing on [0, 1/3] to -1/27, strictly increasing on
  -- [1/3, 1] to 1; g = -ε has one root in each piece iff -1/27 < -ε < 0 (IVT both ways).
  sorry

end

end Obelisk.J4.SurfaceLedger
