import Mathlib.Algebra.Group.Torsion
import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Reciprocal scaling from the exchange recurrence

The affine chart need only be a torsion-free abelian group. The proof produces
division by each positive integer without postulating a scalar action by ℚ.
The function values at zero are never constrained.
-/
namespace Forcing.Recurrence

section Additive
variable {A : Type*} [AddCommGroup A] [IsAddTorsionFree A]
variable (J : A → A → A)
  (fixed : ∀ t, t ≠ 0 → J t t = t)
  (step : ∀ t x, t ≠ 0 → x ≠ 0 → x + t ≠ 0 → J t (x+t) = t - J t (t + J t x))
  (nz : ∀ t x, t ≠ 0 → x ≠ 0 → J t x ≠ 0)
  (companion : ∀ (t x : A) (n : ℕ), t ≠ 0 → x ≠ 0 → 0 < n →
    J t (n • x) = J (J t x) (n • J t x))

include fixed step nz companion

/-- First propagate from n to n+1 on the diagonal. Transport that identity
to any pair using the additive symmetry between the two charts. -/
theorem scale (t x : A) (n : ℕ) (ht : t ≠ 0) (hx : x ≠ 0) (hn : 0 < n) :
    n • J t (n • x) = J t x := by
  induction n, hn using Nat.le_induction generalizing t x with
  | base =>
    change (1 : ℕ) • J t ((1 : ℕ) • x) = J t x
    rw [one_nsmul,one_nsmul]
  | succ n hn ih =>
    have diag (u : A) (hu : u ≠ 0) : (n+1) • J u ((n+1) • u) = u := by
      have hnu : n • u ≠ 0 := mt (nsmul_eq_zero_iff_right (Nat.ne_of_gt hn)).mp hu
      have hsum : n • u + u ≠ 0 := by
        rw [← succ_nsmul]
        exact mt (nsmul_eq_zero_iff_right (Nat.succ_ne_zero n)).mp hu
      have e : n • (u + J u (n • u)) = n • u + u := by
        rw [nsmul_add, ih u u hu hu, fixed u hu]
      have hw : u + J u (n • u) ≠ 0 := by
        intro h
        exact hsum (e.symm.trans (by rw [h,nsmul_zero]))
      have k := ih u (u + J u (n • u)) hu hw
      rw [e] at k
      rw [succ_nsmul, succ_nsmul, k, add_comm]
      exact eq_sub_iff_add_eq.mp (step u (n • u) hu hnu hsum)
    rw [companion t x (n+1) ht hx (Nat.succ_pos n)]
    exact diag _ (nz _ _ ht hx)

/-- Divisibility is a consequence, including uniqueness of each quotient. -/
theorem divisible (x : A) (n : ℕ) (hn : 0 < n) : ∃! y, n • y = x := by
  have ex : ∃ y, n • y = x := by
    by_cases hx : x = 0
    · exact ⟨0,by simp [hx]⟩
    · exact ⟨J x (n • x), (scale J fixed step nz companion x x n hx hx hn).trans (fixed x hx)⟩
  obtain ⟨y,hy⟩ := ex
  refine ⟨y,hy,fun z hz => ?_⟩
  exact (AddCommute.nsmul_right_inj (show AddCommute z y from add_comm _ _) hn.ne').mp
    (hz.trans hy.symm)
end Additive

section Rational
variable (J : ℚ → ℚ → ℚ)
  (fixed : ∀ t, t ≠ 0 → J t t = t)
  (step : ∀ t x, t ≠ 0 → x ≠ 0 → x + t ≠ 0 → J t (x+t) = t - J t (t + J t x))
  (nz : ∀ t x, t ≠ 0 → x ≠ 0 → J t x ≠ 0)
  (companion : ∀ (t x : ℚ) (n : ℕ), t ≠ 0 → x ≠ 0 → 0 < n →
    J t (n*x) = J (J t x) (n*(J t x)))

include fixed step nz companion

theorem nat_mul (t x : ℚ) (n : ℕ) (ht : t ≠ 0) (hx : x ≠ 0) (hn : 0 < n) :
    n * J t (n*x) = J t x := by
  have transport : ∀ (u v : ℚ) (k : ℕ), u ≠ 0 → v ≠ 0 → 0 < k →
      J u (k • v) = J (J u v) (k • J u v) := by
    simpa only [nsmul_eq_mul] using companion
  simpa only [nsmul_eq_mul] using scale J fixed step nz transport t x n ht hx hn

/-- To cover negative multiples it suffices that the other pole is fixed. -/
theorem int_diag (antipode : ∀ t, t ≠ 0 → J t (-t) = -t)
    (t : ℚ) (m : ℤ) (ht : t ≠ 0) (hm : m ≠ 0) :
    m * J t (m*t) = t := by
  cases m with
  | ofNat n =>
    have hn : n ≠ 0 := fun e => hm (by subst n; rfl)
    have k := nat_mul J fixed step nz companion t t n ht ht (Nat.pos_of_ne_zero hn)
    rw [fixed t ht] at k
    exact_mod_cast k
  | negSucc n =>
    have k := nat_mul J fixed step nz companion t (-t) (n+1) ht
      (neg_ne_zero.mpr ht) (Nat.succ_pos n)
    rw [antipode t ht] at k
    simpa only [Int.cast_negSucc, Nat.cast_add, Nat.cast_one, mul_neg, neg_mul, neg_neg]
      using congrArg Neg.neg k

/-- No order or continuity condition on J. Clearing the denominator in x/t
reduces the calculation to one integer and one positive natural multiple. -/
theorem formula_of_antipode (antipode : ∀ t, t ≠ 0 → J t (-t) = -t)
    (t x : ℚ) (ht : t ≠ 0) (hx : x ≠ 0) : J t x = t^2 / x := by
  let q := x / t
  have hd : (q.den : ℚ) ≠ 0 := by exact_mod_cast q.den_ne_zero
  have eq : (q.num : ℚ) * t = (q.den : ℚ) * x := by
    rw [mul_comm (q.den : ℚ)]
    exact (div_eq_div_iff hd ht).mp q.num_div_den
  have hn : q.num ≠ 0 := by
    intro h
    exact mul_ne_zero hd hx (eq.symm.trans (by rw [h,Int.cast_zero,zero_mul]))
  have a := int_diag J fixed step nz companion antipode t q.num ht hn
  rw [eq] at a
  have b := nat_mul J fixed step nz companion t x q.den ht hx q.den_pos
  apply (eq_div_iff hx).mpr
  rw [← b]
  calc
    _ = ((q.den : ℚ) * x) * J t (q.den * x) := by ring
    _ = t * ((q.num : ℚ) * J t (q.den * x)) := by rw [← eq]; ring
    _ = t^2 := by rw [a,pow_two]

theorem formula (odd : ∀ t x, t ≠ 0 → x ≠ 0 → J t (-x) = -J t x)
    (t x : ℚ) (ht : t ≠ 0) (hx : x ≠ 0) : J t x = t^2 / x := by
  apply formula_of_antipode J fixed step nz companion _ t x ht hx
  intro u hu
  rw [odd u u hu hu, fixed u hu]

end Rational
end Forcing.Recurrence

#print axioms Forcing.Recurrence.scale
#print axioms Forcing.Recurrence.divisible
#print axioms Forcing.Recurrence.nat_mul
#print axioms Forcing.Recurrence.formula_of_antipode
#print axioms Forcing.Recurrence.formula
