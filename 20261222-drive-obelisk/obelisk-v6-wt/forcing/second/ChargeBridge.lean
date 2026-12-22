import Changes
import ObeliskV6.Bridges.DistinctionGroup

/-! The comparison algebra is built in Changes.lean before importing v6.
The first and third labels give two independent tests. The bit order below
agrees with the project's name convention. -/
namespace Obelisk.Second
open ObeliskV6.Cocycles.Z2xZ2 ObeliskV6.Bridges.RefinementTable
open ObeliskV6.Bridges.DistinctionGroup

def encode (x : Change) : G := (seen x .D, seen x .I)
def decode (g : G) : Change := pack g.2 g.1

theorem decode_encode (x : Change) : decode (encode x) = x := recover x

theorem encode_decode (g : G) : encode (decode g) = g := by
  rcases g with ⟨_ | _,_ | _⟩ <;> rfl

def toCharges : Change ≃ G where
  toFun := encode
  invFun := decode
  left_inv := decode_encode
  right_inv := encode_decode

theorem labels_v6 :
    encode .nil = toG .neither ∧ encode .io = toG .isNot ∧
    encode .od = toG .is ∧ encode .di = toG .both := by decide

theorem fusion_v6 (x y : Change) :
    encode (fuse x y) = add (encode x) (encode y) := by
  cases x <;> cases y <;> rfl

theorem otherness_v6 (x y : Change) :
    other x y = chiB (encode x) (encode y) := by
  cases x <;> cases y <;> rfl

theorem refinement_v6 (x : Change) : active x = qCone (encode x) := by
  cases x <;> rfl

/-- A second refinement has the same pairing. Dropping symmetry has a cost. -/
theorem another_refinement :
    Refines (fun x => qWords (encode x)) ∧ qWords (encode .io) ≠ active .io := by
  constructor
  · intro x y
    cases x <;> cases y <;> rfl
  · decide

end Obelisk.Second
#print axioms Obelisk.Second.decode_encode
#print axioms Obelisk.Second.encode_decode
#print axioms Obelisk.Second.labels_v6
#print axioms Obelisk.Second.fusion_v6
#print axioms Obelisk.Second.otherness_v6
#print axioms Obelisk.Second.refinement_v6
#print axioms Obelisk.Second.another_refinement
