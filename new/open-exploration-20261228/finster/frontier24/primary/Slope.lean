import Mathlib
namespace Budget

theorem insertion (R M g A H B : ℝ) (h1 : M ≤ R) (h2 : g ≤ M)
 (h3 : H ≤ M) (h4 : 2*H-A+2*B ≤ R) (h5 : 4*M-3*R ≤ g) (h6 : 2*M-R ≤ A) :
 let c := 1500*((111/125)*R - (97/125)*M)
 168*g ≤ c ∧ 168*H ≤ c ∧ 1500*H-1332*A+1500*B ≤ c ∧
 918*H-459*A-291*g+918*B ≤ c ∧ 612*H-444*g ≤ c := by
 dsimp
 constructor
 · linarith
 constructor
 · linarith
 constructor
 · linarith
 constructor <;> linarith

theorem size (b p m c : ℝ) (hb : 0 ≤ b) (hp : 0 ≤ p) (hm : p ≤ m)
 (ha : p*(b+c) ≤ c/2) :
 c*m/2 ≤ (1-p)*c*m-p^2*b := by
 nlinarith [mul_le_mul_of_nonneg_left hm (mul_nonneg hp hb),
   mul_le_mul_of_nonneg_right ha (hp.trans hm)]

theorem mixture (s t v p a : ℝ) :
 (1-p)^2*s + 2*(1-p)*p*t + p^2*v - a =
 (1-p)^2*(s-a) + 2*(1-p)*p*(t-a)+p^2*(v-a) := by ring

theorem gap (s k : ℝ) (hs : s < 7/222) (hk : 7/172 ≤ k) :
 7/172 - 7/222 < k - s := by linarith

#print axioms insertion
#print axioms size
#print axioms mixture
#print axioms gap
end Budget
