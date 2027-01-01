import Std
namespace Latch
variable {V : Type} (add : V → V → V) (b : V → V → Bool)
   (lin : ∀ p x y, b p (add x y) = (b p x ^^ b p y))
   (undo : ∀ x y, add x (add x y) = y)

def packed (x a y : V) := add x (add a y)

include undo in
theorem unpack (x a y : V) :
    add a (add x (packed add x a y)) = y := by
  simp only [packed,undo]

include lin in
theorem stable (x d u : V) (silent : b x d = false) :
    b x (add d u) = b x u := by
  rw [lin,silent]
  cases b x u <;> rfl

include lin in
theorem release (r d u : V) (both : b r d = true) (before : b r u = true) :
    b r (add d u) = false := by
  rw [lin,both,before]
  rfl

variable (Q : V → Bool) (polar : ∀ x y, Q (add x y) = ((Q x ^^ Q y) ^^ b x y))

include polar in
theorem positive (x y : V) (p : Q x = true) (q : Q y = true) (r : b x y = true) :
    Q (add x y) = true := by
  rw [polar,p,q,r]
  rfl

include polar in
theorem escape (x y : V) (p : Q x = true) (q : Q y = true) (r : b x y = false) :
    Q (add x y) = false := by
  rw [polar,p,q,r]
  rfl

-- A variable whose availability needs an actual change is enough on a completed interval.
inductive Until {S : Type} (E : S → S → Prop) : S → S → Prop
 | stay (x) : Until E x x
 | more {x y z} : E x y → Until E y z → Until E x z
theorem unpaid {S : Type} (E : S → S → Prop) (lamp : S → Bool)
    (keep : ∀ x y, E x y → lamp x = lamp y) (x y : S)
    (flip : lamp x ≠ lamp y) : ¬ Until E x y := by
  intro h
  apply flip
  clear flip
  induction h with
  | stay => rfl
  | more step _ ih => exact (keep _ _ step).trans ih
#print axioms unpack
#print axioms stable
#print axioms release
#print axioms positive
#print axioms escape
#print axioms unpaid
end Latch
