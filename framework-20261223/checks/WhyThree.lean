import Mathlib.LinearAlgebra.FiniteDimensional
import Mathlib.LinearAlgebra.Matrix.DotProduct
import Mathlib.LinearAlgebra.Matrix.Symmetric
import Mathlib.Tactic
/-! # Why three directions. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 506)
Each place has the same n points, and the law is the same at each place. A step in one direction takes the points of a place to those of the next by a table B, and back by minus B turned over.
1. `differences_only`  what is the same at every place is left alone by a step just if B is its own mirror, Bᵀ = B.
2. `four_points`  three steps, each two other, each done twice straight (B B = 1): a place has at least four points.
3. `six_points`   four such steps need six points at least. So in a place of four points there are at most three.
4. `three_fit`    three steps do fit in four points, and two things more, J and K, that stay in the place, are other to all three steps and to each other.
5. `own_i`        then J K squares to -1, is silent to all three steps, and is other to J and to K.
6. `closes`       two of the three steps, one after the other, are the third one times this i, up to a sign. -/
open Finset Matrix
namespace WhyThree
variable {n : Type*} [Fintype n] [DecidableEq n]
omit [DecidableEq n] in
theorem differences_only [DecidableEq n] (B : Matrix n n ℝ) : (∀ u : n → ℝ, B *ᵥ u - Bᵀ *ᵥ u = 0) ↔ Bᵀ = B := by
  constructor
  · intro h; ext i j
    have := congrFun (h (Pi.single j 1)) i
    simp only [Pi.sub_apply, mulVec_single_one, Pi.zero_apply, transpose_apply] at this
    simp only [transpose_apply]; linarith
  · intro h u; rw [h, sub_self]
omit [DecidableEq n] in
/-- things of one size, each two square to each other: not more than there are points -/
theorem count {ι : Type*} [Fintype ι] [DecidableEq ι] (f : ι → n → ℝ) {c : ℝ} (hc : c ≠ 0) (h : ∀ i j, f i ⬝ᵥ f j = if i = j then c else 0) : Fintype.card ι ≤ Fintype.card n := by
  have li : LinearIndependent ℝ f := Fintype.linearIndependent_iff.2 fun g hg i => by
    have a : (∑ j, g j • f j) ⬝ᵥ f i = ∑ j, g j * (f j ⬝ᵥ f i) := by
      simp only [dotProduct, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Finset.sum_mul, Finset.mul_sum]
      rw [Finset.sum_comm]; exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => mul_assoc _ _ _
    rw [hg, zero_dotProduct] at a
    simpa [h, hc] using a.symm
  simpa using li.fintype_card_le_finrank
omit [DecidableEq n] in
theorem move {B : Matrix n n ℝ} (s : Bᵀ = B) (x y : n → ℝ) : (B *ᵥ x) ⬝ᵥ y = x ⬝ᵥ B *ᵥ y := by
  rw [dotProduct_mulVec, ← mulVec_transpose, s]
/-- there is something that the first step leaves as it is -/
theorem stays [Nonempty n] {B C : Matrix n n ℝ} (b : B * B = 1) (c : C * C = 1) (o : B * C + C * B = 0) : ∃ v : n → ℝ, v ≠ 0 ∧ B *ᵥ v = v := by
  by_contra h
  push_neg at h
  have z : ∀ w : n → ℝ, w + B *ᵥ w = 0 := fun w => by
    by_contra hw
    exact h _ hw (by rw [mulVec_add, mulVec_mulVec, b, one_mulVec, add_comm])
  have e : B = -1 := by
    ext i j
    have := congrFun (z (Pi.single j 1)) i
    simp only [Pi.add_apply, mulVec_single_one, Pi.zero_apply, transpose_apply] at this
    rw [neg_apply, one_apply]; simp only [Pi.single_apply] at this; linarith
  rw [e, neg_one_mul, mul_neg_one, ← neg_add, neg_eq_zero, ← two_smul ℝ C] at o
  have c0 : C = 0 := (smul_eq_zero.1 o).resolve_left two_ne_zero
  rw [c0, zero_mul] at c
  obtain ⟨i⟩ := ‹Nonempty n›
  have := congrFun (congrFun c i) i
  simp at this
omit [DecidableEq n] in
theorem other_sides {B : Matrix n n ℝ} (s : Bᵀ = B) {x y : n → ℝ} (hx : B *ᵥ x = x) (hy : B *ᵥ y = -y) : x ⬝ᵥ y = 0 := by
  have := move s x y
  rw [hx, hy, dotProduct_neg] at this; linarith
