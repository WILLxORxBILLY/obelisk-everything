import TraceNet

/-!
At one start test only its own silent letters. For unsigned transposition
actors with future preservation, these tests and the contextual crossings
are jointly equivalent to dependence on the final target edge alone.
-/
namespace Endpoint
open Net Future TraceNet
set_option autoImplicit false

variable {I X O : Type} [DecidableEq I]

/-- Two histories take the starting edge to the same unordered edge. -/
def Match (e : Edge I) (u w : List (Edge I)) :=
  (run swap u e.i = run swap w e.i ∧ run swap u e.j = run swap w e.j) ∨
  (run swap u e.i = run swap w e.j ∧ run swap u e.j = run swap w e.i)

variable (A : Net.Action I X) (e : Edge I) (x : X)
  (fixes : ∀ a, Match e [a] [] → A.step a x = x)

theorem own (e : Edge I) : Match e [e] [] :=
  .inr ⟨show swap e e.i = e.j by simp [swap],
        show swap e e.j = e.i by simp [swap,e.ne.symm]⟩

include fixes in
theorem pointwise (w : List (Edge I))
    (pi : run swap w e.i = e.i) (pj : run swap w e.j = e.j) : run A.step w x = x := by
  match w with
  | [] => rfl
  | a :: w =>
    by_cases m : ∃ r, swap a r ≠ r ∧ run swap (a :: w) r = r
    · obtain ⟨r,moved,back⟩ := m
      obtain ⟨t,l,s,q⟩ := A.extract r a w moved back
      rw [q e,fixes e (own e),fixes e (own e)]
      exact pointwise t ((s e.i).symm.trans pi) ((s e.j).symm.trans pj)
    · have hi : swap a e.i = e.i := Classical.byContradiction fun h => m ⟨e.i,h,pi⟩
      have hj : swap a e.j = e.j := Classical.byContradiction fun h => m ⟨e.j,h,pj⟩
      change run swap w (swap a e.i) = e.i at pi
      change run swap w (swap a e.j) = e.j at pj
      change run A.step w (A.step a x) = x
      rw [fixes a (.inl ⟨hi,hj⟩)]
      rw [hi] at pi
      rw [hj] at pj
      exact pointwise w pi pj
termination_by w.length
decreasing_by all_goals simp at * <;> omega

include fixes in
theorem loop (w : List (Edge I)) (h : Match e w []) : run A.step w x = x := by
  rcases h with ⟨p,q⟩ | ⟨p,q⟩
  · exact pointwise A e x fixes w p q
  · have hi : swap e e.i = e.j := by simp [swap]
    have hj : swap e e.j = e.i := by simp [swap,e.ne.symm]
    have pi : run swap w (swap e e.i) = e.i := by rw [hi]; exact q
    have pj : run swap w (swap e e.j) = e.j := by rw [hj]; exact p
    have a := pointwise A e x fixes (e :: w) pi pj
    change run A.step w (A.step e x) = x at a
    rwa [fixes e (own e)] at a

include fixes in
theorem equal (u w : List (Edge I)) (h : Match e u w) :
    run A.step u x = run A.step w x := by
  apply A.word_injective w.reverse
  rw [← run_append,← run_append]
  have aux (s : List (Edge I)) (k : Match e s w) : run A.step (s ++ w.reverse) x = x := by
    apply loop A e x fixes
    rcases k with ⟨p,q⟩ | ⟨p,q⟩
    · left
      rw [run_append,run_append,p,q,Net.Action.undo,Net.Action.undo]
      exact ⟨rfl,rfl⟩
    · right
      rw [run_append,run_append,p,q,Net.Action.undo,Net.Action.undo]
      exact ⟨rfl,rfl⟩
  exact (aux u h).trans (aux w (.inl ⟨rfl,rfl⟩)).symm

variable (step : Edge I → X → X) (v : X → O)

theorem at_start (names : Unordered step v) (keep : ∀ a, Keeps step v [a])
    (h : Cross step v) (silent : ∀ a, Match e [a] [] → Same step v (step a x) x)
    (u w : List (Edge I)) (m : Match e u w) :
    Same step v (run step u x) (run step w x) := by
  have q := equal (action step v names keep h) e (record step v x)
    (fun a k => (record_eq step v _ _).mpr (silent a k)) u w m
  rwa [project,project,record_eq] at q

/-- An arbitrary trace view at a fixed initial target. -/
theorem exact_test (obs : List (Edge I) → O)
    (names : Unordered appendStep obs) (keep : ∀ a, Keeps appendStep obs [a]) :
    (Cross appendStep obs ∧
      ∀ a, Match e [a] [] → Same appendStep obs [a] []) ↔
    ∀ u w, Match e u w → obs u = obs w := by
  constructor
  · rintro ⟨h,s⟩ u w p
    have q := at_start e [] appendStep obs names keep h s u w p []
    simpa only [row,append_run,List.nil_append,List.append_nil] using q
  · intro h
    constructor
    · apply (traces obs names keep).mpr
      exact fun u w _ p => h u w (.inl ⟨p e.i,p e.j⟩)
    · intro a p t
      simp only [row,append_run]
      apply h
      unfold Match
      simp only [run_append]
      rcases p with ⟨i,j⟩ | ⟨i,j⟩
      · exact .inl ⟨congrArg _ i,congrArg _ j⟩
      · exact .inr ⟨congrArg _ i,congrArg _ j⟩

#print axioms own
#print axioms pointwise
#print axioms loop
#print axioms equal
#print axioms at_start
#print axioms exact_test
end Endpoint
