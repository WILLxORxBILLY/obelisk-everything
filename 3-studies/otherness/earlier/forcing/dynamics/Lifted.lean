import Tangent
import Pauli

/-! The same signed multiplication as the previously checked Pauli section,
and an obstruction to selecting motion without breaking its inner symmetries. -/
namespace Obelisk.Dynamics
noncomputable section
open scoped Quaternion
open Obelisk.Second

def basis : Change → ℍ
  | .nil => 1
  | .io => A
  | .od => B
  | .di => C

/-- Reuse the cocycle of the signed lifts, including its sign convention. -/
theorem lifted_product (x y : Change) :
    basis x * basis y = if Pauli.phase x y then -basis (fuse x y) else basis (fuse x y) := by
  cases x <;> cases y <;>
    simp [Quaternion.ext_iff,basis,Pauli.phase,fuse,pack,seen,A,B,C]

/-- No signed basis element has a square that is an active charge. -/
theorem no_finite_half (x : Change) (s : Bool) :
    let y := if s then -basis x else basis x
    y*y = 1 ∨ y*y = -1 := by
  cases s <;> cases x <;> simp [Quaternion.ext_iff,basis,A,B,C]

/-- Invariance under conjugation by A and B would in particular make
their own velocities commute with them. This already forces rest. -/
theorem no_preferred_motion (K : ℍ) (h : K.re = 0)
    (ha : A * comm K A = comm K A * A)
    (hb : B * comm K B = comm K B * B) :
    K = 0 := by
  simp [Quaternion.ext_iff,comm,A,B] at ha hb
  simp [Quaternion.ext_iff,h]
  constructor
  · linarith
  · constructor <;> linarith

end
end Obelisk.Dynamics
#print axioms Obelisk.Dynamics.lifted_product
#print axioms Obelisk.Dynamics.no_finite_half
#print axioms Obelisk.Dynamics.no_preferred_motion
