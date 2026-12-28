import Invariant

/-! Mere irreflexive symmetric distinction does not have the
two-color property. A three-cycle separates those hypotheses. -/
namespace ChangeQuestion.Cycle
open Return Record Triangle Factor Cut
set_option autoImplicit false

inductive Point | a | b | c deriving DecidableEq
open Point
def tick : Point → Point | a => b | b => c | c => a
def device : Machine Unit Point where
  step _ p := tick p
  answer _ p := decide (p = c)

theorem detect (p t : Point) (e : Same device p t) : p = t := by
  have one : diff device p () () = diff device t () () := e [(),()] [] () () [] rfl
  have two : diff device (tick p) () () = diff device (tick t) () () :=
    e [(),(),()] [()] () () [] rfl
  revert one two
  cases p <;> cases t <;> decide

theorem cancel (p t : Point) (w : List Unit) :
    go device p w = go device t w ↔ p = t := by
  induction w generalizing p t with
  | nil => rfl
  | cons i w ih =>
    rw [go,go,ih]
    cases i; cases p <;> cases t <;> decide

def different (u v : List Unit) : Bool := decide (go device a u ≠ go device a v)

theorem ordinary : Observable device a different ∧ Preserved different ∧
    (∀ u, different u u = false) ∧ (∀ u v, different u v = different v u) ∧
    ¬ Binary different := by
  refine ⟨?_,?_,?_,?_,?_⟩
  · intro u v p q h g
    rw [different,different,detect _ _ h,detect _ _ g]
  · intro u v w
    simp [different,Return.append,cancel]
  · intro u; simp [different]
  · intro u v; simp [different,ne_comm]
  · intro h
    have e := h [] [()] [(),()]
    exact (by decide : xor (different [] [()]) (different [()] [(),()]) ≠ different [] [(),()]) e

theorem collapse (f : Unit → Bool) (h : readable device a f) : f () = false := by
  have e := h [(),(),()] [] (same_refl _ _)
  simpa [parity] using e

theorem strict : different [] [()] = true ∧ Linked device a [] [()] ∧
    go device a [(),(),()] = a ∧ ¬ Same device (go device a [(),()]) a := by
  refine ⟨rfl,(linked_iff ..).mpr ?_,rfl,fun e => Point.noConfusion (detect _ _ e)⟩
  intro f h
  simp [parity,collapse f h]

end ChangeQuestion.Cycle
#print axioms ChangeQuestion.Cycle.detect
#print axioms ChangeQuestion.Cycle.cancel
#print axioms ChangeQuestion.Cycle.ordinary
#print axioms ChangeQuestion.Cycle.collapse
#print axioms ChangeQuestion.Cycle.strict
