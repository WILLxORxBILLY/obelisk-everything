import Probes

/-! From crossed rows, one returning word with identity site permutation
implies preservation for every actor used in that word. -/
namespace Cover
open Net Future TraceNet ReturnTest
set_option autoImplicit false
variable {I O : Type} [DecidableEq I] (obs : List (Edge I) → O)
  (h : Cross appendStep obs)

include h in
theorem pass (w : List (Edge I)) (a : Edge I) (s : Q obs) :
    run (step obs) w (step obs a s) = step obs (run act w a) (run (step obs) w s) := by
  induction w generalizing s a with
  | nil => rfl
  | cons b w ih =>
    change run (step obs) w (step obs b (step obs a s)) =
      step obs (run act w (act b a)) (run (step obs) w (step obs b s))
    rw [move obs h,ih]

theorem ends (w : List (Edge I)) (a : Edge I) :
    (run act w a).i = run swap w a.i ∧ (run act w a).j = run swap w a.j := by
  induction w generalizing a with
  | nil => exact ⟨rfl,rfl⟩
  | cons b w ih => exact ih (act b a)

include h in
theorem identity (w : List (Edge I)) (perm : ∀ i, run swap w i = i)
    (back : run (step obs) w (start obs) = start obs) (s : Q obs) :
    run (step obs) w s = s := by
  have on_letters (a : Edge I) : run act w a = a := by
    obtain ⟨p,q⟩ := ends w a
    rw [perm] at p q
    exact (Edge.mk.injEq ..).mpr ⟨p,q⟩
  refine Quotient.inductionOn s ?_
  intro u
  change run (step obs) w (record appendStep obs u) = record appendStep obs u
  generalize hr : u.reverse = t
  rw [show u = t.reverse by simp [← hr]]
  clear hr u
  induction t with
  | nil => exact back
  | cons b u ih =>
    rw [List.reverse_cons]
    change run (step obs) w (step obs b (record appendStep obs u.reverse)) =
      step obs b (record appendStep obs u.reverse)
    rw [pass obs h,on_letters,ih]

omit [DecidableEq I] in
theorem from_start (w : List (Edge I)) :
    run (step obs) w (start obs) = record appendStep obs w := by
  have all (p u : List (Edge I)) :
      run (step obs) u (record appendStep obs p) = record appendStep obs (p ++ u) := by
    induction u generalizing p with
    | nil => rw [List.append_nil]; rfl
    | cons a u ih =>
      rw [← List.singleton_append,← List.append_assoc]
      exact ih (p ++ [a])
  exact (all [] w).trans (by simp)

include h in
theorem letters (w : List (Edge I)) (inj : Function.Injective (run (step obs) w))
    (a : Edge I) (mem : a ∈ w) : Function.Injective (step obs a) := by
  obtain ⟨p,t,e⟩ := List.append_of_mem mem
  subst w
  intro x y eq
  apply inj
  rw [run_append,run_append]
  change run (step obs) t (step obs a (run (step obs) p x)) =
    run (step obs) t (step obs a (run (step obs) p y))
  have slide (u : List (Edge I)) (s : Q obs) :
      step obs a (run (step obs) u s) = run (step obs) (u.map (act a)) (step obs a s) := by
    induction u generalizing s with
    | nil => rfl
    | cons b u ih =>
      change step obs a (run (step obs) u (step obs b s)) = _
      rw [ih,move obs h]
      rfl
  rw [slide,slide,eq]

include h in
theorem propagate (a b : Edge I) (p : Function.Injective (step obs a))
    (q : Function.Injective (step obs b)) : Function.Injective (step obs (act a b)) := by
  intro x y e
  have f := congrArg (step obs a) e
  rw [move obs h a (act a b) x,move obs h a (act a b) y,Net.twice] at f
  exact p (q f)

#print axioms pass
#print axioms ends
#print axioms identity
#print axioms from_start
#print axioms letters
#print axioms propagate
end Cover
