import Turns

/-! Small incidence lemmas used to bound the necessary continuation depth. -/
namespace Reach
open Turns
set_option autoImplicit false
set_option maxHeartbeats 80000000
set_option maxRecDepth 100000
set_option synthInstance.maxSize 1024

abbrev Near (g z : G) := g = z ∨ B g z = true
abbrev Side (x y z a : G) := B x a = true ∧ B y a = false ∧ Near (T a x) z
theorem separate_near : ∀ x y z : G, x ≠ y → ∃ a, Side x y z a ∨ Side y x z a :=
  by decide +kernel

/-- The label z belongs to the class of g and h if their views agree now
    and after every single turn. The third case moves g to z fixing h. -/
abbrev Cluster (g h z : G) := z = g ∨ z = h ∨
    (B g z = true ∧ B h (plus g z) = false) ∨
    (B h z = true ∧ B g (plus h z) = false)

theorem bridge : ∀ g h z : G, g ≠ h → ∃ a : G,
    Cluster (T a g) (T a h) z ∧ ∃ b, Cluster g h b ∧ Cluster (T a g) (T a h) b :=
  by decide +kernel

#print axioms separate_near
#print axioms bridge
end Reach
