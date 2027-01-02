/-
NOT COMPILED. Draft Lean text written by package j4-lean-ready (agent-written, 2026-11-11).
No `lake` or `lean` was run. Nothing here is adopted.

Layer 1. Imports: `Obelisk.WedgeLorentz` (for `depthA`, `sep`, `OutBelow`, `sep_sq_of_le`) and
`Obelisk.RightAngleLaw` (for `downPt`, `acrossPt`). It uses `Interior.fromA` only as the
coordinate change `p ↦ (p.1, 1 - p.2)`; it does NOT use `Interior.pair`, `WeekFacts.lpair` or
`WedgeLorentz.lform_eq_neg_lpair`, which rest on the angle test removed by W-091.

What it formalises (p03-wave-energy S5.1 b-e, S5.3, W12.1, W12.2, W12.4, W12.6, confirmed by
p03/verify; p17 P-S5 confirmed by p17/verify):
  the form `mink k = E² - ‖P‖²` on vectors from A;
  two null contributions: `mink (k₁ + k₂) = 2 E₁ E₂ (1 - ⟪n₁, n₂⟫)`;
  many: a double sum, non-negative, and positive iff two contributions with positive weight point
  in different directions;
  super-additivity of `sqrt mink` on future causal vectors (reverse Cauchy-Schwarz);
  equal-`mink` transfers are not time-like;
  one place: its vector is space-like; its two landings are null with depths `r` and `D`, whose
  difference is the arm length and whose squares differ by `sep²`;
  a sum of two landings lies in the drawn (cut) cone iff the depths add to at most 1;
  every interior vector is a sum of two null contributions of equal weight;
  balanced totals lie on the axis; one-direction totals are null; antipodal totals give `4 E_a E_b`.

