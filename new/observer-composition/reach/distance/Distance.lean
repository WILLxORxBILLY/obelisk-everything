import Std
set_option autoImplicit false
namespace Distance53

variable {V : Type}
abbrev Graph (V : Type) := V → V → Bool

/-- Table after a positive live F18 write into b from a.
    The diagonal is explicitly reset, and a ≠ b follows on an alternating table. -/
def hit [DecidableEq V] (G : Graph V) (a b x y : V) : Bool :=
  if x = b then
    if y = b then false else G x y ^^ G a y
  else if y = b then G x y ^^ G x a
  else G x y

def levels (G : Graph V) (f : V → Nat) : Prop :=
  ∀ x y, G x y = true → f x ≤ f y + 1 ∧ f y ≤ f x + 1

/-- Collapse levels k and k+1. -/
def shrink (k n : Nat) : Nat := if n ≤ k then n else n - 1

theorem adjacent (k a b : Nat) (h : a ≤ b + 1 ∧ b ≤ a + 1) :
    shrink k a ≤ shrink k b + 1 ∧ shrink k b ≤ shrink k a + 1 := by
  unfold shrink
  split <;> split <;> omega

theorem equalize (a b : Nat) (h : a ≤ b + 1 ∧ b ≤ a + 1) :
    shrink (min a b) a = shrink (min a b) b := by
  unfold shrink
  split <;> split <;> omega

theorem transport [DecidableEq V] (G : Graph V) (a b : V) (h : G a b = true)
    (f : V → Nat) (l : levels G f) :
    levels (hit G a b) (fun v => shrink (min (f a) (f b)) (f v)) := by
  let k := min (f a) (f b)
  have same : shrink k (f a) = shrink k (f b) := equalize _ _ (l a b h)
  have old := fun x y z => adjacent k _ _ (l x y z)
  intro x y e
  change shrink k (f x) ≤ shrink k (f y) + 1 ∧ shrink k (f y) ≤ shrink k (f x) + 1
  by_cases p : G x y = true
  · exact old x y p
  have m : G x y = false := by cases u : G x y <;> simp [u] at p ⊢
  by_cases xeq : x = b
  · subst x
    by_cases yeq : y = b
    · subst y; omega
    simp [hit, yeq, m] at e
    rw [← same]
    exact old a y e
  by_cases yeq : y = b
  · subst y
    simp [hit, xeq, m] at e
    rw [← same]
    exact old x a e
  simp [hit, xeq, yeq, m] at e

/-- Every actual trace of n effective hits gives such a derivation.
    This use of the raw algebra imposes no lower bound on physical offers. -/
inductive Moves [DecidableEq V] : Graph V → Graph V → Nat → Prop where
  | stop (G : Graph V) : Moves G G 0
  | cons {G H : Graph V} {n : Nat} (a b : V) (h : G a b = true)
      (r : Moves (hit G a b) H n) : Moves G H (n + 1)

theorem suppression [DecidableEq V] {G H : Graph V} {n : Nat} (r : Moves G H n)
    (x y : V) (e : H x y = true) (f : V → Nat) (l : levels G f) :
    f x ≤ f y + n + 1 := by
  induction r generalizing f with
  | stop G => simpa using (l x y e).1
  | cons a b h _ ih =>
    have t := ih e _ (transport _ a b h f l)
    dsimp [shrink] at t
    split at t <;> split at t <;> omega

#print axioms adjacent
#print axioms equalize
#print axioms transport
#print axioms suppression
end Distance53
