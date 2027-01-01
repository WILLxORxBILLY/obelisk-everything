import Std
namespace Shift
variable {V : Type} (add : V → V → V) (b : V → V → Bool)
 (lin : ∀ p x y, b p (add x y) = (b p x ^^ b p y))
 (comm : ∀ x y, add x y = add y x)
 (assoc : ∀ x y z, add (add x y) z = add x (add y z))
 (undo : ∀ x y, add x (add x y) = y)
include lin in
theorem exposedHit (p r z : V) (hit : b p r = true) (miss : b p z = false) :
    b p (add r z) = true := by
  rw [lin, hit, miss]
  rfl
include assoc undo comm in
theorem commonShift (p r z s : V) :
    add (add p s) (add (add r s) z) = add (add p r) z := by
  rw [← assoc, assoc p s, comm r s, undo]
include assoc undo comm in
theorem distinctShift (p r z s t : V) :
    add (add p s) (add (add r t) z) = add (add p r) z ↔ s = t := by
  constructor
  · intro eq
    have h := (commonShift add comm assoc undo p r z s).trans eq.symm
    have c (a u v : V) (q : add a u = add a v) : u = v := by
      have f := congrArg (add a) q
      rwa [undo,undo] at f
    have k := c _ _ _ h
    rw [comm _ z, comm (add r t) z] at k
    exact c r _ _ (c z _ _ k)
  · rintro rfl
    exact commonShift add comm assoc undo p r z s
theorem projector (hit left right : Bool) :
    ((true ^^ left ^^ (hit && right)) && hit) = (hit && (left == right)) := by
  cases hit <;> cases left <;> cases right <;> decide
#print axioms exposedHit
#print axioms commonShift
#print axioms distinctShift
#print axioms projector
end Shift
