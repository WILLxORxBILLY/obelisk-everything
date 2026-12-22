import Mathlib.Algebra.Group.Basic
namespace Agreement

-- No unit, inverse or cancellation supplied.
theorem sharedSquare {M : Type} [Semigroup M] (x h t : M)
    (out : t = x * h) (back : t * h = x) (comm : x * h = h * x) :
    x * x = t * t := by
  calc
    x * x = x * (t * h) := by rw [back]
    _ = x * (x * h * h) := by rw [out]
    _ = x * (h * x * h) := by rw [comm]
    _ = (x * h) * (x * h) := by simp only [mul_assoc]
    _ = t * t := by rw [out]

theorem localUnit {M : Type} [Semigroup M] (a b c s : M)
    (bc : b * c = c * b) (bb : b * b = s) (cc : c * c = s)
    (ret : (a * (b * c)) * (b * c) = a) : a * (s * s) = a := by
  have eq : (b * c) * (b * c) = s * s := by
    calc
      _ = b * ((c * b) * c) := by simp only [mul_assoc]
      _ = b * ((b * c) * c) := by rw [bc]
      _ = (b * b) * (c * c) := by simp only [mul_assoc]
      _ = s * s := by rw [bb,cc]
  rw [← eq, ← mul_assoc a]
  exact ret

theorem inherited {G : Type} [Group G] (a x b : G)
    (joint : x * (a * b) = (a * b) * x) (sq : (a * a) * x = x * (a * a)) :
    a * x * a⁻¹ = b * x * b⁻¹ := by
  apply mul_left_cancel (a := a)
  apply mul_right_cancel (b := b)
  calc
    _ = ((a * a) * x) * a⁻¹ * b := by simp only [mul_assoc]
    _ = (x * (a * a)) * a⁻¹ * b := by rw [sq]
    _ = x * (a * b) := by simp only [← mul_assoc, mul_inv_cancel_right]
    _ = (a * b) * x := joint
    _ = _ := by simp only [mul_assoc, inv_mul_cancel, mul_one]

theorem involutionFromOdd {G : Type} [Group G] (a b c d e f g : G)
    (h1 : a = b⁻¹) (h2 : b = c⁻¹) (h3 : c = d⁻¹) (h4 : d = e⁻¹)
    (h5 : e = f⁻¹) (h6 : f = g⁻¹) (h7 : g = a⁻¹) : a * a = 1 := by
  have hh : a = a⁻¹ := by
    calc
      a = b⁻¹ := h1
      _ = a⁻¹ := by rw [h2,h3,h4,h5,h6,h7]; simp
  exact (mul_eq_one_iff_eq_inv).mpr hh
end Agreement
#print axioms Agreement.sharedSquare
#print axioms Agreement.localUnit
#print axioms Agreement.inherited
#print axioms Agreement.involutionFromOdd
