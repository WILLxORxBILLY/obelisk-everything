import Std
namespace Rescue

-- k admitted inputs with no active extension succeed individually.
-- Units for probability are common denominators on the simulated tree.
theorem density (a k t scale : Nat) (pos : 0 < scale)
    (paired : 2*t ≤ a*scale) (ok : k*scale ≤ t) : 2*k ≤ a := by
  apply Nat.le_of_mul_le_mul_right _ pos
  rw [Nat.mul_assoc]
  omega

-- Nonzero Gaussian units cannot reduce to zero.
theorem retain (re im : Int) (u : re.natAbs + im.natAbs = 1) :
    re % 65521 ≠ 0 ∨ im % 65521 ≠ 0 := by omega

theorem branch (x y c d : Bool) (h : (x ^^ c) ≠ (y ^^ c)) :
    ((x ^^ d) = (y ^^ d)) = False := by
  cases x <;> cases y <;> cases c <;> cases d <;> simp_all

-- The support counts at the last comparison before any final phase is inserted.
def bit (x j : Nat) : Bool := x.testBit j
def admitted (x : Nat) : Bool :=
  !(bit x 10 || bit x 6 || bit x 5 || bit x 4) && (bit x 9 ^^ bit x 7)
def equalSigns (x : Nat) : Bool :=
  (bit x 8 ^^ bit x 2) == (bit x 3 ^^ bit x 1)
def arm (b : Bool) := (List.range 2048).filter fun x => admitted x && equalSigns x == b
set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
theorem split : (arm true).length = 32 ∧ (arm false).length = 32 := by decide +kernel
#print axioms density
#print axioms retain
#print axioms branch
#print axioms split
end Rescue
