import Descent
namespace Last
-- Polarize in the last leaf and the selector. Each operand has constant changes
-- on the rectangle. Its offset may vary arbitrarily with the state.
def rect (f : Bool → Bool → Bool) :=
  (f false false ^^ f false true) ^^ (f true false ^^ f true true)
def line (a b c i j : Bool) := (a ^^ (b && i)) ^^ (c && j)
theorem one (a b c d e f : Bool) :
    rect (fun i j => line a b c i j && line d e f i j) =
      ((b && f) ^^ (c && e)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> decide

def even4 (p : Bool → Bool → Bool) := rect p = false
theorem weighted (a d : Bool → Bool → Bool) (b c e f : Bool)
    (w : Bool → Bool → Bool) (hw : even4 w) :
    even4 (fun x y => rect (fun i j =>
      w x y && (line (a x y) b c i j && line (d x y) e f i j))) := by
  have hh : ∀ x y, rect (fun i j =>
      w x y && (line (a x y) b c i j && line (d x y) e f i j)) =
      (w x y && ((b && f) ^^ (c && e))) := by
    intro x y
    cases w x y
    · rfl
    · simpa using one (a x y) b c (d x y) e f
  simp_rw [hh]
  cases ((b && f) ^^ (c && e)) <;> simp
  · rfl
  · exact hw

theorem obstruction (a d : Bool → Bool → Bool) (b c e f : Bool)
    (w : Bool → Bool → Bool) (hw : even4 w) :
    ¬ (∀ x y, rect (fun i j =>
      w x y && (line (a x y) b c i j && line (d x y) e f i j)) = (x && y)) := by
  intro h
  have u := weighted a d b c e f w hw
  simp_rw [h] at u
  exact Bool.noConfusion u
#print axioms obstruction
end Last

namespace Last
-- At any later stage two directions p,q lie in the kernel. Suppose the
-- witness v has i component one. Its pairing with p and q vanishes on ij.
-- Thus the endpoint determinant on p,q is zero.
theorem inactive (vi vj pi pj qi qj : Bool)
    (hv : vi = true)
    (hp : (vi && pj) = (vj && pi))
    (hq : (vi && qj) = (vj && qi)) :
    (pi && qj) = (pj && qi) := by
  subst vi
  cases vj <;> cases pi <;> cases pj <;> cases qi <;> cases qj <;> simp_all
-- If only the other endpoint changes then this endpoint itself vanishes.
theorem zeroEnd (vi vj pi pj : Bool) (hv : vi = false) (hw : vj = true)
    (hp : (vi && pj) = (vj && pi)) : pi = false := by
  subst vi; subst vj; simpa using hp.symm

-- Abstract accounting after the disjointness argument.
theorem packing (h d k matching : Nat)
    (disjoint : 6*h ≤ matching) (trace : d ≤ k+h) :
    d ≤ k+matching/6 := by omega
#print axioms inactive
#print axioms zeroEnd
#print axioms packing
end Last
