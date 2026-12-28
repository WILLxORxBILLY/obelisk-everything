import Setpoints
import Graded

/-! The order-only rule on Obelisk's setpoint pairs supplies the witness
for the free abelian group construction. Nothing is assumed about a norm,
an inner product, a metric or a physical evolution. -/
namespace OneLaw
open Graded

theorem setpoint_actions :
    let f := Process.extend (Setpoints.step (S := Rat)) ℤ
    let X := Layer.swap f
    let Z := Layer.contrast f
    X ^ 2 = 1 ∧ Z ^ 2 = 1 ∧ X * Z = -(Z * X) ∧ (X * Z) ^ 2 = -1 ∧ X * Z ≠ Z * X :=
  (Process.one_law (Setpoints.step (S := Rat))).mp Setpoints.witness

#print axioms setpoint_actions
end OneLaw
