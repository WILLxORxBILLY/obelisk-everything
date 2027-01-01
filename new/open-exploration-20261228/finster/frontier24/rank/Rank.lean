import Mathlib
namespace ObeliskRank
theorem odd (A B t : ℝ) (hB : B ≤ A) (ht : t ≤ B) :
   (A+B-t)*(A+2*t-B) ≤ A*(A+B) := by
  nlinarith [mul_nonneg (sub_nonneg.mpr hB) (sub_nonneg.mpr ht), sq_nonneg (B-t)]
theorem debit (h z : ℝ) (hz : z^2 ≤ 1) (hr : 0 ≤ h) (hu : h ≤ 1) :
    |z*((1+h)-16/3*z^2)| ≤ 13/3 := by
  rw [abs_mul]
  have h1 : |z| ≤ 1 := by
    rw [abs_le]
    constructor <;> nlinarith [sq_nonneg (z-1), sq_nonneg (z+1)]
  have h2 : |1+h-16/3*z^2| ≤ 13/3 := by
    rw [abs_le]
    constructor <;> nlinarith [sq_nonneg z]
  exact (mul_le_mul h1 h2 (abs_nonneg _) (by norm_num)).trans (by norm_num)
theorem threshold (x : ℝ) (h : 1/125 - 29/50*(1-x^2) < 0) :
    x^2 < 143/145 ∧ x < 144/145 := by
  constructor <;> nlinarith [sq_nonneg (145*x-144)]
theorem splitCost (a u g b : ℝ) (hs : b^2 ≤ 4*u*(u-1-g))
    (ha : 2*b^2 ≤ 3*a) :
    a/2-b^2 ≥ -(8/3)*u*(u-1-g) := by nlinarith
theorem lowG (u g : ℝ) (hu : 2 ≤ u) (hg : 0 ≤ g)
   (hc : g ≤ u-1) :
   let t := (1-3/320)*u-1
   9/16*(g^2-t^2) ≤ max 0 (u^2/40-8/3*u*(u-1-g)) := by
  intro t
  rcases le_total g t with h|h
  · apply le_trans _ (le_max_left _ _)
    nlinarith
  · apply le_trans _ (le_max_right _ _)
    have ht : t ≤ u := by unfold t; linarith
    have h1 := mul_nonneg (sub_nonneg.mpr h) (show 0 ≤ 8/3*u-9/16*(g+t) by linarith)
    unfold t at *
    nlinarith
#print axioms odd
#print axioms debit
#print axioms threshold
#print axioms splitCost
#print axioms lowG
end ObeliskRank
