import Record

/-! The One-Future Theorem. Even a single future can force four raw states. -/
namespace ChangeQuestion.OneFuture
open Return Record
set_option autoImplicit false
abbrev X := false
abbrev Z := true
def table (i j : Bool) := (!i) && j
variable {S : Type} (M : Machine Bool S) (s : S)
def Law := ∀ w i j, diff M (go M s w) i j = table i j
def row (p : S) := (M.answer X p, M.answer Z p)

variable {M s} (h : Law M s)
include h
theorem one (u v : List Bool) : Same M (go M s u) (go M s v) := by
  intro _ w i j _ _
  rw [← Return.append,← Return.append,h,h]

theorem after (w : List Bool) (i : Bool) : row M (go M s (w ++ [i])) =
    (M.answer i (go M s w), xor (M.answer i (go M s w)) (!i)) := by
  have x := h w i X
  have z := h w i Z
  rw [Return.append,go,go,row]
  simp only [diff,table,X,Z] at x z ⊢
  generalize M.answer i (go M s w) = a at *
  generalize M.answer false (M.step i (go M s w)) = b at *
  generalize M.answer true (M.step i (go M s w)) = c at *
  revert x z; cases a <;> cases b <;> cases c <;> cases i <;> decide

def run (M : Machine Bool S) (s : S) (u : List Bool) := row M (go M s u)

theorem all (r : Bool × Bool) : ∃ w, row M (go M s w) = r := by
  let a := M.answer X s
  have p : run M s [X] = (a,!a) := by simpa [run,a,go,X] using after h [] X
  have stepZ (w : List Bool) (b : Bool) (t : (run M s w).2 = b) :
      run M s (w ++ [Z]) = (b,b) := by
    unfold run
    rw [after h]
    change (M.answer Z (go M s w)) = b at t
    simp [t,Z]
  have q : run M s [X,Z] = (!a,!a) := stepZ [X] _ (by rw [p])
  have k : run M s [X,Z,X] = (!a,a) := by
    have e : M.answer X (go M s [X,Z]) = !a := congrArg Prod.fst q
    have f := after h [X,Z] X
    rw [e] at f
    simpa [X,run] using f
  have l : run M s [X,Z,X,Z] = (a,a) := stepZ [X,Z,X] _ (by rw [k])
  have choices : r = (a,!a) ∨ r = (!a,!a) ∨ r = (!a,a) ∨ r = (a,a) := by
    cases r with
    | mk b c => cases a <;> cases b <;> cases c <;> decide
  rcases choices with e|e|e|e
  · exact ⟨_,p.trans e.symm⟩
  · exact ⟨_,q.trans e.symm⟩
  · exact ⟨_,k.trans e.symm⟩
  · exact ⟨_,l.trans e.symm⟩

theorem lower : ∃ f : Bool × Bool → S, Function.Injective f ∧ ∀ r, ∃ w, go M s w = f r := by
  let w := fun r => Classical.choose (all h r)
  refine ⟨fun r => go M s (w r),?_,fun _ => ⟨_,rfl⟩⟩
  intro r t e
  exact (Classical.choose_spec (all h r)).symm.trans
    ((congrArg (row M) e).trans (Classical.choose_spec (all h t)))

omit h
def machine : Machine Bool (Bool × Bool) where
  answer i p := if i then p.2 else p.1
  step i p := if i then (p.2,p.2) else (p.1,!p.1)

theorem upper (p : Bool × Bool) : Law machine p := by
  have a : ∀ t i j, diff machine t i j = table i j := by
    rintro ⟨a,b⟩ i j
    cases a <;> cases b <;> cases i <;> cases j <;> rfl
  exact fun _ => a _

end ChangeQuestion.OneFuture
#print axioms ChangeQuestion.OneFuture.one
#print axioms ChangeQuestion.OneFuture.after
#print axioms ChangeQuestion.OneFuture.all
#print axioms ChangeQuestion.OneFuture.lower
#print axioms ChangeQuestion.OneFuture.upper
