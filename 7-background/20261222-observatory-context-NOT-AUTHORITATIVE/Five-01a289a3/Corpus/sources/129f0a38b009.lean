import DepthWitness

/-! Composing two accumulated transports, with arbitrary fixed elements and arbitrary reuse. A comparison is a single equality after composition. No invariance under a permutation of the inputs or of the three commands is imposed. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 12000000
set_option maxRecDepth 6000
variable {m : Return.Machine} {x : Point} {c e : Kit} {k : Bool} {A : Dec}
variable {P : Chart} {i : Fin 4} {j : Key} {b : Bool}
variable {F : Bulk} {z₀ : G} {a₀ : Fin 4} {l₀ : I}

inductive Experiment where
  | first
  | second
  | fixed (h : E)
  | seq (a b : Experiment)

def runE (x y : E) : Experiment → E
  | .first => x
  | .second => y
  | .fixed h => h
  | .seq a b => H (runE x y a) (runE x y b)

def undoE (a : Experiment) : Experiment := .seq (.seq a a) a
def checkE (a b : Experiment) : Experiment := .seq (undoE a) b

theorem test_eq (x y : E) (a b : Experiment) :
    runE x y (checkE a b) = 0 ↔ runE x y a = runE x y b :=
  (unitE true _).2.2.2.2 _

def response (p q : Bool) : Experiment → Bool
  | .first => p
  | .second => q
  | .fixed _ => false
  | .seq a b => response p q a ^^ response p q b

def vary (b : Bool) (x : E) := if b then Joint.flip true x else x

theorem vary_word (p q : Bool) (x y : E) (a : Experiment) :
    runE (vary p x) (vary q y) a = vary (response p q a) (runE x y a) := by
  induction a with
  | first | second | fixed => rfl
  | seq l r hl hr =>
    rw [runE,hl,hr,response,runE]
    exact (by decide +kernel : ∀ i j a b, H (vary i a) (vary j b) = vary (i ^^ j) (H a b))
      _ _ _ _

theorem compare_vis (x y : E) (a : Experiment) :
    Two.vis (runE x y a) = Circuit.xor (Two.vis (runE 0 0 a))
      (Circuit.xor (if response true false a then Two.vis x else 0)
        (if response false true a then Two.vis y else 0)) := by
  induction a with
  | first =>
    exact (by decide : ∀ x, Two.vis x = Circuit.xor (Two.vis 0)
      (Circuit.xor (Two.vis x) 0)) _
  | second =>
    exact (by decide : ∀ y, Two.vis y = Circuit.xor (Two.vis 0)
      (Circuit.xor 0 (Two.vis y))) _
  | fixed h =>
    exact (by decide : ∀ h, Two.vis h = Circuit.xor (Two.vis h) (Circuit.xor 0 0)) _
  | seq l r hl hr =>
    have add (a b : E) : Two.vis (H a b) = Circuit.xor (Two.vis a) (Two.vis b) :=
      Two.quotient.1 true a b
    have dist : ∀ (p q : Bool) (u : Fin 4),
        Circuit.xor (if p then u else 0) (if q then u else 0) =
        if p ^^ q then u else 0 := by decide
    have regroup : ∀ a b c d e f, Circuit.xor (Circuit.xor a (Circuit.xor b c))
        (Circuit.xor d (Circuit.xor e f)) =
        Circuit.xor (Circuit.xor a d) (Circuit.xor (Circuit.xor b e) (Circuit.xor c f)) :=
      by decide +kernel
    rw [runE,add,hl,hr,regroup,dist,dist,runE,add,response,response]

theorem response_add (a : Experiment) :
    response true true a = (response true false a ^^ response false true a) := by
  induction a with
  | first | second | fixed => rfl
  | seq l r hl hr =>
    simp only [response,hl,hr]
    exact (by decide : ∀ a b c d : Bool, ((a ^^ b) ^^ (c ^^ d)) =
      ((a ^^ c) ^^ (b ^^ d))) _ _ _ _

#print axioms test_eq
#print axioms vary_word
#print axioms compare_vis
#print axioms response_add
end TwistStudy.Memory.React.Formation.Handoff.Meridian
