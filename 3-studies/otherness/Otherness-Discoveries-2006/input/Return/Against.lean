import Fit

/-! The two observations in the replay proof are independent.
Both rivals immediately repeat the same answer to a repeated question. -/
namespace ChangeQuestion.Against
open Return Triangle Fit
open ObeliskV6.Cocycles.Z2xZ2 ObeliskV6.Bridges.RefinementTable
set_option autoImplicit false

def reset : Machine Bool Bool where
  answer q s := q && s
  step q s := q && s

theorem collapsed (v : List Bool) : go reset false v = false := by
  induction v with
  | nil => rfl
  | cons q v ih => simp [go,reset] at *; exact ih

theorem no_stability :
    (∀ q s, reset.answer q (reset.step q s) = reset.answer q s) ∧
    Coherent reset true ∧ ¬ Stable reset true ∧ ¬ Record.Back reset true := by
  refine ⟨by decide,fun u => ?_,?_,?_⟩
  · have all : ∀ p i j k, xor (last reset p i j) (last reset p j k) = last reset p i k := by decide
    exact all _
  · intro st
    exact (by decide : outer reset false true false ≠ outer reset true true false)
      (st [false] true false)
  · intro back
    obtain ⟨v,h⟩ := back [false]
    change Record.Same reset (go reset false v) true at h
    rw [collapsed] at h
    exact (by decide : diff reset false true false ≠ diff reset true true false)
      (h [true,false] [] true false [] rfl)

/-- The entry state uses a separate reference for each first question.
Only the active names are available. -/
inductive Ask | X | Z | Y deriving DecidableEq
open Ask
def label : Ask → G | X => gX | Z => gZ | Y => gXZ
def initial : Ask → G | X => gX | _ => zero
def entry : Machine Ask (Option G) where
  answer q s := chiB (label q) (s.getD (initial q))
  step q s := some (add (s.getD (initial q)) (label q))

theorem tail (p : G) (u : List Ask) :
    go entry (some p) u = some (go (native label) p u) := by
  induction u generalizing p with
  | nil => rfl
  | cons q u ih => exact ih (add p (label q))

theorem fits (w : List Ask) : ∃ p, Agrees entry (native label) none p w := by
  cases w with
  | nil => exact ⟨zero,by intro u i j v e; simp at e⟩
  | cons q w =>
    refine ⟨initial q,?_⟩
    intro u i j v e
    cases u with
    | nil =>
      have a : q = i := (List.cons.inj e).1
      subst i
      rfl
    | cons a u =>
      have eq : q = a := (List.cons.inj e).1
      subst a
      change diff entry (go entry (some (add (initial q) (label q))) u) i j = _
      rw [tail]
      rfl

theorem no_coherence :
    (∀ q s, entry.answer q (entry.step q s) = entry.answer q s) ∧
    Stable entry none ∧ ¬ Coherent entry none ∧ ¬ Record.Back entry none ∧
    ¬ ∃ p, ∀ w, Agrees entry (native label) none p w := by
  have bad : ¬ Coherent entry none := by
    intro h
    exact (by decide : xor (last entry none X Z) (last entry none Z X) ≠ last entry none X X)
      (h [] X Z X)
  have iff := exact_criterion label fits
  have never := mt iff.1.mpr bad
  refine ⟨?_,automatic (B := native label) (fun t r i j =>
    (reference label t i j).1.trans (reference label r i j).1.symm) fits,
    bad,never,mt iff.2.1.mpr never⟩
  intro q s
  cases s with
  | none => cases q <;> decide
  | some p => rcases p with ⟨x,y⟩; cases q <;> cases x <;> cases y <;> decide

end ChangeQuestion.Against
#print axioms ChangeQuestion.Against.collapsed
#print axioms ChangeQuestion.Against.no_stability
#print axioms ChangeQuestion.Against.tail
#print axioms ChangeQuestion.Against.fits
#print axioms ChangeQuestion.Against.no_coherence
