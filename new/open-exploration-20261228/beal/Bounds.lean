import Std
set_option autoImplicit false
namespace Length
-- The integer residual check has, uniformly, norm error below 1/1000.
-- Coefficients are cleared to a common positive denominator D.
theorem trivialKernel {X : Type} (x : X → Int) (a : X)
    (residual : ∀ i, 1000 * (x i).natAbs ≤ (x a).natAbs) :
    ∀ i, x i = 0 := by
  have h := residual a
  have r := residual
  intro i
  have m := r i
  omega

-- A direct scaled version using the actual residual and two certificate margins.
theorem positiveSolution {X : Type} (x : X → Int) (D : Int) (pos : 0 < D)
    (eta range center : X → Int) (S : Int) (a : X)
    (err : ∀ i, 0 ≤ eta i ∧ eta i < S)
    (hi : ∀ i, (center i).natAbs + range i < 7 * (S - eta i))
    (lo : ∀ i, range i + 7 * eta i < center i)
    (res : ∀ i, (S*x i - center i*D).natAbs ≤
        range i*D + eta i*(x a).natAbs) :
    ∀ i, 0 < x i := by
  have ep := err a
  have sp : 0 < S := by omega
  have top : ((x a).natAbs : Int) < 7 * D := by
    have m := Int.mul_lt_mul_of_pos_right (hi a) pos
    have l := res a
    apply Classical.byContradiction
    intro bad
    have e := Int.mul_le_mul_of_nonneg_left (Int.le_of_not_gt bad) (show 0 ≤ S - eta a by omega)
    have h1 := Int.mul_le_mul_of_nonneg_right
      (show center a ≤ ((center a).natAbs : Int) by omega) (Int.le_of_lt pos)
    have h2 := Int.mul_le_mul_of_nonneg_right
      (show -(center a) ≤ ((center a).natAbs : Int) by omega) (Int.le_of_lt pos)
    by_cases hu : 0 ≤ x a
    · have ha : ((x a).natAbs : Int) = x a := by omega
      rw [ha] at e l
      have r : S*x a - center a*D ≤ range a*D + eta a*x a := by omega
      grind
    · have ha : ((x a).natAbs : Int) = - x a := by omega
      rw [ha] at e l
      have r : -(S*x a - center a*D) ≤ range a*D + eta a*(-x a) := by omega
      grind
  intro i
  have p := Int.mul_lt_mul_of_pos_right (lo i) pos
  have m := Int.mul_le_mul_of_nonneg_left (Int.le_of_lt top) (err i).1
  have r := res i
  have r' : -(S*x i - center i*D) ≤ range i*D + eta i*(x a).natAbs := by omega
  apply Classical.byContradiction
  intro bad
  have z := Int.mul_nonpos_of_nonneg_of_nonpos (Int.le_of_lt sp) (Int.le_of_not_gt bad)
  grind

#print axioms trivialKernel
#print axioms positiveSolution
end Length
