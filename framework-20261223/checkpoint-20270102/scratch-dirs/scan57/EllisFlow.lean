import Mathlib
/-! # The four real words of one plane, read as the gradient of a flow. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 26, 2026; explanations
rewritten Dec 27. This is a comparison with physics: that the words are a flow, and that there is time, is supplied. Ellis's 1+3 split of a
flow: expansion t, shear (x, zz), rotation w. In the plane the gradient is a real 2 by 2 matrix, and the split is the split into the real
words I, X, Z and J = XZ (step 8). -/
open Matrix
namespace Flow
abbrev M2 := Matrix (Fin 2) (Fin 2) ℝ
def X : M2 := !![0, 1; 1, 0]
def Z : M2 := !![1, 0; 0, -1]
def J : M2 := !![0, -1; 1, 0]
/-- the words: X and Z square to +1, J squares to -1, and all three are other to each other -/
theorem words : X * X = 1 ∧ Z * Z = 1 ∧ J * J = -1 ∧ X * Z = J ∧ Z * X = -J ∧ X * J = -(J * X) ∧ Z * J = -(J * Z) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> ext i j <;> fin_cases i <;> fin_cases j <;> simp [X, Z, J, Matrix.mul_apply, Fin.sum_univ_two]
/-- the gradient of a flow with expansion t, shear (x, zz) and rotation w -/
noncomputable def flow (t x zz w : ℝ) : M2 := (1 / 2 : ℝ) • (t • (1 : M2) + x • X + zz • Z + w • J)
theorem flow_entries (t x zz w : ℝ) : flow t x zz w = !![(t + zz) / 2, (x - w) / 2; (x + w) / 2, (t - zz) / 2] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [flow, X, Z, J] <;> ring
/-- **1. Every plane flow is such a sum, in one way.** -/
theorem every_flow (a b c d : ℝ) : !![a, b; c, d] = flow (a + d) (b + c) (a - d) (c - b) := by
  rw [flow_entries]; ext i j; fin_cases i <;> fin_cases j <;> simp <;> ring
theorem trace_is_expansion (t x zz w : ℝ) : (flow t x zz w).trace = t := by
  rw [flow_entries, Matrix.trace_fin_two]; simp; ring
/-- **2. The signs of the squares are the signs of Raychaudhuri's equation.** For free matter the gradient obeys M' = -M². -/
theorem square (t x zz w : ℝ) :
    (flow t x zz w) * (flow t x zz w) = flow ((t ^ 2 + x ^ 2 + zz ^ 2 - w ^ 2) / 2) (t * x) (t * zz) (t * w) := by
  rw [flow_entries, flow_entries]
  ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two] <;> ring
theorem raychaudhuri_signs (t x zz w : ℝ) :
    -((flow t x zz w) * (flow t x zz w)).trace = -(t ^ 2) / 2 - (x ^ 2 + zz ^ 2) / 2 + w ^ 2 / 2 := by
  rw [square, trace_is_expansion]; ring
/-- **3. The cone of step 9 is the second invariant of the flow.** With no rotation 4 det = t² - x² - zz². -/
theorem cone (t x zz w : ℝ) : 4 * (flow t x zz w).det = t ^ 2 + w ^ 2 - x ^ 2 - zz ^ 2 := by
  rw [flow_entries, Matrix.det_fin_two]; simp; ring

/-! ## 4. When does free matter pile up? The map after time s is 1 + s·M; neighbouring paths meet when its determinant is 0. -/
theorem piles (t x zz w s : ℝ) :
    (1 + s • flow t x zz w).det = (1 + s * t / 2) ^ 2 - s ^ 2 * ((x ^ 2 + zz ^ 2 - w ^ 2) / 4) := by
  rw [flow_entries, Matrix.det_fin_two]; simp [Matrix.add_apply, Matrix.smul_apply]; ring
