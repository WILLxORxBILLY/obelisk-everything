import Ward
/- Euler exponents in fifths. The incoming mark has weight -1/5.
At a legal vertex the difference e of the two leading cumulative
exponents is 0,1 or 2 in these units. -/
set_option autoImplicit false
namespace Pivot

def inc (a b : Bool) : ℤ := 1 + (if b then 1 else 0) - (if a then 1 else 0)

def diag (e diff prev : ℤ) := diff * (5*diff + 2*e - 3) - 2*prev

theorem indicial (a b : Bool) (ok : ¬(a = true ∧ b = true)) (u v : ℤ) :
    (inc a b + 5*(v-u))^2 - 3*(inc a b + 5*(v-u)) +
      2*(1-(if a then 1 else 0)-5*u) = 5*diag (inc a b) (v-u) u := by
  cases a <;> cases b <;> first | exact False.elim (ok ⟨rfl,rfl⟩) | simp [inc,diag]; ring

theorem first (a b : Bool) (v : ℤ) (h : 1 ≤ v) : 2 ≤ diag (inc a b) v 0 := by
  have g : 0 ≤ inc a b := by cases a <;> cases b <;> decide
  unfold diag
  nlinarith

theorem large (a b : Bool) (d u v m : ℤ) (dn : 0 ≤ d)
    (big : d+2 ≤ m) (ht : u ≤ d*m) (peak : |v-u| = m) :
    2*m^2 ≤ diag (inc a b) (v-u) u := by
  have e : 0 ≤ inc a b ∧ inc a b ≤ 2 := by cases a <;> cases b <;> decide
  have mn : 0 ≤ m := by omega
  have k := mul_le_mul_of_nonneg_right big mn
  unfold diag
  rcases le_total 0 (v-u) with h|h
  · rw [abs_of_nonneg h] at peak
    rw [peak]
    nlinarith
  · rw [abs_of_nonpos h] at peak
    rw [show v-u = -m by omega]
    nlinarith

/-- One coefficient per multi-index. The caller supplies the
Euler equations with all right-hand terms of strictly lower total order. -/
theorem unique {I : Type} (size : I → ℕ) (c f : I → ℚ)
    (zero : ∀ i, size i = 0 → c i = f i)
    (step : ∀ i, 0 < size i → ∃ a b v, 1 ≤ v ∧
      ((∀ j, size j < size i → c j = f j) →
      (diag (inc a b) v 0 : ℚ) * c i = (diag (inc a b) v 0 : ℚ) * f i)) :
    c = f := by
  ext i : 1
  induction i using WellFounded.induction (measure size).wf with
  | h i ih =>
    by_cases z : size i = 0
    · exact zero i z
    obtain ⟨a,b,v,hv,g⟩ := step i (Nat.pos_of_ne_zero z)
    have hn : diag (inc a b) v 0 ≠ 0 := by have := first a b v hv; omega
    exact mul_left_cancel₀ (Int.cast_ne_zero.mpr hn) (g ih)

/-- Absolute numerator in fifths after a decrement p, either side.
The factor B denotes the adjacent Euler exponent in fifths at the target. -/
theorem majorant (d m p B D : ℤ) (dn : 1 ≤ d) (mn : 1 ≤ m)
    (pn : 1 ≤ p) (bd : |B| ≤ 5*m+2) (nz : 2 ≤ D)
    (pivot : d+2 ≤ m → 2*m^2 ≤ D) (side : Bool) :
    2 * |(if side then B-1 else 1-B) - 6*p| ≤ 5*D*(d+2+2*p) := by
  have h : 2*m ≤ D*(d+1) := by
    by_cases t : d+2 ≤ m
    · have a := pivot t
      nlinarith
    · nlinarith
  have g : |(if side then B-1 else 1-B) - 6*p| ≤ 5*m+3+6*p := by
    rw [abs_le] at bd ⊢
    split <;> omega
  nlinarith

/-- Sum over possible partner sites and over a geometric series of decrements. -/
theorem budget (d : ℚ) (hd : 1 ≤ d) :
    let K := 1+d*(d+6)
    d*((d+2)/(K-1)+2*K/(K-1)^2) ≤ 1 := by
  dsimp
  have hn : 0 < d := by linarith
  have hm : 0 < d+6 := by linarith
  rw [add_sub_cancel_left]
  field_simp
  nlinarith

#print axioms indicial
#print axioms first
#print axioms large
#print axioms unique
#print axioms majorant
#print axioms budget
end Pivot