NOT drafted (statable, needs a Lorentz-boost group that no existing module supplies): S5.1(a)
rest frames and W12.3 (equivalence classes = level sets of `mink`; corrected by p03/verify: a
total is equivalent to a point of A's cut interior iff 0 < mink ≤ 1).

Agent-added readings inherited, and a COLLISION to keep visible: `depthA` and `sep` are kept "as
quantities only: no meaning and no constraint" (ledger `dec-20261110-measures-from-a-kept-no-
meaning`). S5's identification of depth with energy and distance-across with momentum is a reading
with six free choices (p03 S5.2), and it attaches meaning to exactly those measures (p17 S5:
"collides with ledger line 202"). So every name here is neutral (`mink`, `contrib`), and nothing
here may be read as "energy", "rest energy" or "light" without the owner's word.
-/
import Obelisk.WedgeLorentz
import Obelisk.RightAngleLaw

namespace Obelisk.J4.EnergyReading

open Obelisk Obelisk.Interior Obelisk.WedgeLorentz Obelisk.RightAngleLaw

noncomputable section

/-- ADDED, adopts nothing. The form `E² - ‖P‖²` on `(P, E)` (A at the origin; E along depth). -/
def mink (k : Plane × ℝ) : ℝ := k.2 ^ 2 - ‖k.1‖ ^ 2

/-- ADDED, adopts nothing. A contribution of weight `E` in unit direction `n`: `(E n, E)`. -/
def contrib (E : ℝ) (n : Plane) : Plane × ℝ := (E • n, E)

theorem mink_contrib (E : ℝ) {n : Plane} (hn : ‖n‖ = 1) : mink (contrib E n) = 0 := by
  -- ‖E • n‖ = |E|; |E|^2 = E^2
  sorry

/-- **S5.1(b).** Two contributions. -/
theorem mink_two (E₁ E₂ : ℝ) {n₁ n₂ : Plane} (h₁ : ‖n₁‖ = 1) (h₂ : ‖n₂‖ = 1) :
    mink (contrib E₁ n₁ + contrib E₂ n₂) = 2 * E₁ * E₂ * (1 - inner ℝ n₁ n₂) := by
  -- norm_add_sq_real, norm_smul, inner_smul_left/right, ‖n‖ = 1; ring
  sorry

/-- **S5.1(c).** Finitely many: `mink (Σ contrib) = Σ_i Σ_j E_i E_j (1 - ⟪n_i, n_j⟫)` (the
diagonal terms vanish). -/
theorem mink_sum {ι : Type*} (s : Finset ι) (E : ι → ℝ) (n : ι → Plane) (hn : ∀ i, ‖n i‖ = 1) :
    mink (∑ i ∈ s, contrib (E i) (n i)) =
      ∑ i ∈ s, ∑ j ∈ s, E i * E j * (1 - inner ℝ (n i) (n j)) := by
  -- (Σ E)^2 = Σ_i Σ_j E_i E_j (sum_mul_sum); ‖Σ E n‖^2 = Σ_i Σ_j E_i E_j ⟪n_i, n_j⟫
  -- (real_inner_self_eq_norm_sq, sum_inner, inner_sum); subtract.
  sorry

/-- The total of non-negative contributions is future causal: `mink ≥ 0`, and it is strictly
inside iff two contributions with positive weight point in different directions. -/
theorem mink_sum_nonneg {ι : Type*} (s : Finset ι) (E : ι → ℝ) (hE : ∀ i, 0 ≤ E i) (n : ι → Plane)
    (hn : ∀ i, ‖n i‖ = 1) : 0 ≤ mink (∑ i ∈ s, contrib (E i) (n i)) := by
  -- each term ≥ 0: ⟪n_i, n_j⟫ ≤ ‖n_i‖ ‖n_j‖ = 1 (real_inner_le_norm)
  sorry

theorem mink_sum_pos_iff {ι : Type*} (s : Finset ι) (E : ι → ℝ) (hE : ∀ i, 0 ≤ E i)
    (n : ι → Plane) (hn : ∀ i, ‖n i‖ = 1) :
    0 < mink (∑ i ∈ s, contrib (E i) (n i)) ↔
      ∃ i ∈ s, ∃ j ∈ s, 0 < E i ∧ 0 < E j ∧ n i ≠ n j := by
  -- sum of non-negative terms is positive iff one term is; for unit vectors
  -- ⟪n_i, n_j⟫ = 1 ↔ n_i = n_j (inner_eq_one_iff_of_norm_one).
  sorry

/-- **S5.1(d) core (reverse Cauchy-Schwarz).** For future causal `k₁, k₂` (`‖P‖ ≤ E`):
`E₁ E₂ - ⟪P₁, P₂⟫ ≥ sqrt(mink k₁) sqrt(mink k₂)`. -/
theorem reverse_cs (k₁ k₂ : Plane × ℝ) (h₁ : ‖k₁.1‖ ≤ k₁.2) (h₂ : ‖k₂.1‖ ≤ k₂.2) :
    Real.sqrt (mink k₁) * Real.sqrt (mink k₂) ≤ k₁.2 * k₂.2 - inner ℝ k₁.1 k₂.1 := by
  -- ⟪P₁,P₂⟫ ≤ ‖P₁‖‖P₂‖ =: a b. Show sqrt(E₁²-a²) sqrt(E₂²-b²) ≤ E₁E₂ - ab: both sides ≥ 0 and
  -- (E₁E₂ - ab)² - (E₁²-a²)(E₂²-b²) = (E₁ b - E₂ a)² ≥ 0 (Real.sqrt_le_sqrt, Real.sqrt_mul_self).
  sorry

/-- **S5.1(d).** Super-additivity: `sqrt(mink (k₁ + k₂)) ≥ sqrt(mink k₁) + sqrt(mink k₂)`. -/
theorem superadditive (k₁ k₂ : Plane × ℝ) (h₁ : ‖k₁.1‖ ≤ k₁.2) (h₂ : ‖k₂.1‖ ≤ k₂.2) :
    Real.sqrt (mink k₁) + Real.sqrt (mink k₂) ≤ Real.sqrt (mink (k₁ + k₂)) := by
  -- mink(k₁+k₂) = mink k₁ + mink k₂ + 2 (E₁E₂ - ⟪P₁,P₂⟫) ≥ (√m₁ + √m₂)² by reverse_cs;
  -- Real.le_sqrt.
  sorry

/-- **S5.1(e).** Two future causal vectors with the same `mink = M²` differ by a vector that is
not time-like. -/
theorem equal_mink_transfer (k₁ k₃ : Plane × ℝ) (h₁ : ‖k₁.1‖ ≤ k₁.2) (h₃ : ‖k₃.1‖ ≤ k₃.2)
    (heq : mink k₁ = mink k₃) : mink (k₁ - k₃) ≤ 0 := by
  -- mink(k₁ - k₃) = 2 M² - 2 (E₁E₃ - ⟪P₁,P₃⟫) ≤ 2M² - 2 √M² √M² = 0 by reverse_cs.
  sorry

/-! ## One place (S5.3) on the repository's own objects -/

/-- A place strictly outside and not above A is space-like: `mink (fromA p) < 0`. -/
theorem place_spacelike {p : Point} (hp : OutBelow p) : mink (fromA p) < 0 := by
  -- mink (fromA p) = (1 - p.2)^2 - ‖p.1‖^2 = depthA p ^ 2 - ‖p.1‖^2 < 0 since 0 ≤ D < ρ
  sorry

/-- Its two landings have depths `‖x‖` (down) and `D` (across); the difference is the arm length
and the difference of squares is `sep²` (R13 again, now as `E_dn² - E_ac²`). -/
theorem landing_depths (p : Point) :
    depthA (downPt p) = ‖p.1‖ ∧ depthA (acrossPt p) = depthA p := by
  -- unfold depthA downPt acrossPt; ring
  sorry

theorem landing_depths_sq {p : Point} (h0 : 0 ≤ depthA p) (h : depthA p ≤ ‖p.1‖) :
    depthA (downPt p) ^ 2 - depthA (acrossPt p) ^ 2 = sep p ^ 2 := by
  -- landing_depths and sep_sq_of_le h0 h
  sorry

/-- Both landings are null vectors from A (for `‖x‖ > 0`), and their sum is null too: one place,
one direction, no interior (W12.5, W12.6). -/
theorem landings_null {p : Point} (hr : 0 < ‖p.1‖) (h0 : 0 ≤ depthA p) :
    mink (fromA (downPt p)) = 0 ∧ mink (fromA (acrossPt p)) = 0 ∧
      mink (fromA (downPt p) + fromA (acrossPt p)) = 0 := by
  -- fromA (downPt p) = (p.1, ‖p.1‖); fromA (acrossPt p) = (((1-p.2)/‖p.1‖) • p.1, 1 - p.2);
  -- both are non-negative multiples of (p.1/‖p.1‖, 1): parallel null vectors add to a null vector.
  sorry

/-- **p17 P-S5.** A sum of two surface landings, read back as a point (`(P, 1 - E)`), lies in the
drawn cone iff the depths add to at most 1 (when E's are non-negative). -/
theorem sum_in_cone_iff (E₁ E₂ : ℝ) (h₁ : 0 ≤ E₁) (h₂ : 0 ≤ E₂) {n₁ n₂ : Plane}
    (hn₁ : ‖n₁‖ = 1) (hn₂ : ‖n₂‖ = 1) :
    (((contrib E₁ n₁ + contrib E₂ n₂).1, 1 - (contrib E₁ n₁ + contrib E₂ n₂).2) : Point) ∈ cone ↔
      E₁ + E₂ ≤ 1 := by
  -- cone = {0 ≤ z ≤ 1, ‖x‖ ≤ 1 - z}; here z = 1 - (E₁+E₂), ‖x‖ ≤ E₁ + E₂ by the triangle
  -- inequality, so membership reduces to 0 ≤ 1 - (E₁ + E₂).
  sorry

/-! ## W12 in the agent's formulation -/

/-- **W12.2.** Every vector `(P, E)` with `‖P‖ < E` is the sum of two contributions of weight
`E/2`. Directions: `P/E ± sqrt(1 - ‖P‖²/E²) w` with `w` a unit vector orthogonal to `P` (any unit
vector if `P = 0`); the rotation `w = !₂[-(u 1), u 0]` of `WedgeLorentz.exists_unit_rot`. -/
theorem interior_two_contribs (P : Plane) (E : ℝ) (h : ‖P‖ < E) :
    ∃ n₁ n₂ : Plane, ‖n₁‖ = 1 ∧ ‖n₂‖ = 1 ∧ contrib (E / 2) n₁ + contrib (E / 2) n₂ = (P, E) := by
  sorry

/-- **W12.4.** A balanced total (`Σ E_i n_i = 0`) lies on the axis and `mink = (Σ E_i)²`. -/
theorem balanced_on_axis {ι : Type*} (s : Finset ι) (E : ι → ℝ) (n : ι → Plane)
    (hbal : ∑ i ∈ s, E i • n i = 0) :
    (∑ i ∈ s, contrib (E i) (n i)).1 = 0 ∧
      mink (∑ i ∈ s, contrib (E i) (n i)) = (∑ i ∈ s, E i) ^ 2 := by
  -- Prod.fst_sum, Prod.snd_sum
  sorry

/-- **W12.6.** One direction: `mink = 0`. Antipodal pair: `mink = 4 E_a E_b`. -/
theorem one_direction (E₁ E₂ : ℝ) {n : Plane} (hn : ‖n‖ = 1) :
    mink (contrib E₁ n + contrib E₂ n) = 0 := by
  -- mink_two with ⟪n,n⟫ = 1
  sorry

theorem antipodal (Ea Eb : ℝ) {n : Plane} (hn : ‖n‖ = 1) :
    mink (contrib Ea n + contrib Eb (-n)) = 4 * Ea * Eb := by
  -- mink_two with ⟪n,-n⟫ = -1
  sorry

end

end Obelisk.J4.EnergyReading
