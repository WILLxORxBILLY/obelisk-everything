import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Topology.Connected.Clopen
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.Linarith
set_option autoImplicit false
namespace IndexProof

-- The hyperplane preimage carries the subspace topology.
theorem exhaust {X : Type*} [TopologicalSpace X] (D : Set X)
    (ho : IsOpen D) (hc : IsClosed D) (hne : D.Nonempty) (centre : X)
    (paths : ∀ x : X, ∃ p : ℝ → X, ContinuousOn p (Set.Icc 0 1) ∧
        p 0 = x ∧ p 1 = centre) : D = Set.univ := by
  have hcl : IsClopen D := ⟨hc, ho⟩
  have along (x : X) : x ∈ D ↔ centre ∈ D := by
    obtain ⟨p,hp,hx,hy⟩ := paths x
    have h := isPreconnected_Icc.image p hp
    have a : x ∈ p '' Set.Icc 0 1 := ⟨0,⟨le_rfl,zero_le_one⟩,hx⟩
    have b : centre ∈ p '' Set.Icc 0 1 := ⟨1,⟨zero_le_one,le_rfl⟩,hy⟩
    exact ⟨fun t => h.subset_isClopen hcl ⟨x,a,t⟩ b,
           fun t => h.subset_isClopen hcl ⟨centre,b,t⟩ a⟩
  obtain ⟨x,hx⟩ := hne
  exact Set.eq_univ_of_forall (fun y => (along y).mpr ((along x).mp hx))

theorem no_missing_edge {Z K : Type*} [TopologicalSpace Z] [Zero K]
    (coef : Z → K) (R : Set Z) (hr : R.Nonempty) (hz : ∀ z ∈ R, coef z = 0)
    (cl : IsClosed R) (op : IsOpen {z : {z // coef z = 0} | z.val ∈ R})
    (centre : {z // coef z = 0})
    (paths : ∀ x : {z // coef z = 0}, ∃ p : ℝ → {z // coef z = 0},
      ContinuousOn p (Set.Icc 0 1) ∧ p 0 = x ∧ p 1 = centre)
    (star : Z) (cross : star ∉ R) : coef star ≠ 0 := by
  obtain ⟨z,hz'⟩ := hr
  have he := exhaust _ op (cl.preimage continuous_subtype_val)
    ⟨⟨z,hz z hz'⟩,hz'⟩ centre paths
  intro h
  apply cross
  change (⟨star,h⟩ : {z // coef z = 0}) ∈ {x : {z // coef z = 0} | x.val ∈ R}
  rw [he]
  exact Set.mem_univ _

-- x,y,z are the Gram images of the three input coordinates.
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
theorem gram_identity (x y z : V) :
    3 * (‖x‖^2 + ‖y‖^2 + ‖z‖^2) - ‖x+y+z‖^2 =
      ‖x-y‖^2 + ‖x-z‖^2 + ‖y-z‖^2 := by
  simp only [norm_add_sq_real, norm_sub_sq_real, inner_add_left]
  linarith

theorem complete_bound (x y z : V) (e p f o : ℝ)
    (he : 0 ≤ e) (hp : 0 ≤ p) (hf : 0 ≤ f) (ho : 0 ≤ o) :
    ‖x+y+z‖^2 + p + o ≤
      6 * ((‖x‖^2 + ‖y‖^2 + ‖z‖^2 + e) / 2 + (p + f) / 2 + o) := by
  linarith [gram_identity x y z, sq_nonneg ‖x-y‖, sq_nonneg ‖x-z‖, sq_nonneg ‖y-z‖]

theorem sharp (c : ℝ) (test : ∀ x y z : ℝ,
    ‖x+y+z‖^2 ≤ c * ((‖x‖^2 + ‖y‖^2 + ‖z‖^2) / 2)) : 6 ≤ c := by
  have h := test 1 1 1
  simp only [Real.norm_eq_abs, sq_abs] at h
  linarith

#print axioms exhaust
#print axioms no_missing_edge
#print axioms gram_identity
#print axioms complete_bound
#print axioms sharp
end IndexProof
