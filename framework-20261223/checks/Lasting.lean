import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FiniteDimensional
import Mathlib.LinearAlgebra.Matrix.DotProduct
import Mathlib.Tactic
/-! # What lasts while all act. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 498)
1. `no_made_thing_lasts`  a round is a sum of words that are told apart, each with a number. A made thing x passes each word or turns it over. Then x is the same after the round just if it passes each word that has a number other than 0. Each start thing is such a word. So what lasts is silent to all, and no thing that can be met.
2. `turned`, `lasts_iff`  in a net of links with table A the round takes a sum of points v to w with (1 - A) w = (1 + A) v (step 490). It lasts, w = v, just if A v = 0: what the links bring from its points to each other point goes out.
3. `how_many_rest`  let the points have two colours, and let no link join two points of the first. Then the sums of points of the first colour that last, and that leave out the points of a set T, are at least as many as the first colour has points more than the second and T together. For any links and any signs.
4. `at_a_hole`  take the point o out of a net whose table A has an inverse B. Then the column of B at o is a sum that lasts in what is left. The sum of its squares is the entry at o of the inverse of A Aᵀ. By `Steps.pythagoras` A Aᵀ is the law of a walk that goes two links at a time, so that entry is how often such a walk is at its start, over 2 d.
5. `together`  what is made of things that last, lasts. -/
open Finset Matrix Module
namespace Lasting
theorem no_made_thing_lasts {ι R : Type*} [Fintype ι] [Ring R] [Algebra ℚ R] (v : ι → R) (apart : LinearIndependent ℚ v) (c s : ι → ℚ) (x y : R) (xy : x * y = 1)
    (turns : ∀ i, x * v i = s i • (v i * x)) : x * (∑ i, c i • v i) = (∑ i, c i • v i) * x ↔ ∀ i, c i ≠ 0 → s i = 1 := by
  have e : x * (∑ i, c i • v i) - (∑ i, c i • v i) * x = (∑ i, (c i * (s i - 1)) • v i) * x := by
    rw [mul_sum, sum_mul, sum_mul, ← sum_sub_distrib]
    refine sum_congr rfl fun i _ => ?_
    rw [mul_smul_comm, turns, smul_mul_assoc, smul_mul_assoc, smul_smul, ← sub_smul]; congr 1; ring
  rw [← sub_eq_zero, e]
  constructor
  · intro h i hi
    have z : ∑ i, (c i * (s i - 1)) • v i = 0 := by
      have := congrArg (· * y) h
      simpa [mul_assoc, xy] using this
    have := Fintype.linearIndependent_iff.1 apart _ z i
    rcases mul_eq_zero.1 this with h | h
    · exact absurd h hi
    · linarith
  · intro h
    rw [sum_eq_zero fun i _ => ?_, zero_mul]
    by_cases hi : c i = 0
    · simp [hi]
    · simp [h i hi]
variable {n : Type*} [Fintype n] [DecidableEq n]
omit [DecidableEq n] in
theorem turned (A : Matrix n n ℝ) (minus : Aᵀ = -A) (w : n → ℝ) (h : A *ᵥ w = w) : w = 0 := by
  have a : w ⬝ᵥ A *ᵥ w = -(w ⬝ᵥ A *ᵥ w) := by
    conv_lhs => rw [dotProduct_mulVec, ← mulVec_transpose, minus, neg_mulVec, neg_dotProduct, dotProduct_comm]
  rw [h] at a
  exact dotProduct_self_eq_zero.1 (by linarith)
omit [DecidableEq n] in
theorem lasts_iff (A : Matrix n n ℝ) (minus : Aᵀ = -A) (v w : n → ℝ) (round : w - A *ᵥ w = v + A *ᵥ v) : w = v ↔ A *ᵥ v = 0 := by
  constructor
  · rintro rfl
    have : (2 : ℝ) • (A *ᵥ w) = 0 := by
      rw [two_smul]; have := sub_eq_iff_eq_add.1 round; rw [add_assoc] at this; exact (self_eq_add_right.1 this)
    exact (smul_eq_zero.1 this).resolve_left two_ne_zero
  · intro h
    have : A *ᵥ (w - v) = w - v := by rw [mulVec_sub, h, sub_zero]; rw [h, add_zero] at round; rw [← round]; abel
    exact sub_eq_zero.1 (turned A minus _ this)
