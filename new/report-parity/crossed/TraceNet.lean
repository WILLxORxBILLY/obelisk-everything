import Net

/-! F21 on the full set of unordered swap actors, with no bound on the view. -/
namespace TraceNet
open Future Net
set_option autoImplicit false

variable {I X O : Type} [DecidableEq I]
  (step : Edge I → X → X) (v : X → O)

/-- Reversing just the written order of the two ends names the same actor. -/
def Unordered := ∀ a x, Same step v (step (rev a) x) (step a x)

def Cross := ∀ a b x, Same step v (step a (step b x)) (step (act a b) (step a x))

def ByNet := ∀ u w : List (Edge I), u.length = w.length →
    (∀ i, run swap u i = run swap w i) → ∀ x, row step v x u = row step v x w

variable (names : Unordered step v) (keep : ∀ a, Keeps step v [a])

def action (names : Unordered step v) (keep : ∀ a, Keeps step v [a]) (h : Cross step v) : Net.Action I (Future.State step v) where
  step a := shift step v [a]
  symm a s := Quotient.inductionOn s fun x =>
    (record_eq step v _ _).mpr (names a x)
  inj a := (keeps_iff_injective step v [a]).mp (keep a)
  cross a b s := Quotient.inductionOn s fun x =>
    (record_eq step v _ _).mpr (h a b x)

theorem project (h : Cross step v) (w : List (Edge I)) (x : X) :
    run (action step v names keep h).step w (record step v x) =
    record step v (run step w x) := by
  induction w generalizing x with
  | nil => rfl
  | cons a w ih => exact ih (step a x)

theorem sufficient (fac : ByNet step v) : Cross step v := by
  intro a b x t
  have s (i : I) : run swap ([b,a] ++ t) i = run swap ([a,act a b] ++ t) i := by
    rw [run_append,run_append]
    exact congrArg (run swap t) (crossed a b i)
  exact fac _ _ (by simp) s x

include names keep in
theorem criterion : Cross step v ↔ ByNet step v := by
  refine ⟨?_,sufficient step v⟩
  intro h u w len p x
  have e := (action step v names keep h).agree u w len p (record step v x)
  rw [project,project,record_eq] at e
  exact e []

/-- A trace may itself be the raw state, even if appending a letter is
not reversible on those states. -/
def appendStep (a : Edge I) (w : List (Edge I)) := w ++ [a]

omit [DecidableEq I] in
theorem append_run (p w : List (Edge I)) : run appendStep w p = p ++ w := by
  induction w generalizing p with
  | nil => exact (List.append_nil _).symm
  | cons a w ih =>
    change run appendStep w (p ++ [a]) = _
    rw [ih,List.append_assoc]
    rfl

theorem traces (obs : List (Edge I) → O) (r : Unordered appendStep obs)
    (k : ∀ a, Keeps appendStep obs [a]) :
    Cross appendStep obs ↔ ∀ u w : List (Edge I), u.length = w.length →
      (∀ i, run swap u i = run swap w i) → obs u = obs w := by
  rw [criterion _ _ r k]
  constructor
  · intro h u w len p
    simpa only [row,append_run,List.nil_append] using h u w len p []
  · intro h u w len p x
    simp only [row,append_run]
    exact h _ _ (by simp [len]) (fun i => by rw [run_append,run_append,p])

#print axioms project
#print axioms sufficient
#print axioms criterion
#print axioms append_run
#print axioms traces
end TraceNet
