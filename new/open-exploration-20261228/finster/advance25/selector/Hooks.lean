import Mathlib
namespace CountSupport

-- The Newton term weight recurrence at the dividing line.
theorem slope (j b v : ℤ) (hv : j < b → v = j+1)
    (hb : j = b → v = b) (hm : v ≤ b) :
    (j < b → j-v = -1) ∧ (j = b → j-v = 0) ∧ (b < j → 0 < j-v) := by
  omega

theorem weight (m b : ℤ) :
    b*(b-1) + (m-2*b+1)*b = b*(m-b) := by ring

theorem scaled (m i : ℤ) :
    m*(m-1)+i*(i+3)-2*i*(m+1) = (m-i)*(m-i-1) := by ring

-- Per-hook strict dominance from the interval maximum.
theorem hook (ell d a v w : ℤ)
    (hd : a + 1 ≤ d) (hl : 0 < ell)
    (hv : v ≤ ell*(a+1)) (hw : w ≤ d-1+v) :
    w < (ell+1)*d := by
  nlinarith

-- The strict inequalities sum over diagrams.
theorem hooks {I : Type} (D : Finset I) (hD : D.Nonempty) (b : ℤ)
    (n w : I → ℤ) (h : ∀ i ∈ D, w i < b*n i) :
    (∑ i ∈ D, w i) < b*(∑ i ∈ D, n i) := by
  rw [Finset.mul_sum]
  exact Finset.sum_lt_sum_of_nonempty hD h

-- Two failed near-centre tests would put two distinct multiples too close.
theorem twoScales (m a u v i j : ℤ) (ha : 0 < a)
    (h1 : a*(|u-(m-2*a-1)|+1) < i)
    (h2 : 2*a*(|v-(m-4*a-1)|+1) < j)
    (hi : i ≤ a^2) (hj : j ≤ a^2) :
    0 < u-v ∧ u-v < 4*a := by
  have h3 : |u-(m-2*a-1)|+1 < a := by
    by_contra! h
    nlinarith
  have h4 : |v-(m-4*a-1)|+1 < a := by
    by_contra! h
    nlinarith
  have h5 := abs_lt.mp (show |u-(m-2*a-1)| < a by linarith)
  have h6 := abs_lt.mp (show |v-(m-4*a-1)| < a by linarith)
  omega

theorem gap (a : ℕ) (ha : 0 < a) : 4*a ≤ 2^(a+1) := by
  induction a with
  | zero => omega
  | succ n hn =>
    by_cases h : n = 0
    · subst n; decide
    · rw [pow_succ]
      specialize hn (by omega)
      omega

-- The obstruction to this valuation criterion at a power of two.
theorem obstruction (b k : ℤ) (h : 2*b^2 ≤ k) :
    b*(2*b) ≤ k := by nlinarith
end CountSupport

#print axioms CountSupport.slope
#print axioms CountSupport.weight
#print axioms CountSupport.scaled
#print axioms CountSupport.hook
#print axioms CountSupport.hooks
#print axioms CountSupport.twoScales
#print axioms CountSupport.gap
#print axioms CountSupport.obstruction

namespace CountSupport

theorem seedTerm (m n t H c i r : ℤ) (hn : 0 ≤ n)
    (hi : i ≤ H-m) (hc : c ≤ n*(H-m))
    (hr : min 0 (n*i-c) ≤ r) :
    n*(t-H+m) ≤ n*(t-i)+r := by
  rcases le_total 0 (n*i-c) with h | h
  · rw [min_eq_left h] at hr
    nlinarith
  · rw [min_eq_right h] at hr
    nlinarith

theorem gapExponent (m t : ℝ) (ht : 0 ≤ t) :
    (2*(m+1)-t)^2/8 - (m-t)^2/4 ≤ m^2/4 + m + 1/2 := by
  nlinarith [sq_nonneg t]

theorem perturb (η v ρ : ℝ) (h : v - ρ - 7*η > 44/1000)
    (k : |v| + ρ < 7*(1-η)) (hp : 0 ≤ ρ) :
    η < 1/2 := by linarith [le_abs_self v]

end CountSupport
#print axioms CountSupport.seedTerm
#print axioms CountSupport.gapExponent
#print axioms CountSupport.perturb
