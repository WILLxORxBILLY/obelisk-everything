import Finitude
import Mathlib.Topology.Algebra.InfiniteSum.Real

namespace Census
open Otherness.Return
noncomputable section
variable {V : Type} [AddCommGroup V] [Module F V]
variable (B : LinearMap.BilinForm F V) (w : V → ℝ)

def exposure (x : V) := ∑' t, if B x t = 1 then w t else 0

/-- Any normalized discrete law gives the approximation property,
even when the label type is uncountable. -/
theorem discrete (nn : ∀ t, 0 ≤ w t) (norm : HasSum w 1) :
    Approx B (exposure B w) := by
  classical
  intro a ha
  have tend : Filter.Tendsto (fun s : Finset V => ∑ t ∈ s, w t) Filter.atTop (nhds 1) := norm
  obtain ⟨s,hs⟩ := (tend.eventually (lt_mem_nhds (show 1-a < 1 by linarith))).exists
  change 1-a < ∑ t ∈ s, w t at hs
  let e := Fintype.equivFin (↥s)
  refine ⟨Fintype.card (↥s) + 1, ↑s,
    fun x => if h : x ∈ s then (e ⟨x,h⟩).succ else 0, ?_, ?_⟩
  · intro x hx y hy he
    change x ∈ s at hx
    change y ∈ s at hy
    simp only [hx,hy,↓reduceDIte] at he
    have eq : x = y := congrArg Subtype.val (e.injective (Fin.succ_injective _ he))
    rw [eq,double]
    simpa [exposure] using ha
  intro z silent
  let f := fun t => if B z t = 1 then w t else 0
  let g := fun t => if t ∈ s then w t else 0
  have fs : Summable f := Summable.of_nonneg_of_le
    (by intro t; unfold f; split <;> simp [nn])
    (by intro t; unfold f; split <;> simp [nn]) norm.summable
  have gs : HasSum g (∑ t ∈ s, w t) := by
    have h : HasSum g (∑ t ∈ s, g t) := hasSum_sum_of_ne_finset_zero (f := g) (s := s)
      (by intro t ht; simp [g,ht])
    convert h using 1
    exact Finset.sum_congr rfl (by intro t ht; simp [g,ht])
  have hfg : ∀ t, f t + g t ≤ w t := by
    intro t
    by_cases ht : t ∈ s
    · simp [f,g,ht,silent t ht]
    simp [g,ht,f]; split <;> simp [nn]
  have le := (fs.add gs.summable).tsum_le_tsum hfg norm.summable
  rw [(fs.hasSum.add gs).tsum_eq,norm.tsum_eq] at le
  change (∑' t, f t) < a
  linarith

#print axioms discrete
end
end Census
