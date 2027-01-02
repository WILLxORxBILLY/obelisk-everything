import Std
namespace MeterReturn

-- Perturb in two opposing directions. No coefficient can survive both.
theorem free_coordinate (c a t : Rat) (tpos : 0 < t)
    (left : a + t*c = 0) (right : a - t*c = 0) : c = 0 := by
  have eq : t*c = 0 := by grind
  have ht : t ≠ 0 := by grind
  exact (Rat.mul_eq_zero.mp eq).resolve_left ht

-- The response range for a fixed rank-one filter, in scaled trace variables.
theorem interval (s x r : Rat) (lo : 0 ≤ x) (hi : x ≤ 1)
    (off_lo : 0 ≤ s-x) (off_hi : s-x ≤ r-1) :
    0 ≤ x ∧ 1-(r-s) ≤ x ∧ x ≤ s ∧ x ≤ 1 := by grind

theorem response (a b h : Rat) (amin : 0 ≤ a) (amax : a ≤ 1)
    (hmin : 0 ≤ h) (hmax : h ≤ 1) (bit : b=0 ∨ b=1) :
    0 ≤ (1-a)*b+a*h ∧ (1-a)*b+a*h ≤ 1 := by
  have l : 0 ≤ a*h := Rat.mul_nonneg amin hmin
  have u : 0 ≤ a*(1-h) := Rat.mul_nonneg amin (by grind)
  rcases bit with e|e <;> subst b <;> grind

-- Sharp equal-prior trace norm loss at test rank h.
theorem low_rank (h s r x y : Rat) (xle : x ≤ h) (yle : 0 ≤ y) :
    2*(x-y)-(2*s-r) ≤ r-2*(s-h) := by grind
theorem high_rank (h s r x y : Rat) (xle : x ≤ s) (yle : h-s ≤ y) :
    2*(x-y)-(2*s-r) ≤ r-2*(h-s) := by grind

-- A joint flag can force the hit at z=0 while the full hit remains unforced.
def xorB (a b : Bool) := a != b
def alarm (q h z0 z1 : Bool) : Bool :=
  xorB q ((z0 && xorB q h) || (z1 && !(xorB q h)))
theorem gated (q h : Bool) : alarm q h true false = h := by
  cases q <;> cases h <;> decide
theorem outside (q h : Bool) : alarm q h false false = q := by
  cases q <;> cases h <;> decide
theorem equal_error (q h : Bool) :
    (alarm q h true false != q) = !(alarm q h false true != q) := by
  cases q <;> cases h <;> decide

#print axioms free_coordinate
#print axioms interval
#print axioms response
#print axioms low_rank
#print axioms high_rank
#print axioms gated
#print axioms outside
#print axioms equal_error
end MeterReturn
