import Std
namespace Lift
def step (e : Bool) (x : Bool × Bool × Bool) :=
  (x.2.1, x.1 ^^ x.2.1, x.2.2 ^^ (e && x.1))
def undo (e : Bool) (x : Bool × Bool × Bool) :=
  (x.1 ^^ x.2.1, x.1, x.2.2 ^^ (e && (x.1 ^^ x.2.1)))
theorem inverse : ∀ e u v k : Bool, undo e (step e (u,v,k)) = (u,v,k) ∧
    step e (undo e (u,v,k)) = (u,v,k) := by decide
theorem depthTwo : ∀ e f u v k : Bool,
    (step f (step e (u,v,k))).2.2 = (k ^^ (e && u) ^^ (f && v)) := by decide
theorem rotor : ∀ u v k : Bool,
    step false (step false (step false (u,v,k))) = (u,v,k) := by decide
theorem repair (a b c d : Int) (margin : a+b+c+d=0) (high : c+d=0)
    (low : b+d=0) : b = -a ∧ c = -a ∧ d = a ∧ b+c = -2*a := by omega
theorem lastGate (a b c d : Int) (margin : a+b+c+d=0) (high : c+d=0)
    (low : b+d=0) (parity : b+c=0) : a=0 ∧ b=0 ∧ c=0 ∧ d=0 := by omega
theorem contrasts :
    9*16+2*81=306 ∧ 306>256 ∧ 3*256>81*8 ∧ 4*4*9>3*4*10 := by decide
-- A shared terminal POVM has four trace budgets, scaled by ten.
theorem traceBudget (a b c d size : Nat) (total : a+b+c+d = 10*size)
    (ha : a ≥ 9) (hb : b ≥ 9) (hc : c ≥ 9) (hd : d ≥ 9) : 4 ≤ size := by omega
theorem readSign : ∀ i a c : Bool, c ^^ ((!i) && (a ^^ c)) = if i then c else a := by decide
#print axioms repair
#print axioms lastGate
#print axioms inverse
#print axioms depthTwo
#print axioms rotor
#print axioms contrasts
#print axioms traceBudget
#print axioms readSign
end Lift
