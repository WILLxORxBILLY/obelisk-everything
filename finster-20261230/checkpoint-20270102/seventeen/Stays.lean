import Mathlib
/-! A record line of sure things `h`, `r`, `g = h + r + J`, with `J` kept, and an act `u` that is silent to `J`. The act takes `x` to `x + u` if `u` is other to `x`. -/
namespace Stays
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (b : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
def T (a x : V) : V := x + b a x • a

/-- Lincoln's parity: an act that is silent to J touches none of the three or just two. So an act that touches the record leaves just one alone. -/
theorem leaves_one (h r J u : V) (uJ : b u J = 0) (touch : ¬ (b u h = 0 ∧ b u r = 0 ∧ b u (h + r + J) = 0)) :
    (b u h = 0 ∧ b u r = 1 ∧ b u (h + r + J) = 1) ∨ (b u h = 1 ∧ b u r = 0 ∧ b u (h + r + J) = 1) ∨ (b u h = 1 ∧ b u r = 1 ∧ b u (h + r + J) = 0) := by
  simp only [map_add, uJ] at *; revert touch; generalize b u h = p; generalize b u r = s; revert p s; decide

/-- **What stays is time; what was sure, the act, and what is sure after it are the three of space.** If `w` is left alone and `x` is touched:
`x`, `u` and `x + u` are silent to `w` and to `J`, and each two of them are other. And the act takes `x` to `x + u` and leaves `w`. -/
theorem before_act_after (se : ∀ a, b a a = 0) (sy : ∀ a c, b a c = b c a) (w x J u : V) (wx : b w x = 0) (xJ : b x J = 0) (uJ : b u J = 0)
    (uw : b u w = 0) (ux : b u x = 1) :
    (b x w = 0 ∧ b u w = 0 ∧ b (x + u) w = 0) ∧ (b x J = 0 ∧ b u J = 0 ∧ b (x + u) J = 0) ∧ (b x u = 1 ∧ b u (x + u) = 1 ∧ b x (x + u) = 1) ∧
    T b u x = x + u ∧ T b u w = w := by
  have xu : b x u = 1 := by rw [sy, ux]
  have xw : b x w = 0 := by rw [sy, wx]
  refine ⟨⟨xw, uw, ?_⟩, ⟨xJ, uJ, ?_⟩, ⟨xu, ?_, ?_⟩, ?_, ?_⟩
  · rw [map_add, LinearMap.add_apply, xw, uw, add_zero]
  · rw [map_add, LinearMap.add_apply, xJ, uJ, add_zero]
  · rw [map_add, ux, se, add_zero]
  · rw [map_add, se, xu, zero_add]
  · rw [T, ux, one_smul]
  · rw [T, uw, zero_smul, add_zero]

/-- **Nobody can be sure of the before and the after together.** -/
theorem not_both (se : ∀ a, b a a = 0) (sy : ∀ a c, b a c = b c a) (S : Set V) (sure : ∀ a ∈ S, ∀ c ∈ S, b a c = 0) (x u : V) (ux : b u x = 1)
    (hx : x ∈ S) : T b u x ∉ S := by
  intro k; have e := sure x hx _ k; rw [T, ux, one_smul, map_add, se, sy x u, ux, zero_add] at e; exact absurd e (by decide)
end Stays
#print axioms Stays.leaves_one
#print axioms Stays.before_act_after
#print axioms Stays.not_both
