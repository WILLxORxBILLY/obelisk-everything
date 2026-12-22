import Mathlib

/-!
# Flat Shadow: arrival is the running total of the divergence (candidate encoding, adopts nothing)

Agent-written scratch (2026-11-14, piece T1). Not part of the repository.
Cut points are `0, 1, …, N - 1`; an arrow `a → b` with `a < b` carries `e a b` (a place of C-057's
lattice is the arrow `j → i + 1`). Under the flat Shadow landing the band `k` (between cut points
`k` and `k + 1`) receives every arrow whose stretch covers it, `a ≤ k < b`. The theorem: that
arrival equals the running total, over the cut points `0 … k`, of out-flow minus in-flow.
-/

open Finset

namespace T1Scratch

theorem shadow_running (N : ℕ) (e : ℕ → ℕ → ℤ) (he : ∀ a b, b ≤ a → e a b = 0) (k : ℕ)
    (hk : k < N) :
    (∑ a ∈ range N, ∑ b ∈ range N, if a ≤ k ∧ k < b then e a b else 0) =
      ∑ c ∈ range (k + 1), ((∑ b ∈ range N, e c b) - (∑ a ∈ range N, e a c)) := by
  have h1 : ∀ f : ℕ → ℤ, ∑ c ∈ range (k + 1), f c = ∑ c ∈ range N, if c ≤ k then f c else 0 := by
    intro f
    rw [← Finset.sum_filter]
    congr 1
    ext c
    simp only [Finset.mem_filter, Finset.mem_range]
    omega
  rw [h1]
  have h2 : ∀ c, (if c ≤ k then (∑ b ∈ range N, e c b) - (∑ a ∈ range N, e a c) else 0)
      = (∑ b ∈ range N, if c ≤ k then e c b else 0) - ∑ a ∈ range N, if c ≤ k then e a c else 0 := by
    intro c
    split_ifs <;> simp
  simp_rw [h2, Finset.sum_sub_distrib]
  rw [Finset.sum_comm (f := fun c a => if c ≤ k then e a c else 0)]
  rw [← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun b _ => ?_
  by_cases hab : b ≤ a
  · rw [he a b hab]; simp
  · split_ifs <;> (try (exfalso; omega)) <;> simp

/-- The divergence over all cut points sums to zero (every arrow leaves one cut point and enters
another), so the running total at the last cut point is zero. -/
theorem div_total (N : ℕ) (e : ℕ → ℕ → ℤ) :
    ∑ c ∈ range N, ((∑ b ∈ range N, e c b) - (∑ a ∈ range N, e a c)) = 0 := by
  rw [Finset.sum_sub_distrib, Finset.sum_comm (f := fun c a => e a c), sub_self]

end T1Scratch

#print axioms T1Scratch.shadow_running
#print axioms T1Scratch.div_total
