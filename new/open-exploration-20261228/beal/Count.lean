import Std
set_option autoImplicit false

namespace TwoPairs
-- Independent count certificate for the three-state native transition table.
-- Denominator after each step grows by 16. Order J = 0,1,2.
structure Row where
  zero : Nat
  one : Nat
  two : Nat
  deriving DecidableEq, Repr

def step (x : Row) : Row :=
  ⟨10*x.zero+8*x.one, 6*x.zero+6*x.one+12*x.two, 2*x.one+4*x.two⟩

def L : Nat → Row
  | 0 => ⟨0,0,1⟩
  | t+1 => step (L t)

def mix (readout : Row → Nat) :=
  3*16^3*readout (L 0) + 24*16*readout (L 2) + 64*readout (L 3)

theorem certificate : 7 * mix Row.zero = 3*91*16^3 ∧
    7 * mix Row.one = 3*91*16^3 ∧ 7 * mix Row.two = 91*16^3 := by decide +kernel

theorem shorter (a b c : Nat) (pos : 0 < a+b+c) :
    8*(a*16^2*(L 0).zero+b*16*(L 1).zero+c*(L 2).zero) < 16^2*4*(a+b+c) ∧
    8*(a*16^2*(L 0).zero+b*16*(L 1).zero+c*(L 2).zero) ≤ 16^2*3*(a+b+c) := by
  simp [L,step]
  omega

#print axioms certificate
#print axioms shorter
end TwoPairs
