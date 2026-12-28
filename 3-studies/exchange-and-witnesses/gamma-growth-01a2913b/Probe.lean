import Obelisk
import Obelisk.Readings.Reciprocity
set_option autoImplicit false
namespace BoundaryGrowth
open Obelisk.Readings.Reciprocity.Arrow
-- Surplus of a single receiver guard, from the lower common neighbours.
theorem exactlyOne (a b : Nat) :
    ((if 0 < a then 1 else 0) + (if 0 < b then 2 else 0) = 1) ↔
      0 < a ∧ b = 0 := by
  split <;> split <;> omega
theorem step (n d : Nat) (lt : d < n) :
    (n - d - 1, 2 * d + 2) = (n - (d+1), 2 * (d+1)) ∧
    (n - d - 1 = 0 ↔ d+1 = n) := by
  constructor
  · apply Prod.ext <;> simp <;> omega
  · omega
-- The group with two contacts added per send sees these intervals.
def ready (i : Nat) := ∃ k : Nat, 2 * 8^k ≤ i+1 ∧ i+1 ≤ 4 * 8^k
theorem tail (i j : Nat) (lt : i < j) :
    ∃ d : Nat, ready (i+d) ∧ ¬ ready (j+d) := by
  have large : j < 8 ^ j := Nat.lt_of_lt_of_le Nat.lt_two_pow_self
    (Nat.pow_le_pow_left (by decide : 2 ≤ 8) j)
  let d := 4 * 8^j - 1 - i
  have h : i + d + 1 = 4 * 8^j := by dsimp [d]; omega
  refine ⟨d, ⟨j, by omega, by omega⟩, ?_⟩
  rintro ⟨k,l,r⟩
  by_cases hk : k ≤ j
  · have h1 := Nat.pow_le_pow_right (by decide : 0 < 8) hk
    omega
  · have h1 := Nat.pow_le_pow_right (by decide : 0 < 8) (show j+1 ≤ k by omega)
    rw [Nat.pow_succ] at h1
    omega
theorem separated (i j : Nat) (same : (fun d => ready (i+d)) = (fun d => ready (j+d))) : i = j := by
  rcases Nat.lt_trichotomy i j with h|h|h
  · obtain ⟨d,p,q⟩ := tail i j h
    exact False.elim (q (Eq.mp (congrFun same d) p))
  · exact h
  · obtain ⟨d,p,q⟩ := tail j i h
    exact False.elim (q (Eq.mp (congrFun same.symm d) p))
theorem price (n m : Nat) :
    (∃ t : Fin n → Fin m, Rec (fun x => ((),t x)) (fun x d => ready (x.val+d))) ↔ n ≤ m := by
  apply exactRepair (fun _ : Fin n => ()) (fun x d => ready (x.val+d)) (fun i : Fin n => i)
    (fun _ _ => rfl) _ (fun x => x) (fun _ _ _ h => by rw [h])
  intro i j e
  exact Fin.ext (separated i.val j.val e)
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms exactlyOne
#print axioms step
#print axioms tail
#print axioms separated
#print axioms price
end BoundaryGrowth
