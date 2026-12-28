import Complement
/-! # What an endless tower can and cannot do -/
open Filter Topology
namespace GhostParity

/-- the response of a tower of states with masses squared `s i` and strengths `r i`, at momentum squared `Q` -/
noncomputable def response {ι : Type*} (r s : ι → ℝ) (Q : ℝ) : ℝ := ∑' i, r i / (s i + Q)

/-- **An endless positive tower falls no faster than any one of its members.** -/
theorem tower_above_each_member {ι : Type*} {r s : ι → ℝ} (hr : ∀ i, 0 ≤ r i) (hs : ∀ i, 0 ≤ s i) {Q : ℝ} (hQ : 0 < Q)
    (hsum : Summable fun i => r i / (s i + Q)) (j : ι) : r j / (s j + Q) ≤ response r s Q :=
  hsum.le_tsum j fun i _ => div_nonneg (hr i) (by have := hs i; linarith)

/-- **So endlessness alone does not tame anything.** If the response of a tower falls faster than `1/Q`, and one
member has positive strength, then some member has negative strength. The tower may be infinite. -/
theorem endless_tower_fast_fall_needs_ghost {ι : Type*} {r s : ι → ℝ} (hs : ∀ i, 0 ≤ s i)
    (hsum : ∀ Q, 0 < Q → Summable fun i => r i / (s i + Q))
    (hfall : Tendsto (fun Q : ℝ => Q * response r s Q) atTop (𝓝 0)) {j : ι} (hj : 0 < r j) : ∃ i, r i < 0 := by
  by_contra hcon
  push Not at hcon
  have lim : Tendsto (fun Q : ℝ => Q * (r j / (s j + Q))) atTop (𝓝 (r j)) := by
    have h2 : Tendsto (fun Q : ℝ => r j * (1 - s j * (s j + Q)⁻¹)) atTop (𝓝 (r j * (1 - s j * 0))) :=
      tendsto_const_nhds.mul (tendsto_const_nhds.sub (tendsto_const_nhds.mul
        (tendsto_inv_atTop_zero.comp (tendsto_atTop_add_const_left _ (s j) tendsto_id))))
    rw [mul_zero, sub_zero, mul_one] at h2
    refine h2.congr' ?_
    filter_upwards [eventually_gt_atTop 0] with Q hQ
    have : s j + Q ≠ 0 := by have := hs j; linarith
    field_simp; ring
  have hle : r j ≤ 0 := le_of_tendsto_of_tendsto lim hfall (by
    filter_upwards [eventually_gt_atTop 0] with Q hQ
    exact mul_le_mul_of_nonneg_left (tower_above_each_member hcon hs hQ (hsum Q hQ) j) hQ.le)
  linarith

/-- **The members must change sign with angle.** `R i T` is the strength of member `i` at sideways momentum `T`.
If at some `T` every member is still nonnegative and one is positive, the tower does not fall fast at that `T`. -/
theorem no_sign_change_no_taming {ι : Type*} {R : ι → ℝ → ℝ} {s : ι → ℝ} {T : ℝ} (hs : ∀ i, 0 ≤ s i)
    (hsum : ∀ Q, 0 < Q → Summable fun i => R i T / (s i + Q)) (hR : ∀ i, 0 ≤ R i T) {j : ι} (hj : 0 < R j T) :
    ¬ Tendsto (fun Q : ℝ => Q * response (fun i => R i T) s Q) atTop (𝓝 0) := by
  intro h
  obtain ⟨i, hi⟩ := endless_tower_fast_fall_needs_ghost hs hsum h hj
  exact absurd (hR i) (not_le.2 hi)

/-- Level 3 of the open superstring in `D` dimensions: spin 2 plus a spin-0 part of sign `10 - D`. -/
theorem level_three_split {D x : ℝ} (hD : D ≠ 1) :
    9 * x ^ 2 - 1 = 9 * (x ^ 2 - 1 / (D - 1)) + (10 - D) / (D - 1) := by
  have : D - 1 ≠ 0 := sub_ne_zero.2 hD
  field_simp; ring
theorem level_three_positive_iff {D : ℝ} (hD : 1 < D) : 0 ≤ (10 - D) / (D - 1) ↔ D ≤ 10 := by
  have h := sub_pos.2 hD
  constructor
  · intro h0
    by_contra hc
    push Not at hc
    exact absurd h0 (not_le.2 (div_neg_of_neg_of_pos (by linarith) h))
  · intro h0; exact div_nonneg (by linarith) h.le

/-! ## The balance

When a tower tames gravity, the pull of gravity `g/T` at sideways momentum `T` equals the sum of the members,
`Σ wᵢ Pᵢ(T)`, with strengths `wᵢ ≥ 0` and angle factors `Pᵢ`, `Pᵢ(0) = 1`. If the spins have a limit and the masses
stay above zero, then all the angle factors stay between a fixed `c > 0` and `1` for small `T`. -/

