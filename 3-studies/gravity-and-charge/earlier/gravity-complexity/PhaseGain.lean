import Phase

/-!
# Gain of a pair in a connected flat phase system

The input is a particular flat solution on a joined relation of triples.
The two sites may be unrelated by any single row. The last calculation
uses gain equal to the squared chord, with the stated six-site normalization.
-/

set_option autoImplicit false
noncomputable section
namespace PhaseGain

open scoped ComplexConjugate
open scoped Classical

def gain (a b : ℂ) : ℝ := Complex.normSq (a-b)

/-- Distinct unit phases with the same cube have squared chord three. -/
theorem unit_cubes {a b : ℂ} (ha : Phase.UnitPhase a) (hb : Phase.UnitPhase b)
    (hc : a^3 = b^3) : gain a b = if a = b then 0 else 3 := by
  by_cases he : a = b
  · simp [gain, he]
  rw [ite_eq_right he]
  have hprod : (a-b)*(a^2+a*b+b^2) = 0 := by linear_combination hc
  have hq := (mul_eq_zero.mp hprod).resolve_left (sub_ne_zero.mpr he)
  unfold Phase.UnitPhase at ha hb
  have h₁ : a ≠ 0 := by intro h; simp [h] at ha
  have h₂ : b ≠ 0 := by intro h; simp [h] at hb
  have h : (Complex.normSq (a-b) : ℂ) = 3 := by
    rw [← Complex.mul_conj, map_sub]
    apply mul_right_cancel₀ (mul_ne_zero h₁ h₂)
    linear_combination b*(a-b)*ha - a*(a-b)*hb - hq
  unfold gain
  exact_mod_cast h

variable {X : Type*} {H : X → X → X → Prop} {z : X → ℂ}

theorem chord (hj : Phase.Joined H) (hz : Phase.Flat H z) (x y : X) :
    Complex.normSq (z x - z y) = if z x = z y then 0 else 3 :=
  unit_cubes (hz.1 x) (hz.1 y) (Phase.cubic hj hz y x)

def six (a b : ℂ) : ℝ := 12 * (gain a b / 6)^2

theorem six_value (hj : Phase.Joined H) (hz : Phase.Flat H z) (x y : X) :
    six (z x) (z y) = if z x = z y then 0 else 3 := by
  unfold six gain
  rw [chord hj hz x y]
  split <;> norm_num

theorem six_iff (hj : Phase.Joined H) (hz : Phase.Flat H z) (x y : X) :
    (six (z x) (z y) = 0 ↔ z x = z y) ∧
    (six (z x) (z y) = 3 ↔ z x ≠ z y) := by
  rw [six_value hj hz]
  split <;> rename_i h <;> norm_num [h]

#print axioms unit_cubes
#print axioms chord
#print axioms six_value
#print axioms six_iff

end PhaseGain
