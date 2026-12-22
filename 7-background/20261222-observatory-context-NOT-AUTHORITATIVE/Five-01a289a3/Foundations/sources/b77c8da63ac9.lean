import Action
namespace Persistence
open Otherness.Return
noncomputable section
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}

/-- A pair can be correlated. A uniform two-sided bound on its likelihood
ratio to the independent law suffices under invariance of the pair. -/
theorem joint (alt : B.IsAlt) (nd : B.Nondegenerate)
    (w : V → ℝ) (J : V → V → ℝ) (nn : ∀ x, 0 ≤ w x) (w0 : w 0 = 0)
    (norm : HasSum w 1) (full : ∀ x, x ≠ 0 → 0 < w x)
    {c C : ℝ} (cp : 0 < c) (ratio : c ≤ C)
    (low : ∀ x q, c * (w x * w q) ≤ J x q)
    (high : ∀ x q, J x q ≤ C * (w x * w q))
    (stable : ∀ x q, J (turn B q x) q = J x q) :
    Finite V ∧ ∀ x y : V, x ≠ 0 → y ≠ 0 → c*c*w x ≤ C*C*w y := by
  classical
  have Cp := cp.trans_le ratio
  have step (x q : V) : c * w x ≤ C * w (turn B q x) := by
    by_cases zero : q = 0
    · simpa [turn,zero] using mul_le_mul_of_nonneg_right ratio (nn x)
    apply le_of_mul_le_mul_right _ (full q zero)
    rw [mul_assoc,mul_assoc]
    exact (low x q).trans ((stable x q).ge.trans (high _ _))
  have flat (x y : V) (hx : x ≠ 0) (hy : y ≠ 0) : c*c*w x ≤ C*C*w y := by
    obtain ⟨u,v,e⟩ := Separation.transitive alt nd hx hy
    rw [← e,mul_assoc,mul_assoc]
    exact (mul_le_mul_of_nonneg_left (step x u) cp.le).trans (by
      rw [mul_left_comm]
      exact mul_le_mul_of_nonneg_left (step _ v) Cp.le)
  refine ⟨?_,flat⟩
  have ex : ∃ a, a ≠ (0:V) := by
    by_contra! h
    have eq : w = fun _ => 0 := funext (fun x => (congrArg w (h x)).trans w0)
    rw [eq] at norm
    exact one_ne_zero (norm.unique hasSum_zero)
  obtain ⟨a,ha⟩ := ex
  let d := c*c*w a / (C*C)
  have dp : 0 < d := div_pos (mul_pos (mul_pos cp cp) (full a ha)) (mul_pos Cp Cp)
  have tend : Filter.Tendsto (fun s : Finset V => ∑ t ∈ s, w t) Filter.atTop (nhds 1) := norm
  obtain ⟨s,hs⟩ := (tend.eventually (lt_mem_nhds (show 1-d < 1 by linarith))).exists
  change 1-d < ∑ t ∈ s, w t at hs
  have inside (x : V) : x ∈ insert (0:V) s := by
    by_cases z : x = 0
    · simp [z]
    apply Finset.mem_insert_of_mem
    by_contra hx
    have bound : d ≤ w x := (div_le_iff₀ (mul_pos Cp Cp)).mpr
      (by rw [mul_comm (w x)]; exact flat a x ha z)
    have h := norm.summable.sum_le_tsum (insert x s) (fun i _ => nn i)
    rw [Finset.sum_insert hx,norm.tsum_eq] at h
    linarith
  exact Finite.of_injective (fun x => (⟨x,inside x⟩ : ↥(insert (0:V) s)))
    (fun _ _ e => congrArg Subtype.val e)

#print axioms joint
end
end Persistence
