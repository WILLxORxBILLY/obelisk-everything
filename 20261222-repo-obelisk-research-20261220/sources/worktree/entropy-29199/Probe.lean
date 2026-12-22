import Obelisk
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
namespace Information
variable {I : Type} [Fintype I]
open scoped BigOperators

def dot (w x y : I → ℚ) := ∑ i, w i * x i * y i

theorem split (w x r : I → ℚ) (perp : dot w x r = 0) :
    dot w (x+r) (x+r) = dot w x x + dot w r r := by
  have h : dot w (x+r) (x+r) = dot w x x + dot w r r + 2 * dot w x r := by
    unfold dot
    rw [Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i _
    simp only [Pi.add_apply]
    ring
  rw [h,perp,mul_zero,add_zero]

theorem pooled (w x y : I → ℚ) :
    dot w (x-y) (x-y) + 4 * dot w x y = dot w (x+y) (x+y) := by
  unfold dot
  rw [Finset.mul_sum, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i _
  simp only [Pi.add_apply,Pi.sub_apply]
  ring

omit [Fintype I] in
theorem recover {X Y Z : Type} (read : X → Y) (post : X → Z) (law : X → I → ℚ)
    (same : ∀ a b, read a = read b → law a = law b)
    (identify : ∀ a b, law a = law b → post a = post b) :
    ∃ f : {y // ∃ x, read x = y} → Z, ∀ x, f ⟨read x,x,rfl⟩ = post x := by
  apply (Obelisk.recovery_iff_constant_on_fibres read post).mpr
  exact fun a b e => identify a b (same a b e)
#print axioms split
#print axioms pooled
#print axioms recover
#print axioms Obelisk.recovery_iff_constant_on_fibres
end Information