theorem how_many_rest {a b : Type*} [Fintype a] [Fintype b] [DecidableEq a] [DecidableEq b] (A : Matrix (a ⊕ b) (a ⊕ b) ℝ) (none : ∀ i j, A (Sum.inl i) (Sum.inl j) = 0) (T : Finset a) :
    ∃ S : Submodule ℝ (a → ℝ), Fintype.card a ≤ finrank ℝ S + Fintype.card b + T.card ∧ ∀ v ∈ S, A *ᵥ Sum.elim v 0 = 0 ∧ ∀ t ∈ T, v t = 0 := by
  let f : (a → ℝ) →ₗ[ℝ] (b → ℝ) × (T → ℝ) := (Matrix.toLin' (A.submatrix Sum.inr Sum.inl)).prod (LinearMap.funLeft ℝ ℝ Subtype.val)
  refine ⟨LinearMap.ker f, ?_, fun v hv => ?_⟩
  · have r := LinearMap.finrank_range_add_finrank_ker f
    have l : finrank ℝ (LinearMap.range f) ≤ finrank ℝ ((b → ℝ) × (T → ℝ)) := Submodule.finrank_le _
    rw [finrank_prod, finrank_fintype_fun_eq_card, finrank_fintype_fun_eq_card, Fintype.card_coe] at l
    rw [finrank_fintype_fun_eq_card] at r
    omega
  · have h : f v = 0 := hv
    have h1 : A.submatrix Sum.inr Sum.inl *ᵥ v = 0 := congrArg Prod.fst h
    have h2 : (fun t : T => v t) = 0 := congrArg Prod.snd h
    refine ⟨?_, fun t ht => congrFun h2 ⟨t, ht⟩⟩
    ext k
    rcases k with i | j
    · simp [mulVec, dotProduct, Fintype.sum_sum_type, none]
    · have := congrFun h1 j
      simpa [mulVec, dotProduct, Fintype.sum_sum_type] using this
theorem at_a_hole (A B : Matrix n n ℝ) (minus : Aᵀ = -A) (ab : A * B = 1) (o : n) :
    B o o = 0 ∧ (∀ j, j ≠ o → (A *ᵥ fun i => B i o) j = 0) ∧ (Bᵀ * B) * (A * Aᵀ) = 1 ∧ ∑ i, B i o ^ 2 = (Bᵀ * B) o o := by
  have ba : B * A = 1 := mul_eq_one_comm.1 ab
  have bt : Bᵀ = -B := by
    have h : Bᵀ * (-A) = 1 := by rw [← minus, ← transpose_mul, ab, transpose_one]
    calc Bᵀ = Bᵀ * (A * B) := by rw [ab, mul_one]
      _ = -(Bᵀ * (-A) * B) := by rw [mul_neg, neg_mul, neg_neg, Matrix.mul_assoc]
      _ = -B := by rw [h, one_mul]
  refine ⟨?_, fun j hj => ?_, ?_, ?_⟩
  · have := congrFun (congrFun bt o) o
    simp only [transpose_apply, neg_apply] at this; linarith
  · have := congrFun (congrFun ab j) o
    rw [one_apply_ne hj, mul_apply] at this; simpa [mulVec, dotProduct] using this
  · rw [Matrix.mul_assoc, ← Matrix.mul_assoc B A, ba, one_mul, ← transpose_mul, ab, transpose_one]
  · simp [mul_apply, pow_two]
theorem together {R : Type*} [Ring R] (round : R) (things : List R) (last : ∀ x ∈ things, round * x = x * round) : round * things.prod = things.prod * round :=
  Commute.list_prod_right things round last
end Lasting
#print axioms Lasting.no_made_thing_lasts
#print axioms Lasting.lasts_iff
#print axioms Lasting.how_many_rest
#print axioms Lasting.at_a_hole
#print axioms Lasting.together
