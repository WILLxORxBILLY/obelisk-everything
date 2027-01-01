import Descent

/- Comparing supplied actions, finding any safe action on a cell, and enacting
   an action are different demands. This module keeps their quantifiers separate. -/
namespace Derive
variable {A R X : Type} (move : A → X → Option X) [DecidableEq R] (code : X → R)

-- A candidate consists of one command and one next code. A returned payload can
-- be included in the next code if it is a required output.
def common (r : R) (candidate : A × R) :=
  ∀ x, code x = r → (move candidate.1 x).map code = some candidate.2

variable (bank : List X) (menu : List (A × R))
def acceptable (r : R) (candidate : A × R) : Bool :=
  bank.all fun x => decide (code x = r → (move candidate.1 x).map code = some candidate.2)

def first (r : R) := menu.find? (acceptable move code bank r)

theorem criterion (all : ∀ x, x ∈ bank) (r : R) (p : A × R) :
    acceptable move code bank r p = true ↔ common move code r p := by
  simp only [acceptable, List.all_eq_true,decide_eq_true_eq,common]
  exact ⟨fun h x => h x (all x),fun h x _ => h x⟩

theorem sound (all : ∀ x, x ∈ bank) (r : R) (p : A × R)
    (selected : first move code bank menu r = some p) :
    p ∈ menu ∧ common move code r p := by
  have s := List.find?_some selected
  exact ⟨List.mem_of_find?_eq_some selected,(criterion move code bank all r p).mp s⟩

theorem complete (all : ∀ x, x ∈ bank) (r : R) :
    first move code bank menu r = none ↔ ∀ p ∈ menu, ¬ common move code r p := by
  simp only [first,List.find?_eq_none,criterion move code bank all]

-- A supplied common choice can carry the record through arbitrarily many steps
-- whenever it exists at every reachable nonterminal class. Full reuse supports
-- every offer. This example has a common choice and still fails full reuse.
def two (a x : Bool) : Option Bool :=
  if a && !x then none else some x

theorem less :
    (∀ x, first two (fun _ => ()) [false,true] [(true,()),(false,())]
      ((fun _ : Bool => ()) x) = some (false,())) ∧
    ¬ consistent two (fun _ => ()) := by
  constructor
  · intro x
    rfl
  · intro h
    have bad := h false true rfl true
    contradiction

end Derive
#print axioms Derive.criterion
#print axioms Derive.sound
#print axioms Derive.complete
#print axioms Derive.less

namespace Derive
variable {A X R : Type} (move : A → X → Option X)

-- An unissued request is represented by none. A denial is a different event.
-- The progress assumption excludes the unissued case exactly when supplied.
def allowed (progress : Prop) (x : X) : Option A → Prop
  | none => ¬ progress
  | some a => ∃ y, move a x = some y

theorem forceLetter (progress : Prop) (x : X) (a : A) (possible : ∃ y, move a x = some y) :
    (allowed move progress x (some a) ∧ ∀ choice, allowed move progress x choice → choice = some a)
    ↔ progress ∧ ∀ b y, move b x = some y → b = a := by
  constructor
  · rintro ⟨_,h⟩
    refine ⟨Classical.byContradiction (fun no => ?_),?_⟩
    · exact (by cases h none no)
    · exact fun b y yes => Option.some.inj (h (some b) ⟨y,yes⟩)
  · rintro ⟨progressNow,only⟩
    refine ⟨possible,?_⟩
    rintro (_|b) ok
    · exact False.elim (ok progressNow)
    · obtain ⟨y,p⟩ := ok
      exact congrArg some (only b y p)

-- Once action is required, even the next record may be forced without the letter.
-- Their ambiguity is measured by different fibres.
theorem forceRecord (code : X → R) (x : X) (r : R)
    (one : ∃ a y, move a x = some y ∧ code y = r) :
    (∀ a y, move a x = some y → code y = r) ↔
    ∀ a y b z, move a x = some y → move b x = some z → code y = code z := by
  constructor
  · exact fun h a y b z p q => (h a y p).trans (h b z q).symm
  · intro h a y p
    obtain ⟨b,z,q,eq⟩ := one
    exact (h a y b z p q).trans eq

-- A trace relation, with no added primitive or dynamics. If no command is
-- required, a world in which every finite prefix remains still is compatible.
def compatible (x : X) (choice : Option A) (y : X) : Prop :=
  match choice with
  | none => y = x
  | some a => move a x = some y

theorem stopped (x : X) (a : A) (y : X) (ok : move a x = some y) :
    (∃ world : Nat → X, world 0 = x ∧ ∀ k, compatible move (world k) none (world (k+1))) ∧
    compatible move x (some a) y ∧
    ¬ (∀ choice z, compatible move x choice z → choice = some a) := by
  exact ⟨⟨fun _ => x,rfl,fun _ => rfl⟩,ok,fun h => (by cases h none x rfl)⟩

-- Reordering permission changes the first candidate but not either legality test.
def twoWays (_ : Bool) (_ : Unit) : Option Unit := some ()
theorem orderIsExtra :
    first twoWays id [()] [(true,()),(false,())] () = some (true,()) ∧
    first twoWays id [()] [(false,()),(true,())] () = some (false,()) ∧
    (∀ a y, twoWays a () = some y → y = ()) ∧
    ¬ (∀ a y, twoWays a () = some y → a = true) := by
  exact ⟨rfl,rfl,fun _ _ _ => rfl,fun h => Bool.noConfusion (h false () rfl)⟩

end Derive
#print axioms Derive.forceLetter
#print axioms Derive.forceRecord
#print axioms Derive.stopped
#print axioms Derive.orderIsExtra
