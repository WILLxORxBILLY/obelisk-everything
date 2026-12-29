import Future

/-! F19 on profiles and F21 on a trace of the original comparison answers.
Words are chronological. The extra coordinate is a fold of the answers,
never an argument of a comparison or a choice of which turn to perform. -/
namespace Encounter
open Future
set_option autoImplicit false

structure Frame (V : Type) where
  B : V → V → Bool
  T : V → V → V
  sym : ∀ x y, B x y = B y x
  self : ∀ x, B x x = false
  meet : ∀ x a, B x a = true → T a x = T x a
  fixed : ∀ x a, B x a = false → T a x = x
  inv : ∀ a x, T a (T a x) = x
  linear : ∀ x y a, B (T a x) y = (B x y ^^ (B x a && B a y))
  both : ∀ x y a, B (T a x) (T a y) = B x y
  cross : ∀ x y a, T a (T y x) = T (T a y) (T a x)

namespace Frame
variable {V O : Type} (F : Frame V)

def logStep (a : V) (s : V × Bool) := (F.T a s.1, s.2 ^^ F.B s.1 a)
def left (a y : V) := [y,a]
def right (a y : V) := [a,F.T a y]
def parity (x : V) (w : List V) := (run F.logStep w (x,false)).2

theorem profile (a y x : V) (t : List V) :
    run F.T (left a y ++ t) x = run F.T (F.right a y ++ t) x := by
  rw [run_append,run_append]
  exact congrArg (run F.T t) (F.cross x y a)

theorem silent (a : V) (s : V × Bool) (h : F.B s.1 a = false) : F.logStep a s = s := by
  simp [logStep,F.fixed _ _ h,h]

theorem twice (a : V) (s : V × Bool) : F.logStep a (F.logStep a s) = s := by
  simp [logStep,F.inv,F.linear,F.self]

theorem undo (w : List V) (s : V × Bool) :
    run F.logStep w.reverse (run F.logStep w s) = s := by
  induction w generalizing s with
  | nil => rfl
  | cons a w ih =>
    rw [List.reverse_cons,run_append]
    change F.logStep a (run _ w.reverse (run F.logStep w (F.logStep a s))) = s
    rw [ih,F.twice]

theorem keeps (v : V × Bool → O) (w : List V) : Keeps F.logStep v w := by
  rintro x y ⟨t,h⟩
  refine ⟨w.reverse ++ t,?_⟩
  simpa only [row,run_append,F.undo] using h

theorem split (x : V) (r : Bool) (w : List V) :
    run F.logStep w (x,r) = (run F.T w x,r ^^ F.parity x w) := by
  induction w generalizing x r with
  | nil => simp [parity,run]
  | cons a w ih =>
    change run F.logStep w (F.T a x,r ^^ F.B x a) =
      (run F.T w (F.T a x),r ^^ (run F.logStep w (F.T a x,false ^^ F.B x a)).2)
    rw [ih,ih _ (false ^^ _)]
    simp

theorem append (x : V) (w t : List V) :
    F.parity x (w ++ t) = (F.parity x w ^^ F.parity (run F.T w x) t) := by
  unfold parity
  rw [run_append,F.split x false,F.split (run F.T w x)]
  rfl

/-- Exact discrepancy. It is unchanged by the common continuation. -/
theorem defect (a y x : V) (t : List V) :
    (F.parity x (left a y ++ t) ^^ F.parity x (F.right a y ++ t)) =
      (F.B x y && F.B y a) := by
  rw [F.append,F.append]
  have endEq : run F.T (left a y) x = run F.T (F.right a y) x := F.cross x y a
  rw [endEq]
  have l : F.parity x (left a y) = (F.B x y ^^ F.B (F.T y x) a) := by
    change ((false ^^ F.B x y) ^^ _) = _
    rw [Bool.false_xor]
    rfl
  have u : F.parity x (F.right a y) = (F.B x a ^^ F.B (F.T a x) (F.T a y)) := by
    change ((false ^^ F.B x a) ^^ _) = _
    rw [Bool.false_xor]
    rfl
  rw [l,u,F.linear,F.both]
  exact (show ∀ p q b t : Bool,
    ((p ^^ (q ^^ (p && b)) ^^ t) ^^ (q ^^ p ^^ t)) = (p && b) by decide) _ _ _ _

theorem future_iff (a y x : V) :
    (∀ t, F.parity x (left a y ++ t) = F.parity x (F.right a y ++ t)) ↔
    (F.B x y && F.B y a) = false := by
  constructor
  · intro h
    rw [← F.defect a y x [],h,Bool.xor_self]
  · intro h t
    exact (show ∀ p q : Bool, (p ^^ q) = false → p = q by decide)
      _ _ ((F.defect a y x t).trans h)

theorem no_actor_correction (a y : V) (act : F.B y a = true) :
    ¬ ∃ bit, ∀ x, (F.parity x (left a y) ^^ F.parity x (F.right a y)) = bit := by
  rintro ⟨bit,h⟩
  have e := (F.defect a y a []).symm.trans ((h a).trans
    ((h y).symm.trans (F.defect a y y [])))
  rw [F.sym a y,act,F.self] at e
  contradiction

/-- Adjacent Artin braid also holds on the bit. -/
theorem braid (a y : V) (h : F.B y a = true) (s : V × Bool) :
    run F.logStep [a,y,a] s = run F.logStep [y,a,y] s := by
  have eq : F.T a y = F.T y a → F.T a (F.T y (F.T a s.1)) = F.T y (F.T a (F.T y s.1)) := by
    intro t
    rw [F.cross (F.T a s.1),F.inv,F.cross (F.T y s.1),F.inv,t]
  have symm := (F.sym a y).trans h
  have active : F.T a y = F.T y a := by
    exact F.meet y a h
  apply Prod.ext
  · exact eq active
  · simp only [run,List.foldl_cons,List.foldl_nil,logStep,F.linear,h,symm,F.self]
    cases F.B s.1 a <;> cases F.B s.1 y <;> cases s.2 <;> rfl

#print axioms profile
#print axioms silent
#print axioms twice
#print axioms undo
#print axioms keeps
#print axioms split
#print axioms append
#print axioms defect
#print axioms future_iff
#print axioms no_actor_correction
#print axioms braid
end Frame
end Encounter
