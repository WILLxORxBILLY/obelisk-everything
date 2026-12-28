import Mathlib
/-! # Two facts about the two steps. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 28, 2026. -/
open Finset
namespace Ends
variable {P E V : Type*} [DecidableEq P]
def at' (u w : P) : ZMod 2 := if u = w then 1 else 0
/-- **1. The turn by the edge alone does say where a route ends.** The edges it used an odd number of times touch exactly the two ends an odd number of times.
So whoever knows where it began can read off where it ended. (inc u e = 1 when e is at u; edge i of the route joins v i and v (i+1).) -/
theorem uses_tell_the_ends (inc : P → E → ZMod 2) (v : ℕ → P) (e : ℕ → E) (join : ∀ i u, inc u (e i) = at' u (v i) + at' u (v (i + 1))) (n : ℕ) (u : P) :
    ∑ i ∈ range n, inc u (e i) = at' u (v 0) + at' u (v n) := by
  induction n with
  | zero => simp [CharTwo.add_self_eq_zero]
  | succ n ih =>
    rw [sum_range_succ, ih, join]
    have := CharTwo.add_self_eq_zero (at' u (v n))
    calc at' u (v 0) + at' u (v n) + (at' u (v n) + at' u (v (n + 1))) = at' u (v 0) + (at' u (v n) + at' u (v n)) + at' u (v (n + 1)) := by ring
      _ = _ := by rw [this, add_zero]
variable [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
/-- **2. The two items of the step that carries are silent to each other:** so its two turns need no order -/
theorem no_order (self : ∀ x, B x x = 0) (u e w : V) (ue : B u e = 1) (ew : B e w = 1) (uw : B u w = 0) : B (u + e) (e + w) = 0 := by
  simp only [map_add, LinearMap.add_apply, self, ue, ew, uw]; decide
/-- **3. What is silent to the start makes no difference to any comparison with an item made from it** -/
theorem unseen (S : Set V) (l x k : V) (h : ∀ s ∈ S, B l s = 0) (hk : k ∈ Submodule.span (ZMod 2) S) : B (x + l) k = B x k := by
  have : B l k = 0 := by
    induction hk using Submodule.span_induction with
    | mem s hs => exact h s hs
    | zero => simp
    | add a b _ _ ha hb => rw [map_add, ha, hb, add_zero]
    | smul c a _ ha => rw [map_smul, ha, smul_zero]
  rw [map_add, LinearMap.add_apply, this, add_zero]
end Ends
#print axioms Ends.uses_tell_the_ends
#print axioms Ends.no_order
#print axioms Ends.unseen
