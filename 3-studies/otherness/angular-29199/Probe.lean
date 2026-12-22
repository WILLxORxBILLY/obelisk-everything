import Obelisk
import ObeliskV6.Bridges.PortTransport
import Mathlib.Tactic.Ring
open Obelisk.ExteriorField ObeliskV6.Bridges.PortTransport
namespace Angular

def a : Port ℚ := ⟨1,0⟩
def b : Port ℚ := ⟨0,1⟩
def c : Port ℚ := ⟨1,1⟩

theorem turn (x y : ℚ) : triangleHol a b c ⟨x,y⟩ = ⟨-y,x⟩ := by
  simp [triangleHol,transport,smulP,addP,bracket,a,b,c,Port.mk.injEq]; ring

theorem twice (v : Port ℚ) : triangleHol a b c (triangleHol a b c v) = negP v :=
  triangle_sq a b c (by simp [a,b,bracket]) (by simp [b,c,bracket]) (by simp [c,a,bracket]) v

variable {S T : Type}
theorem pairCriterion (now later : S → T) :
    (∃ d : {y // ∃ x, (now x,later x) = y} → S,
      ∀ x, d ⟨(now x,later x),x,rfl⟩ = x) ↔
      ∀ x y, now x = now y → later x = later y → x = y := by
  rw [Obelisk.recovery_iff_constant_on_fibres (fun x => (now x,later x)) (fun x => x)]
  simp only [Prod.mk.injEq, and_imp]

theorem residual (u v x y : ℚ) :
    (u*x+v*y)^2 + (u*y-v*x)^2 = (u^2+v^2)*(x^2+y^2) := by ring

#print axioms turn
#print axioms twice
#print axioms pairCriterion
#print axioms residual
#print axioms Obelisk.recovery_iff_constant_on_fibres
end Angular
