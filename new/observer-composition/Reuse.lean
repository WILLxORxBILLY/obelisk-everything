import Std

/- Finite cells used in the exchangeable preparation argument. -/
namespace Reuse
abbrev Row := Bool × Bool × Bool × Bool × Bool
def mono (a b c : Bool) : Nat := if a = b ∧ b = c then 1 else 0
def hits (r : Row) : Nat :=
  let (a,b,c,d,e) := r
  mono a b c + mono a b d + mono a b e + mono a c d + mono a c e +
  mono a d e + mono b c d + mono b c e + mono b d e + mono c d e
def wt (r : Row) : Nat :=
  let (a,b,c,d,e) := r
  a.toNat + b.toNat + c.toNat + d.toNat + e.toNat

theorem costs : ∀ a b c d e : Bool,
    let r : Row := (a,b,c,d,e)
    (hits r = 1 ↔ wt r = 2 ∨ wt r = 3) ∧
    (hits r = 1 ∨ hits r = 4 ∨ hits r = 10) := by decide

-- Pick the triple 012. Every other triple is a relabeling.
theorem determined : ∀ a b c d e : Bool,
    hits (a,b,c,d,e) = 1 → mono a b c = 1 →
    (b = a ∧ c = a ∧ d = !a ∧ e = !a) := by decide

-- In a finite block, changing the unrestricted sign toggles block parity
-- and preserves any fixed prefix and suffix.
def parity (w : List Bool) : Bool := w.foldr xor false
theorem toggle (pre post : List Bool) (b : Bool) :
    parity (pre ++ ((!b) :: post)) = !(parity (pre ++ (b :: post))) := by
  have law (x y : Bool) : xor x (!y) = !(xor x y) := by cases x <;> cases y <;> rfl
  induction pre with
  | nil =>
    change xor (!b) (parity post) = !(xor b (parity post))
    cases b <;> cases parity post <;> rfl
  | cons x xs ih =>
    change xor x (parity (xs ++ ((!b) :: post))) = !(xor x (parity (xs ++ (b :: post))))
    rw [ih, law]

#print axioms costs
#print axioms determined
#print axioms toggle
end Reuse
