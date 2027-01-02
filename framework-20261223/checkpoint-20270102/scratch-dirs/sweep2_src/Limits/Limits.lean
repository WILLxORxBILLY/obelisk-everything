import Next
open Boundary Next
namespace Limits
variable {A : Type} (S : Space A)

theorem conservation (p h q : A) :
    S.add (S.add p q) (S.add h q) = S.add p h := by
  apply S.sep
  intro t
  simp only [S.law]
  cases S.B t p <;> cases S.B t h <;> cases S.B t q <;> rfl

inductive Reach (p h : A) : A → A → Prop
  | here : Reach p h p h
  | hit {x y} (q : A) : Reach p h x y → S.B x q = true →
      Reach p h (S.add x q) (S.add y q)

theorem invariant {p h x y : A} (w : Reach S p h x y) :
    S.add x y = S.add p h := by
  induction w with
  | here => rfl
  | hit q _ _ ih => exact (conservation S _ _ q).trans ih

theorem no_rectangle {p h x y z : A} (a : Reach S p h x y) (b : Reach S p h x z) :
    y = z := by
  have e := (invariant S a).trans (invariant S b).symm
  rw [← undo S x y,e,undo]

def second (p h q : A) := if S.B p q then S.add h q else h

theorem silent {p h q : A} (off : S.B p q = false) :
    S.add (S.add p q) (second S p h q) = S.add (S.add p h) q := by
  simp only [second,off,Bool.false_eq_true,ite_false]
  apply S.sep; intro t
  simp only [S.law]
  cases S.B t p <;> cases S.B t h <;> cases S.B t q <;> rfl

theorem step (p h q : A) :
    S.add (S.add p q) (second S p h q) =
      if S.B p q then S.add p h else S.add (S.add p h) q := by
  cases e : S.B p q
  · exact silent S e
  · simp only [second,e,ite_true,conservation]
end Limits
#print axioms Limits.invariant
#print axioms Limits.no_rectangle
#print axioms Limits.step
