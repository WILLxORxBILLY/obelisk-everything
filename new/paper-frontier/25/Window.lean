import Std
namespace Window

-- Signed Pauli multiplication, index bit order X,Z.
def p (a b : Nat) : Int := if a / 2 % 2 = 1 ∧ b % 2 = 1 then -1 else 1
def entry (r c : Nat) : Int :=
  let i := r / 4
  let j := r % 4
  let a := c / 4
  let b := c % 4
  if i ^^^ a ^^^ j ^^^ b = 0 then
    p i a * p (i ^^^ a) j * p (i ^^^ a ^^^ j) b
  else 0

def ortho (n : Nat) : Bool :=
  let i := n / 16
  let j := n % 16
  ((List.range 16).map fun k => entry i k * entry j k).sum ==
    (if i = j then 4 else 0)
set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem frame : (List.range 256).all ortho = true := by native_decide
theorem lastRow : (List.range 16).map (entry 15) =
  [-1,0,0,0,0,1,0,0,0,0,1,0,0,0,0,1] := by decide

-- Abstract norm estimate on a unit kernel vector, for any ordered magnitude.
theorem singularBound {V R : Type} [LE R] (trans : ∀ a b c : R, a ≤ b → b ≤ c → a ≤ c)
    (f g : V → V) (size : V → R) (k b : R) (v : V)
    (h : f v = g v) (a : k ≤ size (f v)) (c : size (g v) ≤ b) : k ≤ b := by
  rw [h] at a
  exact trans _ _ _ a c
#print axioms frame
#print axioms lastRow
#print axioms singularBound
end Window
