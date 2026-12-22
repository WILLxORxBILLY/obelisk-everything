import Std

/-!
# Adaptive questions on the four-state slice

The answer is sampled before the update. These are the coordinates of
`change-question/After.lean` lines 12–27 and `change-question/Word.lean`
lines 46–48. The global polarity ambiguity is the single common bit in
`change-question/Optimal.lean` lines 13–18. Here the machine is given
and the task is to implement a prescribed update of an unknown state.
Each question costs one. The sole way to change state is its update.
-/
set_option autoImplicit false

namespace WitnessQueries

abbrev State := Bool × Bool

inductive Ask where
  | X | Z | Y

open Ask

def answer : Ask → State → Bool
  | X, p => p.1
  | Z, p => p.2
  | Y, p => p.1 ^^ p.2

def step : Ask → State → State
  | X, p => (p.1, !p.2)
  | Z, p => (!p.1, p.2)
  | Y, p => (!p.1, !p.2)

def root (p : State) : State := (!p.1, p.2 ^^ p.1)
def partner (p : State) : State := (p.1, !p.2)

theorem square (p : State) : root (root p) = partner p := by
  rcases p with ⟨x,k⟩
  cases x <;> cases k <;> rfl

def word : List Ask → State → State
  | [], p => p
  | q :: qs, p => word qs (step q p)

theorem parallel (qs : List Ask) (p t : State) :
    ((word qs p).2 ^^ (word qs t).2) = (p.2 ^^ t.2) := by
  induction qs generalizing p t with
  | nil => rfl
  | cons q qs ih =>
    rw [word, word, ih]
    rcases p with ⟨x,k⟩
    rcases t with ⟨y,l⟩
    cases q <;> cases k <;> cases l <;> rfl

theorem no_fixed_word (qs : List Ask) : ¬ ∀ p, word qs p = root p := by
  intro h
  have eq := parallel qs (false,false) (true,false)
  rw [h,h] at eq
  contradiction

/-- A strategy sees only its report history, newest first. It can stop
early. The budget enforces stopping even if another question is requested.
For a deterministic strategy its past questions are already determined
by this history, since all earlier histories are its suffixes. -/
abbrev Strategy := List Bool → Option Ask
abbrev View := List Bool → List Bool

/-- A first report carries no information. A fixed padding bit records
that the first question has been asked. Every later report is the
disagreement of successive answers. -/
def relative : View
  | [] => []
  | [ _ ] => [false]
  | a :: b :: rest => (a ^^ b) :: relative (b :: rest)

def run (view : View) (policy : Strategy) (polarity : Bool) :
    Nat → List Bool → State → State
  | 0, _, p => p
  | n+1, history, p =>
    match policy (view history) with
    | none => p
    | some q => run view policy polarity n
        ((answer q p ^^ polarity) :: history) (step q p)

def realizes (view : View) (policy : Strategy) (polarity : Bool) (n : Nat) :=
  ∀ p, run view policy polarity n [] p = root p

def absolutePlan : Strategy
  | [] => some X
  | [x] => some (if x then Z else Y)
  | _ => none

def relativePlan : Strategy
  | [] => some Z
  | [_] => some Y
  | [different,_] => some (if different then Y else Z)
  | _ => none

theorem absolute_two : realizes id absolutePlan false 2 := by
  rintro ⟨x,k⟩
  cases x <;> cases k <;> rfl

theorem relative_three (polarity : Bool) :
    realizes relative relativePlan polarity 3 := by
  rintro ⟨x,k⟩
  cases polarity <;> cases x <;> cases k <;> rfl

theorem absolute_min (policy : Strategy) (polarity : Bool) (n : Nat)
    (h : realizes id policy polarity n) : 2 ≤ n := by
  match n with
  | 0 => exact (no_fixed_word [] h).elim
  | 1 =>
    cases e : policy [] with
    | none => exact (no_fixed_word [] (by simpa [realizes,run,e,word] using h)).elim
    | some q => exact (no_fixed_word [q] (by simpa [realizes,run,e,word] using h)).elim
  | _+2 => omega

theorem relative_min (policy : Strategy) (polarity : Bool) (n : Nat)
    (h : realizes relative policy polarity n) : 3 ≤ n := by
  match n with
  | 0 => exact (no_fixed_word [] h).elim
  | 1 =>
    cases e : policy [] with
    | none => exact (no_fixed_word [] (by simpa [realizes,run,relative,e,word] using h)).elim
    | some q => exact (no_fixed_word [q] (by simpa [realizes,run,relative,e,word] using h)).elim
  | 2 =>
    cases e : policy [] with
    | none => exact (no_fixed_word [] (by simpa [realizes,run,relative,e,word] using h)).elim
    | some q =>
      cases f : policy [false] with
      | none =>
        exact (no_fixed_word [q] (by simpa [realizes,run,relative,e,f,word] using h)).elim
      | some r =>
        exact (no_fixed_word [q,r] (by simpa [realizes,run,relative,e,f,word] using h)).elim
  | _+3 => omega

end WitnessQueries

#print axioms WitnessQueries.no_fixed_word
#print axioms WitnessQueries.absolute_two
#print axioms WitnessQueries.absolute_min
#print axioms WitnessQueries.relative_three
#print axioms WitnessQueries.relative_min
