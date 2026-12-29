import Endpoint

/-! A single observed double and silent tests can replace preservation.
No injectivity of the raw action or its quotient is assumed here. -/
namespace ReturnTest
open Future Net TraceNet Endpoint
set_option autoImplicit false

variable {I O : Type} [DecidableEq I] (obs : List (Edge I) → O)
abbrev Q := Future.State appendStep obs
def start : Q obs := record appendStep obs []
def step (a : Edge I) : Q obs → Q obs := shift appendStep obs [a]

omit [DecidableEq I] in
theorem eq_start (u : List (Edge I)) :
    record appendStep obs u = start obs ↔ Same appendStep obs u [] :=
  record_eq _ _ _ _

theorem move (h : Cross appendStep obs) (a b : Edge I) (s : Q obs) :
    step obs a (step obs b s) = step obs (act a b) (step obs a s) :=
  Quotient.inductionOn s fun x => (record_eq appendStep obs _ _).mpr (h a b x)

omit [DecidableEq I] in
theorem names (r : Unordered appendStep obs) (a : Edge I) (s : Q obs) :
    step obs (rev a) s = step obs a s :=
  Quotient.inductionOn s fun x => (record_eq appendStep obs _ _).mpr (r a x)

def Fix (a : Edge I) := step obs a (start obs) = start obs
def Back (a : Edge I) := step obs a (step obs a (start obs)) = start obs

omit [DecidableEq I] in
theorem twice (a : Edge I) (f : Fix obs a) : Back obs a := by
  unfold Back
  rw [show step obs a (start obs) = start obs from f,f]

theorem transport (h : Cross appendStep obs) (a b : Edge I)
    (p : Fix obs a) (q : Fix obs b) : Fix obs (act a b) := by
  have t := move obs h a b (start obs)
  unfold Fix at *
  rw [q,p] at t
  exact t.symm

theorem carry_back (h : Cross appendStep obs) (a b : Edge I)
    (p : Fix obs a) (q : Back obs b) : Back obs (act a b) := by
  have t := congrArg (step obs a) q
  change step obs a (step obs b (step obs b (start obs))) = step obs a (start obs) at t
  rw [move obs h,move obs h a b,p] at t
  exact t

/-- A square commutes past every letter. Every raw state is a prefix. -/
theorem everywhere (h : Cross appendStep obs) (a : Edge I) (p : Back obs a)
    (s : Q obs) : step obs a (step obs a s) = s := by
  refine Quotient.inductionOn s ?_
  intro w
  change step obs a (step obs a (record appendStep obs w)) = record appendStep obs w
  generalize hr : w.reverse = u
  rw [show w = u.reverse by simp [← hr]]
  clear hr w
  induction u with
  | nil => exact p
  | cons b u ih =>
    rw [List.reverse_cons]
    change step obs a (step obs a (step obs b (record appendStep obs u.reverse))) =
      step obs b (record appendStep obs u.reverse)
    rw [move obs h a b,move obs h a (act a b),Net.twice,ih]

theorem survival (h : Cross appendStep obs) (backs : ∀ a, Back obs a) :
    ∀ a, Keeps appendStep obs [a] := by
  intro a
  apply (keeps_iff_injective _ _ _).mpr
  intro x y eq
  have g := congrArg (step obs a) eq
  exact (everywhere obs h a (backs a) x).symm.trans
    (g.trans (everywhere obs h a (backs a) y))

theorem criterion (e : Edge I) (r : Unordered appendStep obs) :
    (Cross appendStep obs ∧ (∀ a, Match e [a] [] → Fix obs a) ∧ ∀ a, Back obs a) ↔
       ∀ u w, Match e u w → obs u = obs w := by
  constructor
  · rintro ⟨h,f,b⟩
    exact (exact_test e obs r (survival obs h b)).mp
      ⟨h,fun a p => (eq_start obs [a]).mp (f a p)⟩
  · intro endpoint
    have all (u w : List (Edge I)) (m : Match e u w) : Same appendStep obs u w := by
      intro t
      simp only [row,append_run]
      apply endpoint
      unfold Match
      simp only [run_append]
      rcases m with ⟨i,j⟩ | ⟨i,j⟩
      · exact .inl ⟨congrArg _ i,congrArg _ j⟩
      · exact .inr ⟨congrArg _ i,congrArg _ j⟩
    refine ⟨?_,fun a p => (eq_start obs [a]).mpr (all _ _ p),fun a =>
      (eq_start obs [a,a]).mpr (all _ _ (.inl ⟨inv a e.i,inv a e.j⟩))⟩
    intro a b x
    apply all
    left
    have c (i : I) : run swap (appendStep a (appendStep b x)) i =
        run swap (appendStep (act a b) (appendStep a x)) i := by
      simp only [appendStep,run_append]
      exact crossed _ _ _
    exact ⟨c _,c _⟩

#print axioms move
#print axioms names
#print axioms twice
#print axioms transport
#print axioms carry_back
#print axioms everywhere
#print axioms survival
#print axioms criterion
end ReturnTest
