import Separation
namespace Obelisk.QuestionHistory
open Recursive Recursive.Term

variable {X : Type} {D : X → X → Bool}
theorem cancel (D : X → X → Bool) (b x : Term X) :
    Same D (diff b (diff b x)) x := by
  intro u
  simp only [left]
  cases pair D b (atom u) <;> cases pair D x (atom u) <;> rfl

def nullQ (x : Term X) := diff x x
def gate (c : Bool) (v : Term X) := if c then v else nullQ v

theorem gated (u v : Term X) (c : Bool) :
    pair D u (gate c v) = (c && pair D u v) := by
  cases c <;> simp [gate,nullQ,right]

/-- The earlier Move condition on histories identified by agreement.
Subtraction and addition coincide here. -/
structure Allowed (D : X → X → Bool) (F : Term X → Term X) : Prop where
  respects : ∀ x y, Same D x y → Same D (F x) (F y)
  zero : ∀ x, Same D (F (nullQ x)) (nullQ x)
  silent : ∀ x y, pair D (diff x y) (diff (F x) (F y)) = false

def ReachQ (D : X → X → Bool) (a v w : Term X) :=
  ∃ F G, Allowed D F ∧ Allowed D G ∧ Same D (diff (F a) (G v)) w

def wedge (D : X → X → Bool) (v w x : Term X) :=
  diff (gate (pair D x v) w) (gate (pair D x w) v)

theorem wedge_ok (D : X → X → Bool) (v w : Term X) : Allowed D (wedge D v w) where
  respects x y h := by
    rw [wedge,wedge,(complete _ _).mp h v,(complete _ _).mp h w]
    intro i; rfl
  zero x := by
    intro i
    simp [wedge,nullQ,gate,left]
  silent x y := by
    simp only [wedge,right,gated,left]
    cases pair D x v <;> cases pair D y v <;> cases pair D x w <;> cases pair D y w <;> rfl

theorem scale_ok (sym : Sym D) (diag : Diag D) (c : Bool) :
    Allowed D (gate c) where
  respects x y h := by
    cases c
    · intro i; simp [gate,nullQ,left]
    · exact h
  zero x := by intro i; cases c <;> simp [gate,nullQ,left]
  silent x y := by
    cases c
    · simp [gate,nullQ,right]
    · exact alternating sym diag (diff x y)

theorem all_reach (sym : Sym D) (diag : Diag D) {a v : Term X}
    (edge : pair D a v = true) (w : Term X) : ReachQ D a v w := by
  refine ⟨wedge D v w,gate (pair D a w),wedge_ok _ _ _,scale_ok sym diag _,?_⟩
  intro i
  simp only [wedge,left,edge]
  cases pair D a w <;> simp [gate,nullQ,left]

open Obelisk.RecProbe
open Obelisk.Continuation (A)
open Obelisk.Grouping.CountFromContrast
def bbs := diff (atom B) (diff (atom B) (atom S))
def profileQ (x : Term Bag) := fun u => ReachQ live (atom A) bbs (diff x u)
theorem universal (x : Term Bag) : profileQ x = (fun _ => True) := by
  funext u
  apply propext
  exact iff_true_intro (all_reach sym (fun z => (off _ _).mpr (Obelisk.Frontier.dark_law.self z))
    (a := atom A) (v := bbs) (by decide) _)

theorem singleton : Set.range profileQ = {fun _ => True} := by
  ext p
  constructor
  · rintro ⟨x,rfl⟩; exact universal x
  · intro h
    exact ⟨atom A,(universal _).trans (show p = _ from h).symm⟩
end Obelisk.QuestionHistory
#print axioms Obelisk.QuestionHistory.cancel
#print axioms Obelisk.QuestionHistory.all_reach
#print axioms Obelisk.QuestionHistory.singleton

namespace Obelisk.QuestionHistory
abbrev Bits := Bool × Bool × Bool × Bool × Bool × Bool
def step : Bits → Bits
  | (a,b,c,d,e,f) => (f,a,b,c ^^ f,d,e)
def back : Bits → Bits
  | (a,b,c,d,e,f) => (b,c,d ^^ a,e,f,a)
def seed : Bits := (true,false,false,false,false,false)
theorem rotate (x : Bits) : back (step x) = x ∧ step (back x) = x ∧
    step^[9] x = x := by
  obtain ⟨a,b,c,d,e,f⟩ := x
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> decide
theorem nine : ∀ i j : Fin 9, step^[i.val] seed = step^[j.val] seed → i = j := by
  decide
end Obelisk.QuestionHistory
#print axioms Obelisk.QuestionHistory.rotate
#print axioms Obelisk.QuestionHistory.nine
