import ObeliskCore

namespace Obelisk

/-- The original interface's state-independent activity is impossible:
    apply its universal strict-removal contract to an empty residual. -/
theorem original_interface_has_no_active_belief
    (M : BeliefSurfaceMechanism Belief Point) (b : Belief) :
    ¬ M.active b := by
  intro hb
  obtain ⟨x, hx, _⟩ :=
    (M.active_removes_residual b (fun _ => True) hb).2
  exact hx True.intro

#print axioms original_interface_has_no_active_belief

end Obelisk
