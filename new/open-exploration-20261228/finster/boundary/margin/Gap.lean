import Mathlib
namespace RadiusGap
theorem charge (a : ℝ) :
    2*(5*a-10)*(10-4*a)/50000 = (a-2)*(5-2*a)/2500 := by ring

theorem bootstrap :
    (4/5+4/27 : ℝ)*(0.04002/0.833) < (207/500-1/5)^2 := by norm_num

theorem product (p q : ℝ) (hp : 0 ≤ p) (hq : 0 ≤ q) (h : p+q ≤ 1/16) :
    3.23 * (3/2) * (p+q) + 3.23^2*p*q ≤ 5.1*(p+q) := by
    nlinarith [sq_nonneg (p-q),mul_le_mul_of_nonneg_right h (add_nonneg hp hq)]
theorem invert (s lam d : ℝ) (hs : 0 ≤ s) (hl : 89/100 ≤ lam)
    (h : 2*lam*d ≤ (lam+6.7)*2.6*s+5.1*s) : d ≤ 14*s := by
    by_contra! h'
    nlinarith [mul_le_mul_of_nonneg_right hl hs,
      mul_lt_mul_of_pos_left h' (show 0 < lam by linarith)]
noncomputable def cost (a b : ℝ) := (a^2+b^2)/2+9*(a-b)^2/50
theorem tangent (a b x y : ℝ) :
    cost a b + (1.36*a-0.36*b)*(x-a)+(1.36*b-0.36*a)*(y-b) ≤ cost x y := by
    unfold cost
    nlinarith [sq_nonneg (x-a),sq_nonneg (y-b),sq_nonneg (x-a-y+b)]
theorem trade (A L e : ℝ) (h : 47/50 + (A-2)*(5-2*A)/2500-384*e ≤ L)
    (k : L < 47/50) : (A-2)*(5-2*A)/960000 < e := by linarith
#print axioms charge
#print axioms bootstrap
#print axioms product
#print axioms invert
#print axioms tangent
#print axioms trade
end RadiusGap
