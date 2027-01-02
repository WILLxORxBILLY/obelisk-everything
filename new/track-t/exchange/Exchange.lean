import Std
namespace TrackT.Exchange

-- Exact elimination of the two outward (or inward) stencil unknowns.
theorem layer {a b x y : Rat} (h : a*b ≠ 1)
    (e : a*x+y=0) (i : x+b*y=0) : x=0 ∧ y=0 := by
  have m : (a*b-1)*x=0 := by grind
  have n : a*b-1 ≠ 0 := by grind
  have x0 := (Rat.mul_eq_zero.mp m).resolve_left n
  grind

theorem outward {a b : Rat} (ha : 1 < a) (hb : 1 < b) :
    a*b ≠ 1 := by
  have hp : 0 < b := by grind
  have h := Rat.mul_lt_mul_of_pos_right ha hp
  grind

theorem inward {a b : Rat} (ha : a < 1) (hb : b < 1) (hp : 0 < b) :
    a*b ≠ 1 := by
  have h := Rat.mul_lt_mul_of_pos_right ha hp
  grind

-- Weight telescope for the real drift. Apply independently to real and imaginary parts.
theorem endpoint (d x y a : Rat) :
    d*((y-a)^2-(x-a)^2) = d*(y^2-x^2) - 2*a*d*(y-x) := by grind

-- Shift in bond powers kills the diagonal rate exactly.
theorem shift (b v : Rat) (k : Nat) :
    (-b)^(k+1)*v + 2*((-b)^k*v) = (2-b)*((-b)^k*v) := by
  rw [Rat.pow_succ]
  grind

-- Inverse denominator for the new native eight-case fixture.
theorem den (g : Rat) : 11 < 3*g^2-5*g+14 := by
  have h : 0 ≤ (6*g-5)*(6*g-5) := by
    cases Rat.le_total (a:=0) (b:=6*g-5) with
    | inl l => exact Rat.mul_nonneg l l
    | inr r =>
      have n : 0 ≤ 5-6*g := by grind
      have p := Rat.mul_nonneg n n
      grind
  grind

theorem repair (a b c : Bool) :
    let p := a ^^ b
    let q := b ^^ c
    (p ^^ (q ^^ c)) = a ∧ (q ^^ c) = b := by
  cases a <;> cases b <;> cases c <;> decide

theorem collision (a b c : Bool) :
    ((!a) ^^ (!b)) = (a ^^ b) ∧ ((!b) ^^ (!c)) = (b ^^ c) ∧ (!c) ≠ c := by
  cases a <;> cases b <;> cases c <;> decide

#print axioms layer
#print axioms outward
#print axioms inward
#print axioms endpoint
#print axioms shift
#print axioms den
#print axioms repair
#print axioms collision
end TrackT.Exchange
