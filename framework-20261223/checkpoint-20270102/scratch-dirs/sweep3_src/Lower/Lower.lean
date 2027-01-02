import Standalone
open Module LinearMap Submodule
namespace ConfinementClock.Device
 theorem horizon_of_witness (d : ℕ) (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H] (M : Device H d) (x : H) (h : x ∈ ker (M.effect (2*d) covered)) (q : x ∉ M.total) : horizon d = 2*d+1 := by
  have e := (twoPortHorizon d).1
  have u := (twoPortHorizon d).2
  have l : 2*d < horizon d := by
    by_contra z
    have t := e H M (2*d) (by omega)
    exact q (t ▸ h)
  omega
#print axioms horizon_of_witness
