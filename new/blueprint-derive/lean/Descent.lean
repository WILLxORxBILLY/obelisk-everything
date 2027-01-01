import Closure

/- A visible denial sink is used for refinement. The service can instead return
   denial and stay in the current state. Both conventions give the same tests. -/
namespace Derive

variable {X A O R : Type} (view : X → O) (move : A → X → Option X)

def lift (a : A) (x : Option X) := x.bind (move a)

def same (x y : X) :=
  future (Option.map view) (lift move) (some x) (some y)

def answers (x : X) : List A → List (Option O)
  | [] => []
  | a::t => (move a x).map view :: answers ((move a x).getD x) t

theorem sinkRetry (x y : X) :
    same view move x y ↔ view x = view y ∧
    ∀ w, answers view move x w = answers view move y w := by
  have current : ∀ u v, same view move u v → view u = view v := by
    intro u v h
    exact Option.some.inj (h [])
  constructor
  · intro h
    refine ⟨current x y h,?_⟩
    intro w
    induction w generalizing x y with
    | nil => rfl
    | cons a t ih =>
      have next := ((derivative _ _ _ _).1 h).2 a
      have first := next []
      cases p : move a x <;> cases q : move a y <;>
        simp [answers,run,lift,p,q] at first next ⊢
      · exact ih x y h
      · exact ⟨first,ih _ _ next⟩
  · rintro ⟨h,s⟩ w
    induction w generalizing x y with
    | nil => exact congrArg some h
    | cons a t ih =>
      have all := fun u => s (a::u)
      cases p : move a x <;> cases q : move a y <;>
        simp [answers,run,lift,p,q] at all ⊢
      exact ih _ _ (all []).1 (fun t => (all t).2)

-- An accepted zero-effect contact and denied repeat separate equal payloads at depth one.
theorem stationarySplit {x y : X} {a : A}
    (eq : view x = view y) (contact : move a x = some y) (repeatDenied : move a y = none) :
    depth (Option.map view) (lift move) 0 (some x) (some y) ∧
    ¬ depth (Option.map view) (lift move) 1 (some x) (some y) := by
  refine ⟨(now _ _ _ _).2 (congrArg some eq),?_⟩
  intro h
  have b := h [a] (by simp)
  simp [run,lift,contact,repeatDenied] at b

def consistent (code : X → R) :=
  ∀ x y, code x = code y → ∀ a, (move a x).map code = (move a y).map code

theorem necessary (code : X → R) (preserve : ∀ x y, code x = code y → view x = view y)
    (stepOK : consistent move code) (x y : X) (eq : code x = code y) :
    same view move x y := by
  apply coarsest _ _ (fun u v => u.map code = v.map code) _ _ _ _ (congrArg some eq)
  · intro a b h
    cases a <;> cases b <;> simp at h ⊢
    exact preserve _ _ h
  · intro a b h c
    cases a <;> cases b <;> simp [lift] at h ⊢
    exact stepOK _ _ h c

theorem sufficient (code : X → R) (exactly : ∀ x y, code x = code y ↔ same view move x y) :
    (∀ x y, code x = code y → view x = view y) ∧ consistent move code := by
  constructor
  · intro x y h
    exact Option.some.inj (((exactly x y).1 h) [])
  · intro x y h a
    have next := ((derivative _ _ _ _).1 ((exactly x y).1 h)).2 a
    have first := next []
    cases p : move a x <;> cases q : move a y <;>
      simp [run,lift,p,q] at first next ⊢
    exact (exactly _ _).2 next

-- Executable first-representative compiler. Class IDs can have any decidable representation.
variable [DecidableEq R] (code : X → R) (bank : List X)
def table (a : A) (r : R) : Option R :=
  (bank.find? (fun x => decide (code x = r))).bind (fun x => (move a x).map code)

theorem tableIff (all : ∀ x, x ∈ bank) :
    consistent move code ↔ ∀ x a, table move code bank a (code x) = (move a x).map code := by
  constructor
  · intro h x a
    unfold table
    cases e : bank.find? (fun y => decide (code y = code x)) with
    | none => exact False.elim ((List.find?_eq_none.mp e) x (all x) (by simp))
    | some y => exact h y x ((by simpa using List.find?_some e)) a
  · intro h x y p a
    rw [← h x a,p,h y a]

theorem uniqueTable (all : ∀ x, x ∈ bank) (other : A → R → Option R)
    (ok : ∀ x a, other a (code x) = (move a x).map code) :
    ∀ x a, table move code bank a (code x) = other a (code x) := by
  have h : consistent move code := by
    intro x y p a
    rw [← ok x a,p,ok y a]
  exact fun x a => ((tableIff move code bank all).mp h x a).trans (ok x a).symm

end Derive

#print axioms Derive.sinkRetry
#print axioms Derive.stationarySplit
#print axioms Derive.necessary
#print axioms Derive.sufficient
#print axioms Derive.tableIff
#print axioms Derive.uniqueTable
