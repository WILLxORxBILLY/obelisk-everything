import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.Card
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! Scalar and finite-sum implications of the operational bounds.
The matrix algebra, operator estimates and physical model are written arguments. -/
set_option autoImplicit false
namespace Strength
open Finset

/-- Off-core masks consume the remainder of the separable budget. -/
theorem lines {q d b : ℝ} (hq : 1 < q) (hd : 0 < d)
    (budget : (d - 1) + d * (q^2 - 1) * b ≤ d*q - 1) :
    b ≤ 1/(q+1) := by
  have hp : 0 < d*(q-1) := mul_pos hd (by linarith)
  apply (le_div_iff₀ (by linarith : 0 < q + 1)).mpr
  apply le_of_mul_le_mul_left _ hp
  linarith only [budget]

/-- All nonnegative line weights sum to one after removing a common signal. -/
theorem mix {I : Type*} [Fintype I] (b : I → ℝ) {c : ℝ} (hc : c < 1)
    (hs : ∑ i, b i = 1 + (Fintype.card I - 1 : ℝ)*c)
    (lo : ∀ i, c ≤ b i) :
    (∀ i, 0 ≤ (b i-c)/(1-c)) ∧
    (∑ i, (b i-c)/(1-c)) = 1 ∧
    (∀ i, c+(1-c)*((b i-c)/(1-c)) = b i) := by
  have h : 0 < 1-c := by linarith
  refine ⟨fun i => div_nonneg (sub_nonneg.mpr (lo i)) h.le, ?_, ?_⟩
  · rw [← Finset.sum_div, sum_sub_distrib, hs, sum_const, card_univ, nsmul_eq_mul]
    apply (div_eq_iff h.ne').mpr
    ring
  · intro i
    rw [mul_div_cancel₀ _ h.ne']
    ring

/-- The compression in Block.md limits rank through the number of groups. -/
theorem grouped {I : Type*} [Fintype I] (u : I → ℝ) (T : I → I → ℝ)
    {m : ℝ} (hm : 0 < m) (h : ∀ i j, T i j ≤ 1/m)
    (hu : ∀ i, 0 ≤ u i) (hn : ∑ i, u i ^ 2 = 1) :
    (∑ i, ∑ j, u i * T i j * u j) * m ≤ Fintype.card I := by
  have cauchy : (∑ i, u i)^2 ≤ (Fintype.card I : ℝ) := by
    simpa [hn] using (sum_mul_sq_le_sq_mul_sq univ u (fun _ => (1:ℝ)))
  calc
    _ ≤ ∑ i, ∑ j, u i * u j := by
      rw [Finset.sum_mul]
      refine sum_le_sum fun i _ => ?_
      rw [Finset.sum_mul]
      refine sum_le_sum fun j _ => ?_
      rw [show u i * T i j * u j * m = (u i * u j)*(T i j * m) by ring]
      simpa using mul_le_mul_of_nonneg_left ((le_div_iff₀ hm).mp (h i j))
        (mul_nonneg (hu i) (hu j))
    _ = (∑ i, u i)^2 := by simp only [sq, Finset.sum_mul_sum]
    _ ≤ _ := cauchy

/-- Positive signal on the other 128 masks excludes a one-block decomposition. -/
theorem seven {K : ℕ} {b : ℝ} (hb : 0 < b)
    (budget : 1 + b ≤ ((K / 8 : ℕ) : ℝ)) : 16 ≤ K := by
  have gt : (1:ℝ) < ((K / 8 : ℕ) : ℝ) := by linarith
  have g : 1 < K / 8 := by exact_mod_cast gt
  omega

/-- The loss estimate for the ordered products after telescoping. -/
theorem loss {D e : ℝ} (h : D^2 ≤ e * (2*D)) (he : 0 ≤ e) :
    D ≤ 2*e := by
  by_cases hd : D ≤ 0
  · linarith
  · apply le_of_mul_le_mul_right _ (lt_of_not_ge hd)
    linarith

/-- The robust eight-rank obstruction once the operator bounds are supplied. -/
theorem robust {b e : ℝ} (h : 128*(1-7*e) + 128*b ≤ 128) : b/7 ≤ e := by
  linarith

/-- The classical fiber bound implies a strict gap at one third. -/
theorem fiber {b : ℝ} (h : 1+255*b ≤ 32*(8/3)) : b < 1/3 := by linarith

#print axioms lines
#print axioms mix
#print axioms grouped
#print axioms seven
#print axioms loss
#print axioms robust
#print axioms fiber
end Strength
