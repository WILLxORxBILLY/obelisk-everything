import Regroup
import Mathlib.Data.Fintype.Prod
import Mathlib.RingTheory.Coprime.Lemmas
/-! Opposite endpoint histograms and finite labels. -/
set_option autoImplicit false
namespace Split
open Finset
variable {A B : Type*} [Fintype A] [Fintype B]

theorem products (x : A → ℝ) (s : B → ℝ) :
    (∑ i : A × B, (x i.1*s i.2)^3) = Regroup.mass x 3 * Regroup.mass s 3 := by
  simp only [Fintype.sum_prod_type, mul_pow, Regroup.mass, ← mul_sum, ← sum_mul]

/-- Independence of the label from the answer would give the same
label law on both sides. A bijective match preserving mass is impossible. -/
theorem cannot_hide [Nonempty B] (x y : A → ℝ) (s : B → ℝ)
    (hp : ∀ i, 0 < s i) (hne : Regroup.mass x 3 ≠ Regroup.mass y 3)
    (e : A × B ≃ A × B)
    (same : ∀ i, x i.1 * s i.2 = y (e i).1 * s (e i).2) : False := by
  have eq : Regroup.mass x 3 * Regroup.mass s 3 =
      Regroup.mass y 3 * Regroup.mass s 3 := by
    rw [← products, ← products]
    exact Fintype.sum_equiv e _ _ (fun i => by rw [same])
  exact hne (mul_right_cancel₀ (Regroup.mass_pos hp 3).ne' eq)

/-- Apply with the integer polynomial ring on prime names. Evaluate at
one for label counts and at each prime for the uniform seed size. -/
theorem divisible {R : Type*} [CommRing R] [DecompositionMonoid R] {x y s t : R}
    (cop : IsRelPrime x y) (matchEq : x*s=y*t) (eval : R →+* ℤ) :
    eval x ∣ eval t ∧ eval y ∣ eval s := by
  have ha : x ∣ t := cop.dvd_of_dvd_mul_left ⟨s, matchEq.symm⟩
  have hb : y ∣ s := cop.symm.dvd_of_dvd_mul_left ⟨t, matchEq⟩
  exact ⟨map_dvd eval ha, map_dvd eval hb⟩

def cube (a b c d e : ℕ) := a^3+b^3+c^3+d^3+e^3
theorem endpoints :
    cube 1 12 54 108 81 = 1950346 ∧
    cube 3 28 90 108 27 = 2030374 ∧
    cube 9 60 118 60 9 = 2076490 := by decide +kernel

theorem unavoidable {x y : ℝ} (hx : x ≠ y) (hp : 0 < x+y) :
    0 < (x+y) - 4*x*y/(x+y) := by
  rw [sub_pos, div_lt_iff₀ hp]
  nlinarith [sq_pos_of_ne_zero (sub_ne_zero.mpr hx)]

#print axioms products
#print axioms cannot_hide
#print axioms divisible
#print axioms endpoints
#print axioms unavoidable
end Split
