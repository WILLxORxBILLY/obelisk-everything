import Std
set_option autoImplicit false

namespace CrossedFusion

-- Paired quaternion units with alternating cross-pairing.
structure Coord where
  i : Bool
  j : Bool
  deriving DecidableEq

def zero : Coord := ⟨false, false⟩
def plus (x y : Coord) : Coord := ⟨x.i ^^ y.i, x.j ^^ y.j⟩
def odd (x : Coord) : Bool := x.i || x.j
def polar (x y : Coord) : Bool := (x.i && y.j) ^^ (x.j && y.i)

theorem singular_obstruction (a b c d : Coord)
    (commutesLeft : plus a b = zero) (commutesRight : plus b c = zero)
    (spin : plus (plus a b) c = zero)
    (singular : ((odd a ^^ odd b) ^^ odd c) ^^ odd d = false) :
    a = zero ∧ b = zero ∧ c = zero ∧ d = zero := by
  rw [commutesLeft] at spin
  have hl (x : Coord) : plus zero x = x := by cases x; simp [plus, zero]
  have hr (x : Coord) : plus x zero = x := by cases x; simp [plus, zero]
  rw [hl] at spin
  rw [spin, hr] at commutesRight
  rw [commutesRight, hr] at commutesLeft
  rcases d with ⟨d₁,d₂⟩
  cases d₁ <;> cases d₂ <;> simp_all [zero, odd]

-- Every summed data correction pairing to one with all four pulses is odd
-- if it commutes with the diagonal spin. The two fusion coordinates are
-- forced to sum to zero by the two residual orthogonality equations.
theorem correction_odd (u v d k : Coord)
    (fusion : plus u v = zero) (flip : polar d k = true) :
    (polar u v ^^ odd d) = true := by
  have eq : u = v := by
    rcases u with ⟨a,b⟩
    rcases v with ⟨c,e⟩
    cases a <;> cases b <;> cases c <;> cases e <;> simp_all [zero, plus]
  have hot : odd d = true := by
    rcases d with ⟨a,b⟩
    cases a <;> cases b <;> simp_all [odd, polar]
  rw [eq, hot]
  rcases v with ⟨x,y⟩
  cases x <;> cases y <;> decide

-- Deterministic labels on the two arms for either nappe eigenspace k.
def decode (x y k : Bool) : Bool × Bool :=
  (x ^^ (k && (x ^^ y)), x ^^ y)
theorem decode_sign (s t k : Bool) :
    decode (s ^^ (k && t)) (s ^^ (!k && t)) k = (s,t) := by
  cases s <;> cases t <;> cases k <;> decide

#print axioms singular_obstruction
#print axioms correction_odd
#print axioms decode_sign
end CrossedFusion