/-- **4a. If the words with square +1 outweigh J (the language's `sq > 0`: two real ends) the paths meet, before or after now.** -/
theorem two_ends_pile_up (t x zz w : ℝ) (h : 0 < x ^ 2 + zz ^ 2 - w ^ 2) : ∃ s : ℝ, (1 + s • flow t x zz w).det = 0 := by
  set r := Real.sqrt ((x ^ 2 + zz ^ 2 - w ^ 2) / 4) with hr
  have rpos : 0 < r := Real.sqrt_pos.2 (by linarith)
  have rr : r ^ 2 = (x ^ 2 + zz ^ 2 - w ^ 2) / 4 := Real.sq_sqrt (by linarith)
  have key : ∀ u e : ℝ, (t / 2 + e) * u = 1 → e ^ 2 = r ^ 2 → (1 + (-u) • flow t x zz w).det = 0 := by
    intro u e h1 h2
    rw [piles, ← rr]
    have : 1 + -u * t / 2 = e * u := by linear_combination -h1
    rw [this]; linear_combination u ^ 2 * h2
  by_cases e : t / 2 + r = 0
  · have e2 : t / 2 + -r ≠ 0 := by intro h2; linarith
    exact ⟨_, key _ (-r) (mul_inv_cancel₀ e2) (by ring)⟩
  · exact ⟨_, key _ r (mul_inv_cancel₀ e) rfl⟩
/-- **4b. With no expansion, two real ends pile up once before now and once after.** -/
theorem line_breaks_both_ways (x zz w : ℝ) (h : 0 < x ^ 2 + zz ^ 2 - w ^ 2) :
    ∃ s : ℝ, 0 < s ∧ (1 + s • flow 0 x zz w).det = 0 ∧ (1 + (-s) • flow 0 x zz w).det = 0 := by
  set r := Real.sqrt ((x ^ 2 + zz ^ 2 - w ^ 2) / 4) with hr
  have rpos : 0 < r := Real.sqrt_pos.2 (by linarith)
  have rr : r ^ 2 = (x ^ 2 + zz ^ 2 - w ^ 2) / 4 := Real.sq_sqrt (by linarith)
  refine ⟨1 / r, by positivity, ?_, ?_⟩ <;> rw [piles, ← rr] <;> field_simp
/-- **4c. If J outweighs them (no real ends) the paths never meet, before or after.** -/
theorem rotation_never_piles_up (t x zz w : ℝ) (h : x ^ 2 + zz ^ 2 - w ^ 2 < 0) (s : ℝ) : 0 < (1 + s • flow t x zz w).det := by
  rw [piles]
  by_cases hs : s = 0
  · subst hs; norm_num
  · have : 0 < s ^ 2 := by positivity
    nlinarith [sq_nonneg (1 + s * t / 2), mul_pos this (show (0:ℝ) < -((x ^ 2 + zz ^ 2 - w ^ 2) / 4) by linarith)]

/-! ## 5. Any number of dimensions: the part that the transpose keeps focuses, the part that it flips resists. -/
variable {n : Type} [Fintype n]
theorem kept_part_focuses (S : Matrix n n ℝ) (h : Sᵀ = S) : 0 ≤ (S * S).trace := by
  have : (S * S).trace = ∑ i, ∑ j, S i j ^ 2 := by
    simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    have := congrFun (congrFun h i) j; simp [Matrix.transpose_apply] at this; rw [this]; ring
  rw [this]; positivity
theorem flipped_part_resists (A : Matrix n n ℝ) (h : Aᵀ = -A) : (A * A).trace ≤ 0 := by
  have : (A * A).trace = -∑ i, ∑ j, A i j ^ 2 := by
    simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply, ← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    have := congrFun (congrFun h i) j; simp [Matrix.transpose_apply] at this; rw [this]; ring
  rw [this]; have : 0 ≤ ∑ i, ∑ j, A i j ^ 2 := by positivity
  linarith
theorem parts_do_not_mix (S A : Matrix n n ℝ) (hs : Sᵀ = S) (ha : Aᵀ = -A) : (S * A).trace = 0 := by
  have h1 : (S * A).trace = (S * A)ᵀ.trace := (Matrix.trace_transpose _).symm
  rw [Matrix.transpose_mul, hs, ha, Matrix.neg_mul, Matrix.trace_neg, Matrix.trace_mul_comm] at h1
  rw [Matrix.trace_mul_comm]; linarith
/-- the sign law for any flow: M = S + A -/
theorem sign_law (S A : Matrix n n ℝ) (hs : Sᵀ = S) (ha : Aᵀ = -A) :
    ((S + A) * (S + A)).trace = (S * S).trace + (A * A).trace := by
  rw [Matrix.add_mul, Matrix.mul_add, Matrix.mul_add, Matrix.trace_add, Matrix.trace_add, Matrix.trace_add,
    parts_do_not_mix S A hs ha, Matrix.trace_mul_comm A S, parts_do_not_mix S A hs ha]; ring

/-! ## 6. Back-reaction. Q is any quadratic law, B its polar form. Patches xᵢ of equal size. -/
variable {E : Type} [AddCommGroup E] [Module ℝ E]
/-- **6a. The law of the sum misses the sum of the laws by the comparison of the two patches.** -/
theorem gap_two (Q : QuadraticForm ℝ E) (x y : E) : Q (x + y) - (Q x + Q y) = QuadraticMap.polar Q x y := by
  simp [QuadraticMap.polar]; ring
/-- **6b. Mean of the law minus law of the mean = a quarter of the law on the difference of the two patches.** -/
theorem back_reaction_two (Q : QuadraticForm ℝ E) (x y : E) :
    (Q x + Q y) / 2 - Q ((1 / 2 : ℝ) • (x + y)) = Q (x - y) / 4 := by
  have h1 : Q (x + y) = Q x + Q y + QuadraticMap.polar Q x y := by simp [QuadraticMap.polar]
  have h2 : Q (x - y) = Q x + Q y - QuadraticMap.polar Q x y := by
    rw [sub_eq_add_neg]
    have : Q (x + -y) = Q x + Q (-y) + QuadraticMap.polar Q x (-y) := by simp [QuadraticMap.polar]
    rw [this, QuadraticMap.map_neg, QuadraticMap.polar_neg_right]; ring
  rw [QuadraticMap.map_smul, h1, h2]; simp; ring
/-- **6c. On the plane flow the law on the difference is step 9's cone.** -/
theorem back_reaction_is_the_cone (t x zz t' x' zz' : ℝ) :
    ((flow t x zz 0).det + (flow t' x' zz' 0).det) / 2 - (flow ((t + t') / 2) ((x + x') / 2) ((zz + zz') / 2) 0).det
      = ((t - t') ^ 2 - (x - x') ^ 2 - (zz - zz') ^ 2) / 16 := by
  have a := cone t x zz 0; have b := cone t' x' zz' 0
  have c := cone ((t + t') / 2) ((x + x') / 2) ((zz + zz') / 2) 0
  linear_combination a / 8 + b / 8 - c / 4
/-- so patches that differ along the cone have none, although they differ -/
theorem hidden_difference : ∃ t x zz t' x' zz' : ℝ, (t, x, zz) ≠ (t', x', zz') ∧
    ((flow t x zz 0).det + (flow t' x' zz' 0).det) / 2 = (flow ((t + t') / 2) ((x + x') / 2) ((zz + zz') / 2) 0).det := by
  refine ⟨1, 1, 0, 0, 0, 0, by simp, ?_⟩
  have := back_reaction_is_the_cone 1 1 0 0 0 0; norm_num at this ⊢; linarith
/-- **6d. Any number of patches: the back-reaction is the law on the differences of the patches, over all pairs.** -/
theorem back_reaction_all {ι : Type} [Fintype ι] (Q : QuadraticForm ℝ E) (x : ι → E) :
    (Fintype.card ι : ℝ) * ∑ i, Q (x i) - Q (∑ i, x i) = (∑ i, ∑ j, Q (x i - x j)) / 2 := by
  have h : ∀ a b : E, Q (a - b) = Q a + Q b - QuadraticMap.polarBilin Q a b := by
    intro a b
    rw [sub_eq_add_neg]
    have : Q (a + -b) = Q a + Q (-b) + QuadraticMap.polar Q a (-b) := by simp [QuadraticMap.polar]
    rw [this, QuadraticMap.map_neg, QuadraticMap.polar_neg_right, QuadraticMap.polarBilin_apply_apply]; ring
  have s : QuadraticMap.polarBilin Q (∑ i, x i) (∑ i, x i) = 2 * Q (∑ i, x i) := by
    rw [QuadraticMap.polarBilin_apply_apply, QuadraticMap.polar_self]; simp
  have d : QuadraticMap.polarBilin Q (∑ i, x i) (∑ i, x i) = ∑ i, ∑ j, QuadraticMap.polarBilin Q (x i) (x j) := by
    simp only [map_sum, LinearMap.sum_apply]; rw [Finset.sum_comm]
  have e : ∑ i, ∑ j, Q (x i - x j) = 2 * ((Fintype.card ι : ℝ) * ∑ i, Q (x i)) - ∑ i, ∑ j, QuadraticMap.polarBilin Q (x i) (x j) := by
    simp only [h, Finset.sum_sub_distrib, Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
    rw [← Finset.mul_sum]; ring
  rw [e, ← d, s]; ring

/-! ## 7. Which flows never pile up? -/
/-- **7a. A free plane flow never piles up, before or after, exactly when J outweighs X and Z, or ties them with no expansion.** -/
theorem lasts_iff (t x zz w : ℝ) :
    (∀ s : ℝ, (1 + s • flow t x zz w).det ≠ 0) ↔ (x ^ 2 + zz ^ 2 < w ^ 2 ∨ (x ^ 2 + zz ^ 2 = w ^ 2 ∧ t = 0)) := by
  constructor
  · intro h
    rcases lt_trichotomy (x ^ 2 + zz ^ 2) (w ^ 2) with a | a | a
    · exact Or.inl a
    · right; refine ⟨a, ?_⟩; by_contra ht
      apply h (-2 / t); rw [piles, a]; field_simp; ring
    · obtain ⟨s, hs⟩ := two_ends_pile_up t x zz w (by linarith); exact absurd hs (h s)
  · rintro (a | ⟨a, rfl⟩) s
    · exact (rotation_never_piles_up t x zz w (by linarith) s).ne'
    · rw [piles, a]; norm_num
/-- **7b. An expanding flow in which X and Z are at least as strong as J piled up in the past.** -/
theorem expanding_has_a_start (t x zz w : ℝ) (ht : 0 < t) (h : w ^ 2 ≤ x ^ 2 + zz ^ 2) :
    ∃ s : ℝ, s < 0 ∧ (1 + s • flow t x zz w).det = 0 := by
  set r := Real.sqrt ((x ^ 2 + zz ^ 2 - w ^ 2) / 4) with hr
  have r0 : 0 ≤ r := Real.sqrt_nonneg _
  have rr : r ^ 2 = (x ^ 2 + zz ^ 2 - w ^ 2) / 4 := Real.sq_sqrt (by linarith)
  have pos : 0 < t / 2 + r := by linarith
  refine ⟨-(t / 2 + r)⁻¹, by simpa using inv_pos.2 pos, ?_⟩
  have h1 : (t / 2 + r) * (t / 2 + r)⁻¹ = 1 := mul_inv_cancel₀ pos.ne'
  rw [piles, ← rr]
  have : 1 + -(t / 2 + r)⁻¹ * t / 2 = r * (t / 2 + r)⁻¹ := by linear_combination -h1
  rw [this]; ring

/-! ## 8. The word `line`. For ports p = (u₁, v₁) and q = (u₂, v₂) the dictionary gives el⟨p,q⟩ = (a, b, c) =
(-(u₁v₂+u₂v₁), 2u₁u₂, -2v₁v₂), the matrix ((a, b), (c, -a)), with sq = a² + bc. -/
def el (u₁ v₁ u₂ v₂ : ℝ) : M2 := !![-(u₁ * v₂ + u₂ * v₁), 2 * u₁ * u₂; -2 * v₁ * v₂, u₁ * v₂ + u₂ * v₁]
/-- **8a. A line is a flow with no expansion that shrinks along its first port and stretches along its second, at one rate.** -/
theorem line_is_two_ends (u₁ v₁ u₂ v₂ : ℝ) :
    (el u₁ v₁ u₂ v₂).mulVec ![u₁, v₁] = -(u₁ * v₂ - u₂ * v₁) • ![u₁, v₁] ∧
    (el u₁ v₁ u₂ v₂).mulVec ![u₂, v₂] = (u₁ * v₂ - u₂ * v₁) • ![u₂, v₂] ∧ (el u₁ v₁ u₂ v₂).trace = 0 ∧
    (-(u₁ * v₂ + u₂ * v₁)) ^ 2 + (2 * u₁ * u₂) * (-2 * v₁ * v₂) = (u₁ * v₂ - u₂ * v₁) ^ 2 := by
  refine ⟨?_, ?_, ?_, by ring⟩
  · ext i; fin_cases i <;> simp [el, Matrix.mulVec, dotProduct, Fin.sum_univ_two] <;> ring
  · ext i; fin_cases i <;> simp [el, Matrix.mulVec, dotProduct, Fin.sum_univ_two] <;> ring
  · rw [Matrix.trace_fin_two]; simp [el]; ring
/-- **8b. Every line piles up once before now and once after.** One port, p = q, is no line (sq = 0). -/
theorem every_line_breaks_both_ways (u₁ v₁ u₂ v₂ : ℝ) (h : u₁ * v₂ - u₂ * v₁ ≠ 0) :
    ∃ s : ℝ, s ≠ 0 ∧ (1 + s • el u₁ v₁ u₂ v₂).det = 0 ∧ (1 + (-s) • el u₁ v₁ u₂ v₂).det = 0 := by
  have d : ∀ s : ℝ, (1 + s • el u₁ v₁ u₂ v₂).det = 1 - s ^ 2 * (u₁ * v₂ - u₂ * v₁) ^ 2 := by
    intro s; rw [Matrix.det_fin_two]; simp [el, Matrix.add_apply, Matrix.smul_apply]; ring
  refine ⟨(u₁ * v₂ - u₂ * v₁)⁻¹, inv_ne_zero h, ?_, ?_⟩ <;> rw [d] <;> field_simp

/-! ## 9. The focusing step of the singularity theorems, any dimension, with gravity. -/
theorem trace_sq_le [Nonempty n] (S : Matrix n n ℝ) (h : Sᵀ = S) : S.trace ^ 2 / Fintype.card n ≤ (S * S).trace := by
  have e : (S * S).trace = ∑ i, ∑ j, S i j ^ 2 := by
    simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    have := congrFun (congrFun h i) j; simp [Matrix.transpose_apply] at this; rw [this]; ring
  have a : S.trace ^ 2 ≤ Fintype.card n * ∑ i, S i i ^ 2 := by
    have := sq_sum_le_card_mul_sum_sq (s := Finset.univ) (f := fun i => S i i)
    simpa [Matrix.trace, Matrix.diag] using this
  have b : ∑ i, S i i ^ 2 ≤ ∑ i, ∑ j, S i j ^ 2 :=
    Finset.sum_le_sum fun i _ => Finset.single_le_sum (f := fun j => S i j ^ 2) (fun j _ => sq_nonneg _) (Finset.mem_univ i)
  have c : (0 : ℝ) < Fintype.card n := by exact_mod_cast Fintype.card_pos
  rw [e, div_le_iff₀ c]; nlinarith
/-- **9. With no antisymmetric part and attractive gravity, an incoming flow cannot last longer than (dimension) / |expansion|.** `M s` is the
gradient after time s, symmetric (no rotation); `ρ s ≥ 0` is the pull of matter (the energy condition). -/
theorem uncharged_alone_ends [Nonempty n] (M : ℝ → Matrix n n ℝ) (ρ : ℝ → ℝ) (T : ℝ) (hT : 0 ≤ T)
    (mirror : ∀ s, (M s)ᵀ = M s) (pull : ∀ s, 0 ≤ ρ s)
    (law : ∀ s ∈ Set.Icc 0 T, HasDerivAt (fun s => (M s).trace) (-(M s * M s).trace - ρ s) s)
    (inward : (M 0).trace < 0) : T < Fintype.card n / -(M 0).trace := by
  set θ := fun s => (M s).trace with hθ
  set k := (Fintype.card n : ℝ) with hk
  have kpos : 0 < k := by rw [hk]; exact_mod_cast Fintype.card_pos
  have cont : ContinuousOn θ (Set.Icc 0 T) := fun s hs => (law s hs).continuousAt.continuousWithinAt
  have slope : ∀ s ∈ Set.Icc 0 T, -(M s * M s).trace - ρ s ≤ -(θ s ^ 2 / k) := by
    intro s hs; have := trace_sq_le (M s) (mirror s); have := pull s; simp only [hθ, hk] at *; linarith
  have anti : AntitoneOn θ (Set.Icc 0 T) := by
    apply antitoneOn_of_deriv_nonpos (convex_Icc 0 T) cont
    · intro s hs; rw [interior_Icc] at hs; exact (law s ⟨hs.1.le, hs.2.le⟩).differentiableAt.differentiableWithinAt
    · intro s hs; rw [interior_Icc] at hs
      have hs' : s ∈ Set.Icc 0 T := ⟨hs.1.le, hs.2.le⟩
      rw [(law s hs').deriv]; have := slope s hs'; have : 0 ≤ θ s ^ 2 / k := by positivity
      linarith [slope s hs']
  have neg : ∀ s ∈ Set.Icc 0 T, θ s < 0 := fun s hs => lt_of_le_of_lt (anti ⟨le_refl 0, hT⟩ hs hs.1) inward
  have up : MonotoneOn (fun s => (θ s)⁻¹ - s / k) (Set.Icc 0 T) := by
    have der : ∀ s ∈ Set.Icc 0 T, HasDerivAt (fun s => (θ s)⁻¹ - s / k) (-(-(M s * M s).trace - ρ s) / θ s ^ 2 - 1 / k) s := by
      intro s hs
      exact ((law s hs).inv (neg s hs).ne).sub ((hasDerivAt_id s).div_const k)
    apply monotoneOn_of_deriv_nonneg (convex_Icc 0 T)
    · exact fun s hs => (der s hs).continuousAt.continuousWithinAt
    · intro s hs; rw [interior_Icc] at hs; exact (der s ⟨hs.1.le, hs.2.le⟩).differentiableAt.differentiableWithinAt
    · intro s hs; rw [interior_Icc] at hs
      have hs' : s ∈ Set.Icc 0 T := ⟨hs.1.le, hs.2.le⟩
      rw [(der s hs').deriv]
      have p : 0 < θ s ^ 2 := by have h := neg s hs'; nlinarith
      have := slope s hs'
      have q : θ s ^ 2 / k ≤ -(-(M s * M s).trace - ρ s) := by linarith
      have : 1 / k ≤ -(-(M s * M s).trace - ρ s) / θ s ^ 2 := by
        rw [le_div_iff₀ p]; calc 1 / k * θ s ^ 2 = θ s ^ 2 / k := by ring
          _ ≤ _ := q
      linarith
  have fin := up ⟨le_refl 0, hT⟩ ⟨hT, le_refl T⟩ hT
  simp only [zero_div, sub_zero] at fin
  have nT : (θ T)⁻¹ < 0 := inv_lt_zero.2 (neg T ⟨hT, le_refl T⟩)
  have : T / k < -(θ 0)⁻¹ := by linarith
  have h2 : T < -(θ 0)⁻¹ * k := by rwa [div_lt_iff₀ kpos] at this
  calc T < -(θ 0)⁻¹ * k := h2
    _ = k / -θ 0 := by rw [div_eq_mul_inv, inv_neg]; ring

/-! ## 10. Any real form of the words. A word is a real matrix W that keeps lengths (WᵀW = 1). -/
section
variable [DecidableEq n]
/-- **10a.** A word that squares to +1 is kept by the transpose. -/
theorem square_one_is_kept (W : Matrix n n ℝ) (len : Wᵀ * W = 1) (sq : W * W = 1) : Wᵀ = W := by
  calc Wᵀ = Wᵀ * (W * W) := by rw [sq, Matrix.mul_one]
    _ = W := by rw [← Matrix.mul_assoc, len, Matrix.one_mul]
/-- **10b.** A word that squares to -1 is flipped by the transpose. -/
theorem square_minus_one_is_flipped (W : Matrix n n ℝ) (len : Wᵀ * W = 1) (sq : W * W = -1) : Wᵀ = -W := by
  have : Wᵀ * (W * W) = W := by rw [← Matrix.mul_assoc, len, Matrix.one_mul]
  rw [sq, Matrix.mul_neg, Matrix.mul_one] at this; exact neg_eq_iff_eq_neg.1 this
end
/-- **10c.** One charge plane with no preferred axis: all three words square to -1 (step 28). A flow t + v, with v made of them only, never piles
up exactly when v is not 0, or nothing moves. -/
theorem one_plane_lasts_iff (q : Quaternion ℝ) : (∀ s : ℝ, 1 + s • q ≠ 0) ↔ (q.im ≠ 0 ∨ q = 0) := by
  constructor
  · intro h; by_contra c; push_neg at c; obtain ⟨im, ne⟩ := c
    have re : q = (q.re : Quaternion ℝ) := by conv_lhs => rw [← Quaternion.re_add_im q, im, add_zero]
    have r0 : q.re ≠ 0 := by intro e; apply ne; rw [re, e]; simp
    apply h (-(q.re)⁻¹); rw [re, ← Quaternion.coe_smul, ← Quaternion.coe_one, ← Quaternion.coe_add]
    simp [r0]
  · rintro (im | rfl) s e
    · by_cases hs : s = 0
      · subst hs; simp at e
      · apply im
        have := congrArg Quaternion.im e
        simp at this
        rcases this with h | h
        · exact absurd h hs
        · exact h
    · simp at e
end Flow
#print axioms Flow.words
#print axioms Flow.every_flow
#print axioms Flow.square
#print axioms Flow.raychaudhuri_signs
#print axioms Flow.cone
#print axioms Flow.two_ends_pile_up
#print axioms Flow.rotation_never_piles_up
#print axioms Flow.sign_law
#print axioms Flow.kept_part_focuses
#print axioms Flow.flipped_part_resists
#print axioms Flow.back_reaction_two
#print axioms Flow.back_reaction_is_the_cone
#print axioms Flow.hidden_difference
#print axioms Flow.back_reaction_all
#print axioms Flow.lasts_iff
#print axioms Flow.expanding_has_a_start
#print axioms Flow.line_is_two_ends
#print axioms Flow.every_line_breaks_both_ways
#print axioms Flow.uncharged_alone_ends
#print axioms Flow.square_one_is_kept
#print axioms Flow.square_minus_one_is_flipped
#print axioms Flow.one_plane_lasts_iff
