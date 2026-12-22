import Thin
namespace Directions
namespace Positive
open Finset

theorem rectangle_bound (u v : Nat) (hu : u ≤ 3) (hv : v ≤ 3) :
    3 * (u + v + 1) ≤ 12 + u * v := by
  have t : ∀ x y : Fin 4, 3 * (x.val + y.val + 1) ≤ 12 + x.val * y.val := by decide
  exact t ⟨u,by omega⟩ ⟨v,by omega⟩

theorem grid_lower (d u v : Fin 4 → Nat) (cells : Fin 4 → Finset (Fin 9))
    (budget : ∀ i, 4 < d i → d i ≤ u i + v i + 1 ∧ u i ≤ 3 ∧ v i ≤ 3 ∧
      (cells i).card = u i * v i)
    (free : ∀ i j, i ≠ j → ∀ t, t ∈ cells i → t ∉ cells j) :
    45 + ∑ i, d i ≤ 64 := by
  have each (i : Fin 4) : 3 * d i ≤ 12 + (cells i).card := by
    by_cases b : 4 < d i
    · obtain ⟨p,q,r,s⟩ := budget i b
      have h := rectangle_bound _ _ q r
      omega
    · omega
  have all : (∑ i, (cells i).card) ≤ 9 := by
    have eq : (∑ i, (cells i).card) = (univ.biUnion cells).card := by
      symm
      apply card_biUnion
      intro i _ j _ ne
      exact disjoint_left.mpr (fun {_} h => free i j ne _ h)
    rw [eq]
    exact (card_le_univ _).trans (by simp)
  have h := sum_le_sum (s := univ) (fun i _ => each i)
  rw [← mul_sum,sum_add_distrib] at h
  have t : (∑ _ : Fin 4, (12 : Nat)) = 48 := by simp
  omega

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms rectangle_bound
#print axioms grid_lower
end Positive
end Directions
