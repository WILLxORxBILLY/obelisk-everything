import Mathlib
namespace Panels

theorem triangle (a b c : ℝ)
  (h : a = -b) (g : b = -c) (k : c = -a) : a = 0 := by linarith

theorem rootsW (r : ℝ) (h : r^2 = 2) :
    3 / 2 * (1 - (3 + 2*r))^2 = 1 + (3 + 2*r)^2 := by
  linear_combination 2*h

theorem reflection (x y : ℝ) : (x+y)*(x-y) = x^2-y^2 := by ring

def gate (a b c d : Bool) : Bool :=
  let x := xor a b
  let y := xor c d
  xor (x || y) (xor (a && !x) (c && !y))

def weight (a b c d : Bool) : Nat := a.toNat + b.toNat + c.toNat + d.toNat

theorem schedule (a b c d : Bool) :
    (gate a b c d = true ↔ weight a b c d = 1 ∨ weight a b c d = 2) ∧
    ((xor a b || xor a c || xor a d) = true ↔ ¬(a=b ∧ b=c ∧ c=d)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

end Panels
#print axioms Panels.triangle
#print axioms Panels.rootsW
#print axioms Panels.schedule
