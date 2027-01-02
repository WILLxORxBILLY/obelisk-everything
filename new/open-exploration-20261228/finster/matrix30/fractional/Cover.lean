import Mathlib

namespace Cover
open Finset

theorem joint {ι α : Type*} [Fintype ι] (a : ι → ℝ) (b : ι → α → ℝ)
    (ha : ∀ i, 0 ≤ a i) (hb : ∀ i x, 0 ≤ b i x) (hc : ∀ i x, b i x ≤ 1)
    (H : ∀ x, ∑ i, a i * b i x = 1) (x y : α) :
    ∑ i, a i * b i x * b i y ≤ 1 := by
  calc
    _ ≤ ∑ i, a i * b i x := by
      apply Finset.sum_le_sum
      intro i _
      exact mul_le_of_le_one_right (mul_nonneg (ha i) (hb i x)) (hc i y)
    _ = _ := H x

theorem cycle (a b c d e : ℝ) (h : a+b=1) (i : b+c=1) (j : c+d=1)
    (k : d+e=1) (l : e+a=1) : a=1/2 ∧ a+b+c+d+e=5/2 := by
  constructor <;> linarith

theorem equalWeights (v s x : ℝ) (h : s ≤ v) :
    (v+s)/2 ≤ (x^2+(1-x)^2)*v + 2*x*(1-x)*s := by
  linarith [mul_nonneg (sq_nonneg (2*x-1)) (sub_nonneg.mpr h)]

end Cover
#print axioms Cover.joint
#print axioms Cover.cycle
#print axioms Cover.equalWeights