/-- **Spins must grow without limit.** With angle factors bounded like that, the balance is impossible. -/
theorem limited_spin_cannot_balance {ι : Type*} {w : ι → ℝ} {P : ι → ℝ → ℝ} {g c T₀ : ℝ} (hw : ∀ i, 0 ≤ w i)
    (hg : 0 < g) (hc : 0 < c) (hT : 0 < T₀) (hP : ∀ i T, 0 < T → T ≤ T₀ → c ≤ P i T ∧ P i T ≤ 1)
    (bal : ∀ T, 0 < T → T ≤ T₀ → HasSum (fun i => w i * P i T) (g / T)) : False := by
  have hs : Summable w := by
    refine Summable.of_nonneg_of_le hw (fun i => ?_) ((bal T₀ hT le_rfl).summable.mul_left c⁻¹)
    have h1 := (hP i T₀ hT le_rfl).1
    have : w i * c ≤ w i * P i T₀ := mul_le_mul_of_nonneg_left h1 (hw i)
    calc w i = c⁻¹ * (w i * c) := by field_simp
      _ ≤ c⁻¹ * (w i * P i T₀) := mul_le_mul_of_nonneg_left this (inv_pos.2 hc).le
  have key : ∀ T, 0 < T → T ≤ T₀ → g / T ≤ ∑' i, w i := fun T h0 h1 =>
    hasSum_le (fun i => by simpa using mul_le_mul_of_nonneg_left (hP i T h0 h1).2 (hw i)) (bal T h0 h1) hs.hasSum
  set W := ∑' i, w i with hW
  have hWpos : 0 < W := lt_of_lt_of_le (div_pos hg hT) (key T₀ hT le_rfl)
  set T := min T₀ (g / (2 * W)) with hTdef
  have h0 : 0 < T := lt_min hT (by positivity)
  have h1 := key T h0 (min_le_left _ _)
  have h2 : T ≤ g / (2 * W) := min_le_right _ _
  have h3 : T * (2 * W) ≤ g := (le_div_iff₀ (by positivity)).1 h2
  have h4 : g ≤ W * T := (div_le_iff₀ h0).1 h1
  nlinarith [mul_pos h0 hWpos]

/-- A finite tower cannot balance gravity either. -/
theorem finite_tower_cannot_balance {ι : Type*} [Fintype ι] {w : ι → ℝ} {P : ι → ℝ → ℝ} {g T₀ : ℝ} (hw : ∀ i, 0 ≤ w i)
    (hg : 0 < g) (hT : 0 < T₀) (hP : ∀ i T, 0 < T → T ≤ T₀ → P i T ≤ 1)
    (bal : ∀ T, 0 < T → T ≤ T₀ → ∑ i, w i * P i T = g / T) : False := by
  set W := ∑ i, w i + 1 with hW
  have hWpos : 0 < W := by have := Finset.sum_nonneg fun i (_ : i ∈ Finset.univ) => hw i; linarith
  set T := min T₀ (g / (2 * W)) with hTdef
  have h0 : 0 < T := lt_min hT (by positivity)
  have hl := min_le_left T₀ (g / (2 * W))
  have h1 : g / T ≤ W := by
    rw [← bal T h0 hl]
    have : ∑ i, w i * P i T ≤ ∑ i, w i := Finset.sum_le_sum fun i _ => by
      simpa using mul_le_mul_of_nonneg_left (hP i T h0 hl) (hw i)
    linarith
  have h3 : T * (2 * W) ≤ g := (le_div_iff₀ (by positivity)).1 (min_le_right _ _)
  have h4 : g ≤ W * T := (div_le_iff₀ h0).1 h1
  nlinarith [mul_pos h0 hWpos]

/-- **Repulsion cannot be balanced** at any `T` where no member has changed sign. -/
theorem balance_needs_attraction {ι : Type*} {R : ι → ℝ} {g T : ℝ} (hT : 0 < T) (hR : ∀ i, 0 ≤ R i)
    (bal : HasSum R (g / T)) : 0 ≤ g := by
  have : 0 ≤ g / T := bal.tsum_eq ▸ tsum_nonneg hR
  by_contra hc
  push Not at hc
  exact absurd this (not_le.2 (div_neg_of_neg_of_pos hc hT))
end GhostParity
#print axioms GhostParity.endless_tower_fast_fall_needs_ghost
#print axioms GhostParity.no_sign_change_no_taming
#print axioms GhostParity.limited_spin_cannot_balance
#print axioms GhostParity.balance_needs_attraction
#print axioms GhostParity.finite_tower_cannot_balance
