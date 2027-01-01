import Mathlib
namespace ExactBudget

theorem cap (t A s : ℝ) (ht : 0 ≤ t) (ha : A+1=t^2+s)
   (hl : 14/5-A/5+8*s/5 ≤ 9) (hu : 42/5+7*A/5 ≤ 45) :
   A ≤ 5*(1+t) := by
 have h : A ≤ 27 := by linarith
 by_contra! hf
 have gl : 5 < A := by linarith
 have u : 25*t^2 < (A-5)^2 := by
    nlinarith [mul_pos (show 0 < A-5-5*t by linarith) (show 0 < A-5+5*t by linarith)]
 nlinarith [mul_nonneg (show 0 ≤ 27-A by linarith) (show 0 ≤ A-5 by linarith)]

theorem charge (g A t b : ℝ) (h : g ≤ A)
    (cap : A ≤ 5*(1+t)) (low : -4*(1+t)*b ≤ A^2-g^2)
    (ht : 0 ≤ t) : -(2/5)*b ≤ A-g := by
 have u : -4*(1+t)*b ≤ 10*(1+t)*(A-g) := by
   nlinarith [mul_nonneg (show 0 ≤ 10*(1+t)-(A+g) by linarith)
       (show 0 ≤ A-g by linarith)]
 by_contra! hf
 nlinarith [mul_pos (show 0 < 1+t by linarith) (sub_pos.mpr hf)]

theorem combine (g A b m n u p : ℝ) (g0 : 0 ≤ g) (h : g ≤ A)
    (hm : u+p ≤ m) (hn : u ≤ m+n) (hp : 0 ≤ p)
    (low : -(2/5)*b ≤ A-g) : u*A-p*(2/5)*b ≤ m*A+n*g := by
 nlinarith [mul_nonneg (sub_nonneg.mpr hm) (sub_nonneg.mpr h),
    mul_nonneg (sub_nonneg.mpr hn) g0, mul_le_mul_of_nonneg_left low hp]

theorem rows (R M g A H B : ℝ) (h1 : M ≤ R) (h2 : g ≤ M)
 (h3 : H ≤ M) (h4 : 2*H-A+2*B ≤ R) (h5 : 4*M-3*R ≤ g) (h6 : 2*M-R ≤ A) :
 let c := 9*R - 8*M
 g ≤ c ∧ H ≤ c ∧ 10*H-9*A+10*B ≤ c ∧
 6*H-3*A-2*g+6*B ≤ c ∧ 4*H-3*g ≤ c := by
 dsimp
 constructor
 · linarith
 constructor
 · linarith
 constructor
 · linarith
 constructor <;> linarith

#print axioms cap
#print axioms charge
#print axioms combine
#print axioms rows
end ExactBudget
