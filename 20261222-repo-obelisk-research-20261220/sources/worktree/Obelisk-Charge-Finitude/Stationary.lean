import Discrete
namespace Census
open Otherness.Return
noncomputable section
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}
variable {w d : V → ℝ}

/-- A stationary law on active labels under independent, fully supported
random turns forces all active masses equal and the entire label set finite.
The drive law d may differ from the stationary law w. -/
theorem stationary (alt : B.IsAlt) (nd : B.Nondegenerate)
    (nn : ∀ t, 0 ≤ w t) (silent : w 0 = 0) (norm : HasSum w 1)
    (dn : ∀ q, 0 ≤ d q) (full : ∀ q, q ≠ 0 → 0 < d q) (dnorm : HasSum d 1)
    (balance : ∀ x, HasSum (fun q => d q * w (turn B q x)) (w x)) :
    Finite V ∧ ∀ x y : V, x ≠ 0 → y ≠ 0 → w x = w y := by
  classical
  have pos : ∃ a, 0 < w a := by
    by_contra! h
    have eq : w = fun _ => 0 := funext (fun i => le_antisymm (h i) (nn i))
    rw [eq] at norm
    exact one_ne_zero (norm.unique hasSum_zero)
  obtain ⟨a,ha⟩ := pos
  have tend : Filter.Tendsto (fun s : Finset V => ∑ t ∈ s, w t) Filter.atTop (nhds 1) := norm
  obtain ⟨s,hs⟩ := (tend.eventually (lt_mem_nhds (show 1-w a < 1 by linarith))).exists
  change 1-w a < ∑ t ∈ s, w t at hs
  have outside (x : V) (hx : x ∉ s) : w x < w a := by
    have h := norm.summable.sum_le_tsum (insert x s) (fun i _ => nn i)
    rw [Finset.sum_insert hx,norm.tsum_eq] at h
    linarith
  have ain : a ∈ s := by
    by_contra h
    exact lt_irrefl _ (outside a h)
  obtain ⟨m,_,top⟩ := s.exists_max_image w ⟨a,ain⟩
  have am := top a ain
  have mn : m ≠ 0 := by
    intro he
    rw [he,silent] at am
    exact ha.not_ge am
  have mx (x : V) : w x ≤ w m := by
    by_cases h : x ∈ s
    · exact top x h
    exact (outside x h).le.trans am
  have step (x : V) (h : w x = w m) (q : V) : w (turn B q x) = w m := by
    by_cases hq : q = 0
    · simpa [hq,turn] using h
    apply le_antisymm (mx _)
    by_contra! low
    have comp : (fun r => d r * w (turn B r x)) ≤ (fun r => d r * w m) :=
      fun r => mul_le_mul_of_nonneg_left (mx _) (dn r)
    have strict := (balance x).summable.tsum_lt_tsum (i := q) comp
      (mul_lt_mul_of_pos_left low (full q hq)) (dnorm.mul_right (w m)).summable
    rw [(balance x).tsum_eq,(dnorm.mul_right (w m)).tsum_eq,one_mul,h] at strict
    exact lt_irrefl _ strict
  have flat (x : V) (hx : x ≠ 0) : w x = w m := by
    obtain ⟨u,v,e⟩ := Separation.transitive alt nd mn hx
    rw [← e]
    exact step _ (step m rfl u) v
  refine ⟨?_,fun x y hx hy => (flat x hx).trans (flat y hy).symm⟩
  have inside (x : V) : x ∈ insert (0:V) s := by
    by_cases h : x = 0
    · simp [h]
    apply Finset.mem_insert_of_mem
    by_contra hx
    exact (outside x hx).not_ge (am.trans (flat x h).ge)
  exact Finite.of_injective (fun x => (⟨x,inside x⟩ : ↥(insert (0:V) s)))
    (fun _ _ e => congrArg Subtype.val e)

#print axioms stationary
end
end Census
