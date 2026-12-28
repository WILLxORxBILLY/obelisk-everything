import Controls
import Transvection

namespace Otherness.Controls
variable {V : Type} [AddCommGroup V] [Module F V]

theorem native (B : LinearMap.BilinForm F V) (q x : V) :
    turn B q x = Otherness.Return.turn B q x := rfl

theorem edge_iff (B : LinearMap.BilinForm F V) (alt : B.IsAlt) (p q : V) :
    B p q = 1 ↔ ¬Function.Commute (turn B p) (turn B q) := by
  change B p q = 1 ↔ ¬Function.Commute (Otherness.Return.turn B p) (Otherness.Return.turn B q)
  rw [Otherness.Return.commute alt]
  rcases binary (B p q) with h|h <;> simp [h]
end Otherness.Controls
#print axioms Otherness.Controls.native
#print axioms Otherness.Controls.edge_iff
