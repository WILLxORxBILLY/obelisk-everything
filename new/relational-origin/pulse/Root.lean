import Std
namespace Root

-- The computation is stated on a Boolean-vector presentation with
-- two cancellation identities and self-pairing invariance of a turn.
variable {V : Type} (zero : V) (add : V → V → V) (b : V → V → Bool)
def turn (a v : V) := if b a v then add v a else v
def delta (a v : V) := add (turn add b a v) v

variable (cancel : ∀ x y, add (add x y) x = y) (twice : ∀ x, add x x = zero)
include cancel twice in
theorem change (a v : V) :
    delta add b a v = if b a v then a else zero := by
  unfold delta turn
  cases b a v <;> simp [twice,cancel]

include cancel in
theorem launch (a u : V) (h : b u a = true) (g : b a u = true) :
    delta add b a (delta add b u a) = a := by
  simp [delta,turn,h,g,cancel]

include cancel in
theorem receive (a p : V) (h : b p a = true) (g : b a p = true) :
    delta add b a (delta add b p a) = a :=
  launch add b cancel a p h g

include cancel twice in
theorem multiply (a x y : V) (z : ∀ t, b zero t = false) :
    delta add b (delta add b a x) y =
    if b a x && b a y then a else zero := by
  rw [change zero add b cancel twice, change zero add b cancel twice]
  cases b a x <;> simp [z]

theorem undo (a v : V) (inv : ∀ x y, add (add x y) y = x)
    (silent : ∀ x y, b x (add y x) = b x y) :
    turn add b a (turn add b a v) = v := by
  cases h : b a v <;> simp [turn,h,silent,inv]

-- A data test cannot distinguish literal deletion of a silent letter.
theorem silentLetter (a v : V) (h : b a v = false) {R : Type} (obs : V → R) :
    obs (turn add b a v) = obs v := by simp [turn,h]

#print axioms change
#print axioms launch
#print axioms receive
#print axioms multiply
#print axioms undo
#print axioms silentLetter
end Root