omit [DecidableEq n] in
theorem two_steps {B C : Matrix n n ℝ} (s : Bᵀ = B) (t : Cᵀ = C) (o : B * C + C * B = 0) (v : n → ℝ) : (B *ᵥ v) ⬝ᵥ (C *ᵥ v) = 0 := by
  have a := move s v (C *ᵥ v); have b := move t v (B *ᵥ v)
  rw [mulVec_mulVec] at a b
  have c : v ⬝ᵥ (B * C) *ᵥ v + v ⬝ᵥ (C * B) *ᵥ v = 0 := by rw [← dotProduct_add, ← add_mulVec, o, zero_mulVec, dotProduct_zero]
  have d := dotProduct_comm (B *ᵥ v) (C *ᵥ v)
  linarith
theorem size {B : Matrix n n ℝ} (s : Bᵀ = B) (b : B * B = 1) (x y : n → ℝ) : (B *ᵥ x) ⬝ᵥ (B *ᵥ y) = x ⬝ᵥ y := by
  rw [move s, mulVec_mulVec, b, one_mulVec]
omit [DecidableEq n] in
theorem goes_over {B C : Matrix n n ℝ} (o : B * C + C * B = 0) (x : n → ℝ) : B *ᵥ C *ᵥ x = -(C *ᵥ B *ᵥ x) := by
  rw [mulVec_mulVec, mulVec_mulVec, ← neg_mulVec, ← eq_neg_of_add_eq_zero_left o]
theorem four_points [Nonempty n] (B : Fin 3 → Matrix n n ℝ) (s : ∀ i, (B i)ᵀ = B i) (b : ∀ i, B i * B i = 1) (o : ∀ i j, i ≠ j → B i * B j + B j * B i = 0) : 4 ≤ Fintype.card n := by
  obtain ⟨v, v0, hv⟩ := stays (b 0) (b 1) (o 0 1 (by decide))
  have c : v ⬝ᵥ v ≠ 0 := fun h => v0 (dotProduct_self_eq_zero.1 h)
  have m1 : B 0 *ᵥ B 1 *ᵥ v = -(B 1 *ᵥ v) := by rw [goes_over (o 0 1 (by decide)), hv]
  have m2 : B 0 *ᵥ B 2 *ᵥ v = -(B 2 *ᵥ v) := by rw [goes_over (o 0 2 (by decide)), hv]
  have p3 : B 0 *ᵥ B 1 *ᵥ B 2 *ᵥ v = B 1 *ᵥ B 2 *ᵥ v := by rw [goes_over (o 0 1 (by decide)), m2, mulVec_neg, neg_neg]
  have a := count (ι := Fin 4) ![v, B 1 *ᵥ B 2 *ᵥ v, B 1 *ᵥ v, B 2 *ᵥ v] c fun i j => by
    have h12 := two_steps (s 1) (s 2) (o 1 2 (by decide)) v
    have h01 : v ⬝ᵥ B 1 *ᵥ B 2 *ᵥ v = 0 := by rw [← move (s 1), h12]
    have h02 := other_sides (s 0) hv m1; have h03 := other_sides (s 0) hv m2
    have h32 := other_sides (s 0) p3 m1; have h33 := other_sides (s 0) p3 m2
    have n1 := size (s 1) (b 1) v v; have n2 := size (s 2) (b 2) v v
    have n3 := size (s 1) (b 1) (B 2 *ᵥ v) (B 2 *ᵥ v)
    fin_cases i <;> fin_cases j <;> simp [-mulVec_mulVec, h12, h01, h02, h03, h32, h33, n1, n2, n3, dotProduct_comm (B 1 *ᵥ v) v, dotProduct_comm (B 2 *ᵥ v) v, dotProduct_comm (B 2 *ᵥ v) (B 1 *ᵥ v), dotProduct_comm (B 1 *ᵥ B 2 *ᵥ v) v, dotProduct_comm (B 1 *ᵥ v) (B 1 *ᵥ B 2 *ᵥ v), dotProduct_comm (B 2 *ᵥ v) (B 1 *ᵥ B 2 *ᵥ v)]
  simpa using a
