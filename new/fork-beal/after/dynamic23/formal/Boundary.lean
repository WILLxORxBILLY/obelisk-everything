import Contact
import Mathlib.Algebra.Field.ZMod

set_option autoImplicit false
namespace Contact23
open Submodule Module ObeliskFundamental
variable {n k : ℕ}

def boundary (x : Fin k → V n) : State n := ⨆ i, packet (x i)

theorem boundary_iff [NeZero k] (x : Fin k → V n) (W : State n) :
    boundary x ≤ W ↔ 1 ∈ W ∧ ∀ i, x i ∈ W := by
  simp only [boundary, iSup_le_iff, packet_eq, span_le, Set.insert_subset_iff,
    Set.singleton_subset_iff, SetLike.mem_coe]
  constructor
  · intro h; exact ⟨(h 0).1, fun i => (h i).2⟩
  · exact fun h i => ⟨h.1,h.2 i⟩

theorem holds_unit [NeZero k] (x : Fin k → V n) : 1 ∈ boundary x :=
  ((boundary_iff x (boundary x)).mp le_rfl).1

theorem generate (U : State n) (h : finrank F U ≤ k) :
    ∃ x : Fin k → V n, (∀ i, x i ∈ U) ∧
      ∀ W : State n, (∀ i, x i ∈ W) → U ≤ W := by
  let b := finBasis F U
  let x (i : Fin k) := if hi : i.val < finrank F U then U.subtype (b ⟨i.val,hi⟩) else 0
  refine ⟨x,?_,?_⟩
  · intro i
    unfold x; split
    · exact Subtype.property _
    · exact zero_mem _
  · intro W hw
    have hs : span F (U.subtype '' Set.range b) = U := by
      rw [span_image,b.span_eq,U.map_subtype_top]
    rw [← hs]
    apply span_le.mpr
    rintro _ ⟨_,⟨j,rfl⟩,rfl⟩
    simpa [x,j.isLt] using hw ⟨j.val,lt_of_lt_of_le j.isLt h⟩

theorem all_boundaries [NeZero k] (hn : n ≤ k+1) [NeZero n] (W : State n) :
    (∃ x : Fin k → V n, boundary x = W) ↔ (1 : V n) ∈ W := by
  constructor
  · rintro ⟨x,rfl⟩; exact holds_unit x
  intro hw
  let U : State n := W ⊓ LinearMap.ker (LinearMap.proj (R:=F) (φ:=fun _ : Fin n => F) 0)
  have zero_at (v : V n) (h : v ∈ U) : v 0 = 0 := h.2
  have lt : U < W := by
    refine lt_of_le_not_ge inf_le_left ?_
    intro he
    exact one_ne_zero (zero_at 1 (he hw))
  have hu := finrank_lt_finrank_of_lt lt
  have hw' : finrank F W ≤ n := by simpa [V,finrank_pi] using W.finrank_le
  obtain ⟨x,hx,hmin⟩ := generate U (show finrank F U ≤ k by omega)
  have hb := (boundary_iff x (boundary x)).mp le_rfl
  refine ⟨x, le_antisymm ((boundary_iff x W).mpr ⟨hw,fun i => (hx i).1⟩) ?_⟩
  intro v hv
  have hu' : v - v 0 • (1 : V n) ∈ U := by
    refine ⟨W.sub_mem hv (W.smul_mem _ hw),LinearMap.mem_ker.mpr ?_⟩
    change (v - v 0 • (1 : V n)) 0 = 0
    simp
  have hf := (boundary x).add_mem (hmin _ hb.2 hu') ((boundary x).smul_mem (v 0) hb.1)
  simpa only [sub_add_cancel] using hf

noncomputable def gain (W : State n) (x : V n) : ℕ :=
  finrank F (W ⊔ packet x : State n) - finrank F W

theorem update (W : State n) (hw : 1 ∈ W) (x : V n) :
    W ⊔ packet x = W ⊔ span F {x} := by
  rw [packet_eq,span_insert,← sup_assoc,sup_eq_left.mpr ((span_singleton_le_iff_mem _ _).mpr hw)]

theorem gain_zero (W : State n) (hw : 1 ∈ W) (x : V n) :
    gain W x = 0 ↔ x ∈ W := by
  unfold gain
  rw [update W hw, ← span_singleton_le_iff_mem, ← sup_eq_left]
  constructor
  · intro h
    by_contra hne
    have lt : W < W ⊔ span F {x} := lt_of_le_of_ne le_sup_left (Ne.symm hne)
    have := finrank_lt_finrank_of_lt lt
    omega
  · intro h; rw [h,Nat.sub_self]

theorem gain_one (W : State n) (hw : 1 ∈ W) (x : V n) (notmem : x ∉ W) :
    gain W x = 1 := by
  have hu := mt (gain_zero W hw x).mp notmem
  have hx : x ≠ 0 := by rintro rfl; exact notmem (zero_mem _)
  have he := W.finrank_sup_add_finrank_inf_eq (span F {x})
  rw [finrank_span_singleton hx] at he
  unfold gain at hu ⊢
  rw [update W hw] at hu ⊢
  omega

theorem service_exact [NeZero k] (x y : Fin k → V n) :
    gain (boundary x) = gain (boundary y) ↔ boundary x = boundary y := by
  refine ⟨?_,fun h => congrArg gain h⟩
  intro eq
  ext u
  rw [← gain_zero _ (holds_unit x), ← gain_zero _ (holds_unit y), eq]

theorem force_iff [NeZero k] {Z : Type} (r : (Fin k → V n) → Z) :
    Reads r (fun x => gain (boundary x)) ↔ Reads r boundary := by
  simp only [fibre_iff, service_exact]

#print axioms boundary_iff
#print axioms holds_unit
#print axioms generate
#print axioms all_boundaries
#print axioms update
#print axioms gain_zero
#print axioms gain_one
#print axioms service_exact
#print axioms force_iff
end Contact23
