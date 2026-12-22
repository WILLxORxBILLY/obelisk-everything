import Charge
namespace Obelisk.Continuation
open Obelisk.Frontier Obelisk.Grouping.CountFromContrast Obelisk.Grouping.Orbit
noncomputable section
def T : Bag := ![0,0,0,1]

theorem turn_T (k : ℤ) : turn k T = T := by
  apply ite_eq_right
  rintro ⟨u, ⟨p,q⟩, n, d⟩
  have e := (dark_iff T u).mp d
  simp [T,dot_raw,flipPair,H,p,q] at e
  apply n
  funext i
  fin_cases i <;> simp_all

theorem short_probe (k : ℤ) : dark A (next k (V 0) T) ↔ k = 0 := by
  rw [← silence k, plus_chart]
  change dark (turn k A) (turn k (V 0) + turn k T) ↔ _
  rw [turn_A,turn_T,turn_V,dark_iff]
  simp [A,V,T,dot_raw,flipPair,H]

end
end Obelisk.Continuation
#print axioms Obelisk.Continuation.short_probe
