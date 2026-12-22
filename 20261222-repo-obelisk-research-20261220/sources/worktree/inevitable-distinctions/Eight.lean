import Profile

/-! The Eight State Realization Theorem. Without universal immediate
repetition, the raw states can be exactly the profiles themselves. -/
namespace ChangeQuestion.Eight
open Return Record Conflict Boundary Graph Profile
set_option autoImplicit false

def machine : Machine I State where
  answer i p := match p with
    | .root | .empty => false
    | .first j => decide (i ≠ j)
    | .last j => decide (i = j)
  step i p := Profile.next p i

theorem path (u w : Word) : go machine (code u) w = code (u ++ w) := by
  induction w generalizing u with
  | nil => simp [go]
  | cons i w ih =>
    have e : machine.step i (code u) = code (u ++ [i]) := (advance u i).symm
    rw [go,e,ih]
    simp

theorem reaches (w : Word) : go machine .root w = code w := path [] w
theorem reachable (p : State) : go machine .root (rep p) = p :=
  (reaches _).trans (section_code _)

theorem reads : Reads Nine machine .root := by
  rw [given]
  constructor <;> decide +kernel

theorem tests (p t : State) :
    (∀ i j, diff machine p i j = diff machine t i j) → p = t := by
  cases p <;> cases t <;> decide +revert +kernel

theorem same_iff (p t : State) : Same machine p t ↔ p = t :=
  ⟨fun e => tests p t (fun i j => e [i,j] [] i j [] rfl),by rintro rfl; exact same_refl _ _⟩

theorem identified (u v : Word) :
    Same machine (go machine .root u) (go machine .root v) ↔ code u = code v := by
  rw [same_iff,reaches,reaches]

/-- The only violation of immediate repetition is asking j from the
last-j profile, where the answer goes from one to zero. -/
theorem failure (p : State) (i : I) :
    machine.answer i (machine.step i p) ≠ machine.answer i p ↔ p = .last i := by
  cases p <;> decide +revert +kernel

theorem example_failure : diff machine (go machine .root [0,1]) 1 1 = true := by decide +kernel

theorem lower {S : Type} (M : Machine I S) (s : S)
    (valid : ∀ u v, Same M (go M s u) (go M s v) ↔ code u = code v) :
    Function.Injective (fun p => go M s (rep p)) := by
  intro p t e
  change go M s (rep p) = go M s (rep t) at e
  have h := (valid (rep p) (rep t)).mp (e ▸ same_refl M _)
  simpa only [section_code] using h

end ChangeQuestion.Eight
#print axioms ChangeQuestion.Eight.path
#print axioms ChangeQuestion.Eight.reaches
#print axioms ChangeQuestion.Eight.reachable
#print axioms ChangeQuestion.Eight.reads
#print axioms ChangeQuestion.Eight.tests
#print axioms ChangeQuestion.Eight.same_iff
#print axioms ChangeQuestion.Eight.identified
#print axioms ChangeQuestion.Eight.failure
#print axioms ChangeQuestion.Eight.example_failure
#print axioms ChangeQuestion.Eight.lower
