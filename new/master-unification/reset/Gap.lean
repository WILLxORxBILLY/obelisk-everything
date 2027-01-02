import Std
namespace Mixing

-- Component lower bound for one pair of singular coordinates.
theorem residue (a b u v : Rat) :
    (a^2+b^2)*((a*u-b*v)^2+(b*u-a*v)^2) =
      (a^2-b^2)^2*u^2 + ((a^2+b^2)*v-2*a*b*u)^2 := by
  grind

theorem mode (a b u v : Rat) :
    (a^2-b^2)^2*u^2 ≤ (a^2+b^2)*((a*u-b*v)^2+(b*u-a*v)^2) := by
  rw [residue]
  have pos (z : Rat) : 0 ≤ z^2 := by
    by_cases h : 0 ≤ z
    · have := Rat.mul_nonneg h h
      grind
    · have j : 0 ≤ -z := by grind
      have := Rat.mul_nonneg j j
      grind
  have := pos ((a^2+b^2)*v-2*a*b*u)
  grind

theorem rowWeight (p t r : Rat) (row : p+t = 1) (tail : t ≤ r) :
    1-r ≤ p := by grind

theorem sharpMargin (d h a b r : Rat) (s : d*h ≤ a)
    (sum : a+b ≤ d) (pr : r = d*(1-h)) : d-2*r ≤ a-b := by grind

theorem cost (d p r v g : Rat) (hd : 0 < d)
    (h : d*p ≥ (d-2*r)^2*v)
    (k : d*v ≥ 1-r)
    (h1 : d^3*g = (d-2*r)^2*(1-r)) :
    d*g ≤ p := by
  have sq (z : Rat) : 0 ≤ z*z := by
    by_cases hz : 0 ≤ z
    · exact Rat.mul_nonneg hz hz
    · have j : 0 ≤ -z := by grind
      have := Rat.mul_nonneg j j
      grind
  have a := Rat.mul_le_mul_of_nonneg_left h (show 0 ≤ d by grind)
  have b := Rat.mul_le_mul_of_nonneg_left k (sq (d-2*r))
  have cmp : d*d*(d*g) ≤ d*d*p := by grind
  have d2 := Rat.mul_pos hd hd
  exact Rat.le_of_mul_le_mul_left cmp d2

theorem recurrence {ι : Type} (P : ι → Rat) (y : ι → Rat)
    (w : List ι) (sum : (w.map P).sum = 1)
    (mx : Rat) (mean : (w.map fun i => P i*y i).sum = mx) :
    (w.map fun i => P i*(y i-mx)^2).sum = (w.map fun i => P i*(y i)^2).sum - mx^2 := by
  have aux (l : List ι) :
      (l.map fun i => P i*(y i-mx)^2).sum = (l.map fun i => P i*(y i)^2).sum
      -2*mx*(l.map fun i => P i*y i).sum+mx^2*(l.map P).sum := by
    induction l with
    | nil => simp <;> grind
    | cons i l ih =>
      simp only [List.map_cons,List.sum_cons]
      grind
  have := aux w
  grind

theorem multistep (x : Nat → Rat) (κ : Rat) (pos : 0 ≤ κ)
    (base : x 0 ≤ 1) (step : ∀ k, x (k+1) ≤ κ*x k) (n : Nat) :
    x n ≤ κ^n := by
  induction n with
  | zero => simpa
  | succ k ih =>
    have h := Rat.mul_le_mul_of_nonneg_left ih pos
    have j := step k
    rw [Rat.pow_succ]
    grind

theorem trials : 20*15^47 < 16^47 ∧ 16^46 < 20*15^46 := by decide +kernel

#print axioms residue
#print axioms mode
#print axioms rowWeight
#print axioms sharpMargin
#print axioms cost
#print axioms recurrence
#print axioms multistep
#print axioms trials
end Mixing
