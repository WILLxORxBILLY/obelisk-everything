import CarrierCost
set_option autoImplicit false
namespace Phases

theorem cancel (q e : ℕ → ℝ) (u : ℝ)
    (rec : ∀ n, e n = (1-u)*q (n+1) + u*e (n+1)) (k l N : ℕ) :
    (∑ j ∈ Finset.range N, ((q (k+l+j)-e (k+l+j)) -
      u*(q (k+l+j+1)-e (k+l+j+1)))) + q (k+l+N) = q (k+l) := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [Finset.sum_range_succ, ← Nat.add_assoc]
    linear_combination ih - rec (k+l+N)

theorem two_moments (w v E F : ℝ) (h : w ≠ 0) (k : v ≠ 0) :
    let a := (F-2*E)/w
    let b := (E-F)/v
    w*a+v*b+E=0 ∧ w*a+2*v*b+F=0 := by
  dsimp
  constructor <;> field_simp <;> ring

theorem paired (a b x y : ℝ) (ha : a ≠ 0) (hx : x ≠ 0) (n : ℕ) :
    a*x^n*(1-(-b/a)*(y/x)^n)=a*x^n+b*y^n := by
  rw [div_pow]
  field_simp
  ring

theorem split_lower {I : Type*} [Fintype I] (h s : I → ℝ) (E : ℝ)
    (he : 0 ≤ E) (hs : ∀ i, 0 < s i)
    (cost : ∀ i, (h i)^2 ≤ (E*s i)^2) :
    (∑ i, h i) ≤ E * ∑ i, s i := by
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro i _
  nlinarith [cost i, mul_nonneg he (hs i).le]

#print axioms cancel
#print axioms two_moments
#print axioms paired
#print axioms split_lower
end Phases
