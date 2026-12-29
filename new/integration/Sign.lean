import Std

/-! The two token labels refer to initial values, even after routing.
The maintained sums are the labelling paired with the sign mask and
half the mask weight modulo two. -/
namespace Sign
set_option autoImplicit false

structure Event where
  marked : Bool
  left : Bool
  right : Bool
  negL : Bool
  negR : Bool

def fire (z : Bool) (e : Event) : Bool :=
  (e.left ^^ (z && e.negL)) ^^ (e.right ^^ (z && e.negR)) ^^ (z && e.marked)

def signedOutput (z b q : Bool) : Bool := b ^^ (z && q)

def pairDelta (e : Event) := e.marked && (e.left ^^ e.right)
def halfDelta (e : Event) := e.marked && !(e.negL ^^ e.negR)

theorem toggle (z b q : Bool) (e : Event) :
    (signedOutput z b q ^^ (e.marked && fire z e)) =
    signedOutput z (b ^^ pairDelta e) (q ^^ halfDelta e) := by
  cases e with
  | mk m u v s t =>
    revert z b q m u v s t
    decide

def accum (f : Event → Bool) (x : Bool) (w : List Event) :=
  w.foldl (fun y e => y ^^ f e) x

theorem total (z : Bool) (w : List Event) (b q : Bool) :
    accum (fun e => e.marked && fire z e) (signedOutput z b q) w =
    signedOutput z (accum pairDelta b w) (accum halfDelta q w) := by
  induction w generalizing b q with
  | nil => rfl
  | cons e w ih =>
    simp only [accum, List.foldl_cons, toggle]
    exact ih _ _

theorem transfer (z x y s t : Bool) :
    ((x ^^ (z && s)) ^^ ((x ^^ (z && s)) ^^ (y ^^ (z && t)) ^^ z)) =
    (y ^^ (z && !t)) := by
  revert z x y s t
  decide

#print axioms toggle
#print axioms total
#print axioms transfer
end Sign
