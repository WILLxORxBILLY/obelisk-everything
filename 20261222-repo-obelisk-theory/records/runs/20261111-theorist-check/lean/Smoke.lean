import Mathlib.Tactic
import Obelisk.SurfaceLoop

/-- Smoke test for the theorist check (agent-written; tracker #163). -/
example (x : ℝ) (h : 0 ≤ x) : x / (1 + x) ≤ x := by
  have h1 : (0:ℝ) < 1 + x := by linarith
  rw [div_le_iff₀ h1]; nlinarith

#print axioms Obelisk.SurfaceLoop.no_switch
