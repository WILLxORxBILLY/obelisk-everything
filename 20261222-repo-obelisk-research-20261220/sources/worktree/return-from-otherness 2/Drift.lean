import Return

/-! Ordinary inequality on the integers. Reading q fixes q and shifts the
ordered complement of q forward by one place. Each update is a permutation,
but only forward updates are available as questions. The orientation belongs
to the motion. The comparison table alone does not prescribe it. -/
set_option autoImplicit false
namespace ChangeQuestion.Drift
open ChangeQuestion.Return

def other (q n : Int) : Bool := decide (q ≠ n)

def forward (q n : Int) : Int :=
  if n = q then n else if n+1 = q then n+2 else n+1

def backward (q n : Int) : Int :=
  if n = q then n else if n-1 = q then n-2 else n-1

def model : Machine Int Int := ⟨forward,other⟩

theorem distinction (q n : Int) :
    model.answer q q = false ∧ model.answer q n = model.answer n q ∧
    (model.answer q n = false ↔ q = n) := by
  simp [model,other,ne_comm]

theorem reversible (q n : Int) :
    backward q (model.step q n) = n ∧ model.step q (backward q n) = n := by
  simp only [model,forward,backward]
  grind

theorem bijective (q : Int) :
    Function.Injective (model.step q) ∧ Function.Surjective (model.step q) := by
  constructor
  · intro n m e
    rw [← (reversible q n).1,e,(reversible q m).1]
  · exact fun n => ⟨backward q n,(reversible q n).2⟩

theorem repeatable (q n : Int) :
    model.answer q (model.step q n) = model.answer q n := by
  simp only [model,other,forward]
  grind

/-- There is no preferred origin. Reflection preserves all answers but
does not preserve the update. -/
theorem translated (q n t : Int) :
    model.answer (q+t) (n+t) = model.answer q n ∧
    model.step (q+t) (n+t) = model.step q n + t := by
  simp only [model,other,forward]
  grind

theorem reflection :
    (∀ q n, model.answer (-q) (-n) = model.answer q n) ∧
    model.step (-2) (-0) ≠ -(model.step 2 0) := by
  refine ⟨?_,by decide⟩
  intros
  simp only [model,other]
  grind

theorem advances (q n : Int) :
    n ≤ model.step q n ∧ (n < model.step q n ↔ n ≠ q) := by
  simp only [model,forward]
  grind

theorem monotone_time (n : Int) (w : List Int) : n ≤ go model n w := by
  induction w generalizing n with
  | nil => exact Int.le_refl _
  | cons q w ih => exact Int.le_trans (advances q n).1 (ih _)

/-- Two distinct questions strictly advance *every* start. -/
theorem strict (q r n : Int) (ne : q ≠ r) (v : List Int) :
    n < go model n (q::r::v) := by
  have a := advances q n
  have b := advances r (model.step q n)
  have c := monotone_time (model.step r (model.step q n)) v
  simp only [go]
  by_cases h : n = q
  · have e : model.step q n = n := by simp [model,forward,h]
    omega
  · omega

/-- A two-letter test separates n from every strictly later state.
Only a disagreement bit is compared. -/
theorem separates (n m : Int) (h : n < m) :
    diff model n n (n-1) = true ∧ diff model m n (n-1) = false := by
  have e : model.step n n = n := by simp [model,forward]
  have g := (advances n m).1
  have one : model.answer (n-1) n = true := by simp [model,other]; omega
  have two : model.answer n m = true := by simp [model,other]; omega
  have three : model.answer (n-1) (model.step n m) = true := by
    change decide (n-1 ≠ model.step n m) = true
    exact decide_eq_true (by omega)
  rw [diff,diff,e,(distinction n n).1,one,two,three]
  decide

theorem observable (n m : Int) :
    (∀ q r, Agrees model model n m [q,r]) ↔ n = m := by
  constructor
  · intro h
    have e (q r : Int) : diff model n q r = diff model m q r :=
      h q r [] q r [] rfl
    by_cases lt : n < m
    · have a := separates n m lt
      have b := e n (n-1)
      simp [a.1,a.2] at b
    by_cases gt : m < n
    · have a := separates m n gt
      have b := e m (m-1)
      simp [a.1,a.2] at b
    omega
  · rintro rfl q r u i j v _
    rfl

/-- The fixed word [0,1] defeats all continuations, even when returning
only means matching every subsequent disagreement record. -/
theorem no_observable_return (n : Int) (v : List Int) :
    ¬ Agrees model model n (go model n ([0,1] ++ v)) [n,n-1] := by
  intro h
  have e : diff model n n (n-1) = diff model (go model n ([0,1] ++ v)) n (n-1) :=
    h [] n (n-1) [] rfl
  obtain ⟨a,b⟩ := separates n (go model n ([0,1] ++ v)) (strict 0 1 n (by decide) v)
  rw [a,b] at e
  contradiction

theorem no_return (n : Int) :
    ¬ Returns model n ∧
    ¬ (∀ w, ∃ v, ∀ t, Agrees model model n (go model n (w ++ v)) t) := by
  constructor
  · intro h
    obtain ⟨v,e⟩ := h [0,1]
    have a : n < go model n ([0,1] ++ v) := strict 0 1 n (by decide) v
    omega
  · intro h
    obtain ⟨v,e⟩ := h [0,1]
    exact no_observable_return n v (e _)

end ChangeQuestion.Drift
#print axioms ChangeQuestion.Drift.distinction
#print axioms ChangeQuestion.Drift.reversible
#print axioms ChangeQuestion.Drift.bijective
#print axioms ChangeQuestion.Drift.repeatable
#print axioms ChangeQuestion.Drift.translated
#print axioms ChangeQuestion.Drift.reflection
#print axioms ChangeQuestion.Drift.strict
#print axioms ChangeQuestion.Drift.observable
#print axioms ChangeQuestion.Drift.no_observable_return
#print axioms ChangeQuestion.Drift.no_return