theorem six_points [Nonempty n] (B : Fin 4 → Matrix n n ℝ) (s : ∀ i, (B i)ᵀ = B i) (b : ∀ i, B i * B i = 1) (o : ∀ i j, i ≠ j → B i * B j + B j * B i = 0) : 6 ≤ Fintype.card n := by
  obtain ⟨v, v0, hv⟩ := stays (b 0) (b 1) (o 0 1 (by decide))
  have c : v ⬝ᵥ v ≠ 0 := fun h => v0 (dotProduct_self_eq_zero.1 h)
  have m : ∀ i, 0 ≠ i → B 0 *ᵥ B i *ᵥ v = -(B i *ᵥ v) := fun i hi => by rw [goes_over (o 0 i hi), hv]
  have p : ∀ i, 0 ≠ i → B 0 *ᵥ B 1 *ᵥ B i *ᵥ v = B 1 *ᵥ B i *ᵥ v := fun i hi => by rw [goes_over (o 0 1 (by decide)), m i hi, mulVec_neg, neg_neg]
  let e : Fin 3 → Fin 4 := ![1, 2, 3]
  have e0 : ∀ i, 0 ≠ e i := by decide
  have ei : ∀ i j, i ≠ j → e i ≠ e j := by decide
  -- on the one side B₁ of each of the three, on the other side the three themselves
  have a := count (ι := Fin 3 ⊕ Fin 3) (Sum.elim (fun i => B 1 *ᵥ B (e i) *ᵥ v) fun i => B (e i) *ᵥ v) c fun i j => by
    have w : ∀ i j : Fin 3, (B (e i) *ᵥ v) ⬝ᵥ (B (e j) *ᵥ v) = if i = j then v ⬝ᵥ v else 0 := fun i j => by
      by_cases h : i = j
      · subst h; simp [size (s (e i)) (b (e i))]
      · simp [h, two_steps (s (e i)) (s (e j)) (o _ _ (ei i j h)) v]
    rcases i with i | i <;> rcases j with j | j
    · simp only [Sum.elim_inl, size (s 1) (b 1), w, Sum.inl.injEq]
    · simp [-mulVec_mulVec, other_sides (s 0) (p (e i) (e0 i)) (m (e j) (e0 j))]
    · simp only [Sum.elim_inl, Sum.elim_inr]; rw [dotProduct_comm]; simp [-mulVec_mulVec, other_sides (s 0) (p (e j) (e0 j)) (m (e i) (e0 i))]
    · simp only [Sum.elim_inr, w, Sum.inr.injEq]
  simpa using a
/-- three steps, and then J and K -/
def five : Fin 5 → Matrix (Fin 4) (Fin 4) ℤ := ![!![0, 0, 1, 0; 0, 0, 0, 1; 1, 0, 0, 0; 0, 1, 0, 0], !![0, 1, 0, 0; 1, 0, 0, 0; 0, 0, 0, -1; 0, 0, -1, 0], !![1, 0, 0, 0; 0, -1, 0, 0; 0, 0, -1, 0; 0, 0, 0, 1], !![0, 0, 1, 0; 0, 0, 0, 1; -1, 0, 0, 0; 0, -1, 0, 0], !![0, 1, 0, 0; -1, 0, 0, 0; 0, 0, 0, -1; 0, 0, 1, 0]]
theorem three_fit : (∀ i j, i ≠ j → five i * five j + five j * five i = 0) ∧ (∀ i, i.val < 3 → (five i)ᵀ = five i ∧ five i * five i = 1) ∧ ∀ i, 3 ≤ i.val → (five i)ᵀ = -five i ∧ five i * five i = -1 := by decide
theorem closes : five 0 * five 1 = five 3 * five 4 * five 2 ∧ five 1 * five 2 = five 3 * five 4 * five 0 ∧ five 2 * five 0 = five 3 * five 4 * five 1 ∨ five 0 * five 1 = -(five 3 * five 4 * five 2) ∧ five 1 * five 2 = -(five 3 * five 4 * five 0) ∧ five 2 * five 0 = -(five 3 * five 4 * five 1) := by decide
theorem own_i {R : Type*} [Ring R] (J K : R) (j : J * J = -1) (k : K * K = -1) (o : J * K + K * J = 0) :
    (J * K) * (J * K) = -1 ∧ (∀ B, B * J + J * B = 0 → B * K + K * B = 0 → B * (J * K) = (J * K) * B) ∧ (J * K) * J + J * (J * K) = 0 ∧ (J * K) * K + K * (J * K) = 0 := by
  have kj : K * J = -(J * K) := eq_neg_of_add_eq_zero_right o
  refine ⟨?_, fun B hJ hK => ?_, ?_, ?_⟩
  · rw [mul_assoc, ← mul_assoc K, kj, neg_mul, mul_neg, mul_assoc, k, ← mul_assoc, j]; simp
  · have a : B * J = -(J * B) := eq_neg_of_add_eq_zero_left hJ
    have c : B * K = -(K * B) := eq_neg_of_add_eq_zero_left hK
    rw [← mul_assoc, a, neg_mul, mul_assoc, c, mul_neg, neg_neg, mul_assoc]
  · rw [mul_assoc, kj, mul_neg, neg_add_cancel]
  · rw [← mul_assoc K, kj, neg_mul, add_neg_cancel]
end WhyThree
#print axioms WhyThree.differences_only
#print axioms WhyThree.four_points
#print axioms WhyThree.six_points
#print axioms WhyThree.three_fit
#print axioms WhyThree.own_i
#print axioms WhyThree.closes
