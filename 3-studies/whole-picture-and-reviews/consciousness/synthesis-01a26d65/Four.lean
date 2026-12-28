import Obelisk.Recovery
set_option autoImplicit false
namespace Four
-- Each pair is (left,right). A score of 7 means the first 7 steps all passed.
-- The independent calculation verifies the two unbounded entries separately.
abbrev Pair := Bool × Bool
local instance (P : Pair → Prop) [DecidablePred P] : Decidable (∀ a, P a) :=
  decidable_of_iff (∀ i j : Bool, P (i,j)) ⟨fun h a => h a.1 a.2, fun h i j => h (i,j)⟩
def score (x a : Pair) : Nat :=
  if x.1 == x.2 then
    if x == a then 7 else if a.1 == a.2 then 2 else 3
  else if a == (x.2,x.1) then 6 else 3

def danger (x : Pair) := score x (false,false) == 2
def best (x : Pair) : Pair := (x.2,x.1)
def oddSide (x : Pair) : Bool := x.1 ^^ x.2
def branch (x : Pair) : Bool := x.1 || x.2
def right (x : Pair) : Nat := if x.2 then 441 else if x.1 then 41 else 48
def centralTwo (x : Pair) : Nat := if branch x then 9 else 0
def centralThree (x : Pair) : Nat :=
  match x with
  | (false,false) => 33
  | (false,true) => 50
  | (true,false) => 19
  | (true,true) => 51

theorem horizons : ∀ x : Pair,
    danger x = (x.1 && x.2) ∧
    danger x = (branch x ^^ oddSide x) ∧
    (x.1 ^^ oddSide x,x.2 ^^ oddSide x) = best x ∧
    (∀ a : Pair, a ≠ best x → score x a < score x (best x)) := by decide

def Reads {X Y Z : Type} (r : X → Y) (t : X → Z) :=
  ∃ d : {y // ∃ a, r a = y} → Z, ∀ a, d ⟨r a,a,rfl⟩ = t a

theorem right_minimum {Y : Type} (s : Pair → Y) :
    Reads (fun x => (right x,s x)) danger ↔ s (false,true) ≠ s (true,true) := by
  unfold Reads
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    exact (by decide : danger (false,true) ≠ danger (true,true))
      (h _ _ (Prod.ext rfl e))
  · intro h x y eq
    have k : ∀ a b : Pair, right a = right b → danger a ≠ danger b →
        (a = (false,true) ∧ b = (true,true)) ∨ (b = (false,true) ∧ a = (true,true)) := by decide
    by_cases e : danger x = danger y
    · exact e
    have hs : s x = s y := congrArg Prod.snd eq
    rcases k x y (congrArg Prod.fst eq) e with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
    · exact (h hs).elim
    · exact (h hs.symm).elim

theorem right_achieves : Reads (fun x => (right x, oddSide x)) danger :=
  (right_minimum oddSide).mpr (by decide)
theorem radius_two_fails : ¬ Reads centralTwo danger := by
  intro h
  exact (by decide : danger (false,true) ≠ danger (true,true))
    ((Obelisk.recovery_iff_constant_on_fibres centralTwo danger).mp h _ _ rfl)
theorem radius_three : Reads centralThree best := by
  apply (Obelisk.recovery_iff_constant_on_fibres centralThree best).mpr
  decide
theorem optimal_record {Y : Type} (s : Pair → Y) :
    Reads s best ↔ (∀ x y, s x = s y → x = y) := by
  unfold Reads
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h x y eq
    exact (by decide : ∀ a b : Pair, best a = best b → a = b) x y (h x y eq)
  · intro h x y eq
    exact congrArg best (h x y eq)
#print axioms horizons
#print axioms right_minimum
#print axioms right_achieves
#print axioms radius_two_fails
#print axioms radius_three
#print axioms optimal_record
end Four
