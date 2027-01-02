import Std
namespace Relay
def nor (a b : Bool) := !(a || b)
def turn (a b t : Bool) := nor (!a) (!b) ^^ t
theorem native (a b t : Bool) :
    turn a b t = (t ^^ (a && b)) ∧ turn a b (turn a b t) = t := by decide +revert

-- All affine circuits have even rectangle parity.
inductive Aff where
  | x | y | one
  | add (a b : Aff)
def eval : Aff → Bool → Bool → Bool
  | .x, x, _ => x
  | .y, _, y => y
  | .one, _, _ => true
  | .add a b, x, y => eval a x y ^^ eval b x y
def even (f : Bool → Bool → Bool) :=
    (f false false ^^ f false true) = (f true false ^^ f true true)
theorem affine (c : Aff) : even (eval c) := by
  induction c with
  | x | y | one => rfl
  | add a b ha hb =>
    unfold even at *
    simp only [eval]
    have swap (w x y z : Bool) : ((w ^^ x) ^^ (y ^^ z)) =
        ((w ^^ y) ^^ (x ^^ z)) := by decide +revert
    rw [swap, ha, hb, swap (eval a true false)]
theorem obstruction (t : Bool) (c : Aff) : eval c ≠ fun x y => turn x y t := by
  intro h
  have e := affine c
  rw [h] at e
  cases t <;> contradiction

-- A trace semantics on completed settling windows. Transients can be arbitrary.
abbrev Trace := Nat → Bool
def settled (s : Trace) (n : Nat) (b : Bool) := ∀ j, n ≤ j → s j = b
theorem later {s : Trace} {n m : Nat} {b : Bool} (h : settled s n b) (l : n ≤ m) :
    settled s m b := fun j hj => h j (Nat.le_trans l hj)
inductive Formula where
  | atom (i : Nat)
  | gate (op : Bool → Bool → Bool) (a b : Formula)
def depth : Formula → Nat
  | .atom _ => 0
  | .gate _ a b => max (depth a) (depth b) + 1
def value (inputs : Nat → Bool) : Formula → Bool
  | .atom i => inputs i
  | .gate f a b => f (value inputs a) (value inputs b)
def valid (inputs : Nat → Bool) : Formula → Trace → Prop
  | .atom i, s => settled s 0 (inputs i)
  | .gate f a b, s => ∃ u v, valid inputs a u ∧ valid inputs b v ∧
    ∀ n x y, settled u n x → settled v n y → settled s (n+1) (f x y)
theorem closure (i : Nat → Bool) (c : Formula) (s : Trace) (h : valid i c s) :
    settled s (depth c) (value i c) := by
  induction c generalizing s with
  | atom _ => exact h
  | gate f a b ha hb =>
    obtain ⟨u,v,hu,hv,H⟩ := h
    exact H _ _ _ (later (ha u hu) (Nat.le_max_left _ _))
      (later (hb v hv) (Nat.le_max_right _ _))

def update (bit active : Bool) : Bool × Bool :=
  let y := (bit && active) && bit
  (active ^^ y, y)
theorem split (bit active : Bool) :
    update bit active = (active && !bit, active && bit) := by decide +revert

theorem delayed (a b x y : Bool) :
    (∀ t, turn a b t = turn x y t) ↔ (a && b) = (x && y) := by
  constructor
  · intro h
    have hh := h false
    rw [(native a b false).1, (native x y false).1] at hh
    cases a <;> cases b <;> cases x <;> cases y <;> exact hh
  · intro e t
    rw [(native a b t).1, (native x y t).1, e]
theorem parityFails :
    (false ^^ false) = (true ^^ true) ∧
    turn false false false ≠ turn true true false := by decide
#print axioms delayed
#print axioms parityFails
#print axioms native
#print axioms affine
#print axioms obstruction
#print axioms closure
#print axioms split
end Relay
