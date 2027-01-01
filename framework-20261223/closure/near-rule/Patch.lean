import Mathlib
/-! # Can new lengths be settled near, and meet the law? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Jan 1, 2027.
A cut leaves a miss: with the new lengths as the old ones tell them, the law fails at some new places. X: changes of the new lengths. P: the places. law x p: what the change x does to the law at p. -/
open Finset
namespace Patch
variable {X P E : Type*} [AddCommGroup X] [Module ℝ X]
/-- **1. The loads of one old link.** A link with the bend 1 has the miss q at a third and at two thirds of it. Put - q at each of its two ends. Then the four loads add up to nothing, and so do the loads times their places. -/
theorem balanced (q a d : ℝ) : -q + q + q + -q = 0 ∧ -q * a + q * (a + d / 3) + q * (a + 2 * d / 3) + -q * (a + d) = 0 := ⟨by ring, by ring⟩
/-- **2. Each old link mends itself.** Say each old link e has a patch: a change of new lengths that takes away the miss of e but for a load at its ends. If the old law holds (the loads at the ends, each times the bend of its link, add up to nothing at each place), then the patches, each times the bend of its link, meet the new law at every place. -/
theorem links_mend [Fintype E] (law : X →ₗ[ℝ] (P → ℝ)) (miss ends : E → P → ℝ) (patch : E → X) (mends : ∀ e, law (patch e) = ends e - miss e) (bend : E → ℝ) (old : ∑ e, bend e • ends e = 0) :
    law (∑ e, bend e • patch e) + ∑ e, bend e • miss e = 0 := by
  rw [map_sum]; simp only [map_smul, mends, smul_sub, Finset.sum_sub_distrib, old]; simp
/-- **3. And that is near.** What is read at a place goes only by the bends of those links whose patch is read there. Two states with the same bends there read the same. -/
theorem is_near [Fintype E] (read : X →ₗ[ℝ] ℝ) (patch : E → X) (N : Set E) (far : ∀ e, e ∉ N → read (patch e) = 0) (b c : E → ℝ) (same : ∀ e ∈ N, b e = c e) :
    read (∑ e, b e • patch e) = read (∑ e, c e • patch e) := by
  simp only [map_sum, map_smul]
  refine Finset.sum_congr rfl fun e _ => ?_
  by_cases h : e ∈ N
  · rw [same e h]
  · rw [far e h, smul_zero, smul_zero]
/-- **4. Without the old law there is no near way.** Say that m is a move of flat space: no change of lengths that stays near does anything to the law when it is summed with m. Then a miss can be mended near only if its own sum with m is nothing. -/
theorem needs_the_old_law [Fintype P] (law : X →ₗ[ℝ] (P → ℝ)) (near : Set X) (m : P → ℝ) (flat : ∀ x ∈ near, ∑ p, m p * law x p = 0) (miss : P → ℝ) (x : X) (hx : x ∈ near) (mended : ∀ p, law x p + miss p = 0) :
    ∑ p, m p * miss p = 0 := by
  have h := flat x hx
  have e : ∀ p, miss p = - law x p := fun p => by linarith [mended p]
  calc ∑ p, m p * miss p = - ∑ p, m p * law x p := by rw [← Finset.sum_neg_distrib]; exact Finset.sum_congr rfl fun p _ => by rw [e p]; ring
    _ = 0 := by rw [h, neg_zero]
/-- **5. A near rule is never the only one.** If x mends the miss near and z is any near change that the law does not see, then x + z does so too. -/
theorem not_the_only_one (law : X →ₗ[ℝ] (P → ℝ)) (near : Submodule ℝ X) (miss : P → ℝ) (x z : X) (hx : x ∈ near) (hz : z ∈ near) (mended : law x + miss = 0) (unseen : law z = 0) : x + z ∈ near ∧ law (x + z) + miss = 0 :=
  ⟨near.add_mem hx hz, by rw [map_add, unseen, add_zero, mended]⟩
/-- **6. What a longer reach can gain.** More reach never costs more: if every way with reach m is a way with reach n, the least charge with reach n is at most that with reach m, and at least the least of all. -/
theorem more_reach {Y : Type*} (C : Y → ℝ) (M N A : Set Y) (mn : M ⊆ N) (na : N ⊆ A) (m n a : ℝ) (hm : IsLeast (C '' M) m) (hn : IsLeast (C '' N) n) (ha : IsLeast (C '' A) a) : a ≤ n ∧ n ≤ m := by
  constructor
  · exact ha.2 (Set.image_subset C na hn.1)
  · exact hn.2 (Set.image_subset C mn hm.1)
end Patch
#print axioms Patch.balanced
#print axioms Patch.links_mend
#print axioms Patch.is_near
#print axioms Patch.needs_the_old_law
#print axioms Patch.not_the_only_one
#print axioms Patch.more_reach
