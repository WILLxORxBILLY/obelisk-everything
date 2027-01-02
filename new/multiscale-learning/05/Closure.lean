import Std
namespace Charge
def stored (x y t : Bool) := (x && y, (x && y) ^^ t, t)

theorem repair (x y t : Bool) :
    let w := stored x y t
    (w.1 ^^ w.2.1 = w.2.2) ∧ (w.1 ^^ w.2.2 = w.2.1) ∧ (w.2.1 ^^ w.2.2 = w.1) :=
  by decide +revert

theorem ambiguity :
    (stored false false false).2.2 = (stored true true false).2.2 ∧
    (stored false false false).1 ≠ (stored true true false).1 := by decide

-- A missing contact is an ordered pair of false flags.
def pos (v : Option Bool) : Bool × Bool :=
  match v with
  | none => (false,false)
  | some x => (!x,x)
def complete (v w : Option Bool) :=
  let a := pos v
  let b := pos w
  ((a.1 && b.1) || (a.2 && b.2), (a.1 && b.2) || (a.2 && b.1))
theorem noDefault (v w : Option Bool) :
    complete v w = pos (v.bind fun x => w.map fun y => x ^^ y) := by
  cases v with
  | none => rfl
  | some x =>
    cases w with
    | none => cases x <;> rfl
    | some y => cases x <;> cases y <;> rfl

theorem hub (a b c d : Bool) :
    ((a ^^ b) = (c ^^ d)) ↔ ∃ h : Bool, (a ^^ h) = b ∧ (c ^^ h) = d := by
  decide +revert

-- A production is forced if the initial facts have only one possible new
-- consequence and every one of the initial facts is necessary.
structure Rule (α : Type) where
  pre : α → Prop
  head : α
def Sub {α : Type} (a b : α → Prop) := ∀ x, a x → b x
def Closed {α : Type} (R : Rule α → Prop) (s : α → Prop) :=
  ∀ r, R r → Sub r.pre s → s r.head
theorem forced {α : Type} (R : Rule α → Prop) (C : (α → Prop) → α → Prop)
    (s : α → Prop) (x : α) (xs : ¬s x) (xc : C s x)
    (sound : ∀ r, R r → C r.pre r.head)
    (mono : ∀ a b, Sub a b → Sub (C a) (C b))
    (exactness : ∀ a, Closed R a → Sub (C a) a)
    (only : ∀ y, C s y → ¬s y → y = x)
    (minimal : ∀ a, Sub a s → C a x → Sub s a) :
    ∃ r, R r ∧ r.head = x ∧ Sub r.pre s ∧ Sub s r.pre := by
  apply Classical.byContradiction
  intro noRule
  apply xs
  apply exactness s _ x xc
  intro r hr hs
  apply Classical.byContradiction
  intro missing
  have er := only r.head (mono _ _ hs _ (sound r hr)) missing
  exact noRule ⟨r, hr, er, hs, minimal _ hs (er ▸ sound r hr)⟩

-- Abstract cost combining a rank bound with local signed check tariffs.
theorem lower (cs : List (Nat × Nat))
    (localCost : ∀ p ∈ cs, 12*p.1 ≤ p.2) :
    12*(cs.map Prod.fst).sum ≤ (cs.map Prod.snd).sum := by
  induction cs with
  | nil => decide
  | cons a l ih =>
    have ha := localCost a (by simp)
    have hl := ih (by intro q h; exact localCost q (by simp [h]))
    simp only [List.map_cons,List.sum_cons,Nat.mul_add]
    exact Nat.add_le_add ha hl
#print axioms repair
#print axioms ambiguity
#print axioms noDefault
#print axioms hub
#print axioms forced
#print axioms lower
end Charge
