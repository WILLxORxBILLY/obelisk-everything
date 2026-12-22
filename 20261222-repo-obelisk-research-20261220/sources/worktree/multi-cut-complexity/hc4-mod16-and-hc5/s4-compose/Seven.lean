import Library
namespace Seven
open Library
-- The variables index projected patterns 001,010,...,111 in that order.
theorem force : ∀ a b c d e f g : Bool,
    (a ^^ c ^^ e ^^ g) = false → (b ^^ c ^^ f ^^ g) = false →
    (d ^^ e ^^ f ^^ g) = false → (c ^^ g) = false →
    (e ^^ g) = false → (f ^^ g) = false → g = true →
    a = true ∧ b = true ∧ c = true ∧ d = true ∧ e = true ∧ f = true ∧ g = true := by
  intro a b c d e f g
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> cases g <;> decide
#print axioms force
def oddBit (n : Nat) : Bool := decide (n % 2 = 1)
theorem minPoints (a b c d e f g h : Nat)
    (u : (oddBit a ^^ oddBit c ^^ oddBit e ^^ oddBit g) = false)
    (v : (oddBit b ^^ oddBit c ^^ oddBit f ^^ oddBit g) = false)
    (w : (oddBit d ^^ oddBit e ^^ oddBit f ^^ oddBit g) = false)
    (x : (oddBit c ^^ oddBit g) = false)
    (y : (oddBit e ^^ oddBit g) = false)
    (z : (oddBit f ^^ oddBit g) = false) (t : oddBit g = true) :
    7 ≤ a+b+c+d+e+f+g+h ∧
    ((a+b+c+d+e+f+g+h) % 2 = 0 → 8 ≤ a+b+c+d+e+f+g+h) := by
  have H := force _ _ _ _ _ _ _ u v w x y z t
  simp [oddBit] at H
  omega
#print axioms minPoints
def cloud : Nat := (1 <<< 5) + (1 <<< 24) + (1 <<< 198) + (1 <<< 29) +
  (1 <<< 222) + (1 <<< 219) + (1 <<< 195)
theorem tight : row cloud = 0 ∧
    cols.map (fun y => row (cloud &&& y)) = [0,0,0,0,0,0,0,0] ∧
    foldBit (cloud &&& y0 &&& y1 &&& y3) = 1 ∧
    foldBit (cloud + 1) = 0 := by decide +kernel
#print axioms tight
end Seven
