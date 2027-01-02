import Std
namespace CriticalPower

-- Admissible coarse moves of the two backward dimensions after cut five.
def step (a b : Nat × Nat) : Prop :=
  6 ≤ b.1 ∧ 6 ≤ b.2 ∧ b.1 + b.2 ≤ 16 ∧
    (a.1 + a.2 ≤ 12 ∨ a.1 + a.2 < b.1 + b.2 ∨
      (a.1 + a.2 = 16 ∧ b.1 = 8 ∧ b.2 = 8))

theorem dichotomy (a b c d e f : Nat × Nat)
    (ha : 6 ≤ a.1 ∧ 6 ≤ a.2) (ab : step a b) (bc : step b c)
    (cd : step c d) (de : step d e) (ef : step e f) :
    (a.1 = 6 ∧ a.2 = 6 ∧ b.1 = 6 ∧ b.2 = 6) ∨ (f.1 = 8 ∧ f.2 = 8) := by
  unfold step at *
  omega

theorem forceLine (a b m : Rat) (budget : a+b=2*m)
    (same : a=b ∨ 1-a=1-b) : a=m ∧ b=m := by grind

-- The normalized signed population of the active input after one call.
theorem mode (a p q : Rat) :
    ((1-a/12)*p+(a/12)*q) - ((a/12)*p+(1-a/12)*q) =
    (1-a/6)*(p-q) := by grind

theorem budget (u leak miss cost e : Rat)
    (step : u*leak ≤ 2*miss+2*cost) (hm : miss ≤ e) (hc : cost ≤ e) :
    u*leak ≤ 4*e := by grind

#print axioms dichotomy
#print axioms forceLine
#print axioms mode
#print axioms budget
end CriticalPower
