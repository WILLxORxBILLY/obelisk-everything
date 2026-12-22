import Leading
open Finset
noncomputable section
namespace Cube
variable {B : Type} [Fintype B] [DecidableEq B]

def other (b : B → ℝ) (l : B) := ∏ j ∈ univ.erase l, b j
def fee (d : B → ℝ) (t : ℝ) (l : B) := d l * Real.exp (t - ∑ j, d j)
omit [DecidableEq B] in
lemma totalFee (d : B → ℝ) (t : ℝ) : (∑ l, fee d t l) ≤ Real.exp (t-1) := by
  unfold fee
  rw [← sum_mul]
  refine (mul_le_mul_of_nonneg_right (show (∑ j, d j) ≤ Real.exp ((∑ j, d j)-1) by
    linarith [Real.add_one_le_exp ((∑ j, d j)-1)]) (Real.exp_pos _).le).trans ?_
  rw [← Real.exp_add]
  exact le_of_eq (by ring_nf)

lemma price (b : B → ℝ) (nn : ∀ l, 0 ≤ b l) (t : ℝ) (l : B)
    (h : 1 - b l ≤ t) : other b l ≤ Real.exp (t - ∑ j, (1-b j)) := by
  have a (j : B) (_ : j ∈ univ.erase l) : b j ≤ Real.exp (-(1-b j)) := by
    linarith [Real.add_one_le_exp (-(1-b j))]
  refine (prod_le_prod₀ (fun i _ => nn i) a).trans ?_
  rw [← Real.exp_sum,Real.exp_le_exp,sum_neg_distrib,
    ← sum_erase_add univ (fun j => 1-b j) (mem_univ l)]
  linarith

lemma smallPrice (b : B → ℝ) (cap : ∀ l, 0 ≤ b l ∧ b l ≤ 1) (t : ℝ) (l : B)
    (h : 1 - b l ^ 2 ≤ t) :
    (1 - b l ^ 2) * other b l ^ 2 ≤ fee (fun j => 1-b j^2) t l := by
  have a := price (fun j => b j^2) (fun _ => sq_nonneg _) t l h
  simp only [other,prod_pow] at a
  refine mul_le_mul_of_nonneg_left a ?_
  linarith [h,show b l ^ 2 ≤ 1 by nlinarith [(cap l).1,(cap l).2]]

lemma highPrice (b : B → ℝ) (cap : ∀ l, 0 ≤ b l ∧ b l ≤ 1)
    (t : ℝ) (ht : 0 < t) (l : B) (h : t ≤ 1 - b l ^ 2) :
    other b l ≤ 2/t * fee (fun j => 1-b j) 1 l := by
  refine (price b (fun j => (cap j).1) 1 l (by linarith [(cap l).1])).trans ?_
  unfold fee
  rw [← mul_assoc]
  apply le_mul_of_one_le_left (Real.exp_pos _).le
  rw [div_mul_eq_mul_div,le_div_iff₀ ht]
  nlinarith [sq_nonneg (1-b l)]

lemma young (s k p d A F q : ℝ) (hk : 0 ≤ k) (ha : 0 ≤ A) (hf : 0 ≤ F)
    (hq : 0 < q) (h : s^2 ≤ k*A*d) (b : d*p^2 ≤ F) :
    s*p ≤ q*k/2 + A*F/(2*q) := by
  have e : (s*p)^2 ≤ k*A*F := by
    rw [mul_pow]
    refine (mul_le_mul_of_nonneg_right h (sq_nonneg p)).trans ?_
    rw [mul_assoc]
    exact mul_le_mul_of_nonneg_left b (mul_nonneg hk ha)
  have m : 2*q*(s*p) ≤ q^2*k+A*F := by
    by_cases z : k = 0
    · rw [z] at e ⊢
      nlinarith [mul_nonneg ha hf,show s*p ≤ 0 by nlinarith]
    · apply le_of_mul_le_mul_left _ (lt_of_le_of_ne hk (Ne.symm z))
      nlinarith only [e,sq_nonneg (q*k-s*p)]
  field_simp
  linarith
