import Spectrum
open Module LinearMap Submodule Filter Topology ConfinementClock
open scoped InnerProductSpace
noncomputable section
namespace TP
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
abbrev CL (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℂ H] := H →L[ℂ] H
def br (u : Op H) : Op H →ₗ[ℂ] CL H :=
  LinearMap.toContinuousLinearMap.toLinearMap.comp (
  { toFun := fun f => u * f - f * u
    map_add' := by intros; simp only [mul_add,add_mul]; abel
    map_smul' := by intros; simp [smul_sub] } : Op H →ₗ[ℂ] Op H)
lemma rankLimit {V W : Type} [AddCommGroup V] [Module ℂ V] [NormedAddCommGroup W]
    [NormedSpace ℂ W] [FiniteDimensional ℂ V] (f : V →ₗ[ℂ] W)
    (g : ℕ → V →ₗ[ℂ] W) (h : ∀ n, finrank ℂ (range (g n)) ≤ finrank ℂ (range f))
    (t : ∀ v, Tendsto (fun n => g n v) atTop (𝓝 (f v)))
    {y : W} (s : ℕ → W) (e : ∀ n, s n ∈ range (g n)) (l : Tendsto s atTop (𝓝 y)) :
    y ∈ range f := by
  by_contra bad
  let b := finBasis ℂ (range f)
  choose a ha using fun i => (b i).property
  have hi := b.linearIndependent.map' (range f).subtype (ker_eq_bot.mpr (injective_subtype _))
  have hy : y ∉ span ℂ (Set.range ((range f).subtype ∘ b)) := by
    exact fun w => bad (span_le.mpr (by rintro _ ⟨i,rfl⟩; exact (b i).property) w)
  let w := fun n (o : Option (Fin (finrank ℂ (range f)))) => o.casesOn' (s n) (fun i => g n (a i))
  have lt : Tendsto w atTop (𝓝 (fun o => o.casesOn' y ((range f).subtype ∘ b))) := by
    apply tendsto_pi_nhds.mpr
    rintro (_|i)
    · exact l
    · change Tendsto (fun n => g n (a i)) atTop (𝓝 ((b i) : W))
      rw [← ha i]
      exact t _
  obtain ⟨n,hn⟩ := (lt.eventually (isOpen_setOfPred_linearIndependent.eventually_mem
    (hi.option hy))).exists
  have hw : ∀ i, w n i ∈ range (g n) := by
    rintro (_|i)
    · exact e n
    · exact mem_range_self _ _
  let z := fun i => (⟨w n i,hw i⟩ : range (g n))
  have hz : LinearIndependent ℂ z := LinearIndependent.of_comp (range (g n)).subtype hn
  have q := hz.fintype_card_le_finrank.trans (h n)
  simp at q
theorem tangent (u p : Op H) (a : ℕ → Op H) (c : ℕ → ℂ)
    (maximal : ∀ n, finrank ℂ (range (br (a n))) ≤ finrank ℂ (range (br u)))
    (t : ∀ v, Tendsto (fun n => br (a n) v) atTop (𝓝 (br u v)))
    (l : ∀ v, Tendsto (fun n => c n • (br (a n) v - br u v)) atTop (𝓝 (br (u*p) v)))
    (v : Op H) (comm : u*v = v*u) : ∃ w : Op H, u*w-w*u = (u*p)*v-v*(u*p) := by
  have h : br u v = 0 := by
    change LinearMap.toContinuousLinearMap (u*v-v*u) = 0
    rw [comm,sub_self,map_zero]
  obtain ⟨w,hw⟩ := rankLimit (br u) (fun n => br (a n)) maximal t _ (by
    intro n
    rw [h,sub_zero]
    exact smul_mem _ _ (mem_range_self _ _)) (l v)
  exact ⟨w,LinearMap.toContinuousLinearMap.injective hw⟩
#print axioms TP.rankLimit
#print axioms TP.tangent
