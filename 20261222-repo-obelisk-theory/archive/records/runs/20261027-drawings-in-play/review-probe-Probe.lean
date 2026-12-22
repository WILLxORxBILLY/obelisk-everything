import Obelisk.ReachInSweep
-- starscream probe, tracker #80: (a) statement shapes; (b) the slab hypothesis is needed;
-- (c) strictness also holds at an interior point (e0, 7/10), not only the boundary point (e0, 3/4).
open Obelisk Obelisk.Interior MeasureTheory
#check @drawn_reach_subset_sweep
#check @Cells.drawn_reach_subset_sweep_at
#check @sweep_not_subset_drawn_reach
#check @reach_eq_sweep_last
#print Obelisk.Interior.drawn
#print Obelisk.Interior.unionRule
#print Obelisk.Interior.sweep

-- (b) a place above A's level: the containment fails, so `hX` is load-bearing.
example : ¬ (drawn reachCl {((0 : EuclideanSpace ℝ (Fin 2)), (2 : ℝ))} ⊆
    unionRule sweep {((0 : EuclideanSpace ℝ (Fin 2)), (2 : ℝ))}) := by
  intro h
  have hm : ((0 : EuclideanSpace ℝ (Fin 2)), (2 : ℝ)) ∈
      drawn reachCl {((0 : EuclideanSpace ℝ (Fin 2)), (2 : ℝ))} := by
    change _ ∈ reachFun _
    exact Or.inl (Or.inl rfl)
  rcases mem_unionRule.1 (h hm) with hc | ⟨p, -, hs⟩
  · obtain ⟨-, h1, -⟩ := hc; norm_num at h1
  · obtain ⟨⟨-, h1⟩, -⟩ := hs; norm_num at h1

-- (c) interior witness (e0, 7/10): in the sweep at t = 1/2 with slack 1/20; not in the reach drawing.
example : ((dirVec 0, (7 / 10 : ℝ)) : Point) ∈
    unionRule sweep {((2 : ℝ) • dirVec 0, (1 / 2 : ℝ))} := by
  refine mem_unionRule.2 (Or.inr ⟨_, Set.mem_singleton _, ?_⟩)
  refine ⟨⟨by norm_num, by norm_num⟩, 1 / 2, ⟨by norm_num, by norm_num⟩, ?_⟩
  have : (dirVec 0 : EuclideanSpace ℝ (Fin 2)) - (1 / 2 : ℝ) • (2 : ℝ) • dirVec 0 = 0 := by
    rw [smul_smul]; norm_num
  simp only [this, norm_zero]
  norm_num
