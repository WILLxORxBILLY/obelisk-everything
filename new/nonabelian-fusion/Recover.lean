import Mathlib.Analysis.InnerProductSpace.Projection.Submodule
import Mathlib.Analysis.InnerProductSpace.Projection.FiniteDimensional

/- Recover a line of sections by overlap equations alone. Only the input
rows enter the approximants. A section witnessing existence is used in
the correctness proof, never as an input to the construction. -/
open Filter Topology Submodule
noncomputable section
set_option autoImplicit false
namespace Recover
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
  [CompleteSpace H] (r : ℕ → H)

def rows (n : ℕ) : Submodule ℂ H :=
  span ℂ (r '' (↑(Finset.range n) : Set ℕ))

instance (n : ℕ) : FiniteDimensional ℂ (rows r n) :=
  FiniteDimensional.span_of_finite _ ((Finset.finite_toSet _).image _)

omit [CompleteSpace H] in
theorem grows : Monotone (rows r) := by
  intro i j h
  apply span_mono
  exact Set.image_mono (Finset.coe_subset.mpr (Finset.range_mono h))

def total : Submodule ℂ H := (⨆ n, rows r n).topologicalClosure
instance : CompleteSpace (total r) := (show IsClosed ((total r : Submodule ℂ H) : Set H)
  from isClosed_closure).completeSpace_coe

def valid (x : H) := ∀ j, inner ℂ (r j) x = 0
omit [CompleteSpace H] in
theorem equations (x : H) : x ∈ (total r)ᗮ ↔ valid r x := by
  constructor
  · intro h j
    apply (mem_orthogonal _ _).mp h
    apply le_topologicalClosure
    refine (le_iSup (rows r) (j+1)) ?_
    apply subset_span
    exact ⟨j,by simp,rfl⟩
  intro h
  have le : total r ≤ (ℂ ∙ x)ᗮ := by
    apply topologicalClosure_minimal _ _ (isClosed_orthogonal _)
    apply iSup_le
    intro j
    apply span_le.mpr
    rintro _ ⟨i,_,rfl⟩
    rw [SetLike.mem_coe,mem_orthogonal_singleton_iff_inner_right,← inner_conj_symm]
    simp [h i]
  exact (mem_orthogonal _ _).mpr fun y hy =>
    (mem_orthogonal' _ _).mp (le hy) x (mem_span_singleton_self _)

def approx (n : ℕ) (b : H) := b - (rows r n).starProjection b
def recover (b : H) := b - (total r).starProjection b

theorem convergence (b : H) :
    Tendsto (fun n => approx r n b) atTop (𝓝 (recover r b)) :=
  tendsto_const_nhds.sub (starProjection_tendsto_closure_iSup (rows r) (grows r) b)

theorem solution (b : H) : valid r (recover r b) :=
  (equations r _).mp (sub_starProjection_mem_orthogonal _)

theorem pair (b v : H) (hv : valid r v) :
    inner ℂ (recover r b) v = inner ℂ b v := by
  have h := (mem_orthogonal _ _).mp ((equations r v).mpr hv)
    _ ((total r).starProjection_apply_mem b)
  rw [recover,inner_sub_left,h,sub_zero]

theorem nonzero (b v : H) (hv : valid r v) (hb : inner ℂ b v ≠ 0) :
    recover r b ≠ 0 := by
  intro e
  apply hb
  rw [← pair r b v hv,e,inner_zero_left]

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℂ V]
def result (ev : H →L[ℂ] V) := Set.range (fun b => ev (recover r b))

theorem limit (ev : H →L[ℂ] V) (b : H) :
    Tendsto (fun n => ev (approx r n b)) atTop (𝓝 (ev (recover r b))) :=
  ev.continuous.continuousAt.tendsto.comp (convergence r b)

theorem reproduce (v : H) (h : valid r v) : recover r v = v := by
  have e := starProjection_eq_self_iff.mpr ((equations r v).mpr h)
  rw [starProjection_orthogonal] at e
  exact e

theorem image (ev : H →L[ℂ] V) (x : V) :
    x ∈ result r ev ↔ ∃ v, valid r v ∧ ev v = x := by
  constructor
  · rintro ⟨b,rfl⟩
    exact ⟨_,solution r b,rfl⟩
  · rintro ⟨v,h,rfl⟩
    exact ⟨v,congrArg ev (reproduce r v h)⟩

theorem identifies (ev : H →L[ℂ] V) (v : H) (h : valid r v)
    (rigid : ∀ x, valid r x → ∃ c : ℂ, x = c • v) :
    result r ev = ↑(ℂ ∙ ev v) := by
  ext x
  rw [image,SetLike.mem_coe,mem_span_singleton]
  constructor
  · rintro ⟨w,hw,rfl⟩
    obtain ⟨c,rfl⟩ := rigid w hw
    exact ⟨c,(map_smul ev c v).symm⟩
  · rintro ⟨c,rfl⟩
    exact ⟨c • v,fun j => by rw [inner_smul_right,h j,mul_zero],map_smul ev c v⟩

/-- Only the solution sets have to correspond. -/
theorem transport {K : Type} [NormedAddCommGroup K] [InnerProductSpace ℂ K]
    [CompleteSpace K] (s : ℕ → K) (ev : H →L[ℂ] V) (ew : K →L[ℂ] V)
    (T : V → V) (f : H → K)
    (go : ∀ x, valid r x → valid s (f x) ∧ ew (f x) = T (ev x))
    (back : ∀ y, valid s y → ∃ x, valid r x ∧ f x = y) :
    T '' result r ev = result s ew := by
  ext z
  rw [image]
  constructor
  · rintro ⟨u,hu,rfl⟩
    obtain ⟨x,hx,rfl⟩ := (image r ev u).mp hu
    exact ⟨f x,go x hx⟩
  · rintro ⟨y,hy,rfl⟩
    obtain ⟨x,hx,rfl⟩ := back y hy
    exact ⟨ev x,(image r ev _).mpr ⟨x,hx,rfl⟩,(go x hx).2.symm⟩

#print axioms equations
#print axioms convergence
#print axioms nonzero
#print axioms limit
#print axioms reproduce
#print axioms identifies
#print axioms transport
end Recover
