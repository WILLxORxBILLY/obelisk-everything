import Symmetry
open Filter Topology
noncomputable section
namespace Cube
variable (D : Type) [DecidableEq D] [Fintype D] [Nonempty D]

theorem sandwich :
    g (edges D) / (1 + 20*g (edges D)) ≤ G₂ D ∧ G₂ D ≤ g (edges D) := by
  have hp : 0 < g (edges D) := lt_of_lt_of_le (by positivity) (everyLaw _)
  have lb : ∀ x ∈ Set.range (g (D := D)), g (edges D) / (1 + 20*g (edges D)) ≤ x := by
    rintro _ ⟨w,rfl⟩
    rw [div_le_iff₀ (by positivity)]
    linarith only [mul_le_mul_of_nonneg_right (restBound w) hp.le,edgeBound w]
  exact ⟨le_csInf ⟨_,edges D,rfl⟩ lb,csInf_le ⟨_,lb⟩ (Set.mem_range_self (f := g) (edges D))⟩

theorem relative :
    1 ≤ g (edges D) / G₂ D ∧ g (edges D) / G₂ D ≤ 1 + 40 / Real.sqrt (Fintype.card D) := by
  obtain ⟨a,b⟩ := sandwich D
  have t : 0 < G₂ D := lt_of_lt_of_le (by positivity) (optimized (D := D)).1
  have u := t.trans_le b
  rw [div_le_iff₀ (by positivity)] at a
  rw [le_div_iff₀ t,div_le_iff₀ t]
  constructor
  · simpa using b
  calc
    _ ≤ (1+20*g (edges D)) * G₂ D := by linarith
    _ ≤ _ := by
      apply mul_le_mul_of_nonneg_right _ t.le
      have k := edgeUpper (D := D)
      simp only [div_eq_mul_inv] at k ⊢
      linarith

theorem scaledGap :
    0 ≤ Real.sqrt (Fintype.card D) * (g (edges D) - G₂ D) ∧
    Real.sqrt (Fintype.card D) * (g (edges D) - G₂ D) ≤ 80 / Real.sqrt (Fintype.card D) := by
  have u := (sandwich D).2
  have t : 0 < G₂ D := lt_of_lt_of_le (by positivity) (optimized (D := D)).1
  have p := (div_le_iff₀ t).mp (relative D).2
  have s : 0 < Real.sqrt (Fintype.card D) := by positivity
  have e := mul_le_mul_of_nonneg_left (sharpExponent (D := D)).2 (show 0 ≤ 40/Real.sqrt (Fintype.card D) by positivity)
  refine ⟨mul_nonneg s.le (sub_nonneg.mpr u),?_⟩
  have k := mul_le_mul_of_nonneg_left p s.le
  simp only [div_eq_mul_inv] at k e ⊢
  linarith only [k,e]

abbrev Dim (n : ℕ) := Fin (n+1)
def uniform (n : ℕ) := g (edges (Dim n))
def optimum (n : ℕ) := G₂ (Dim n)
def root (n : ℕ) := Real.sqrt (Fintype.card (Dim n))

lemma roots : Tendsto root atTop atTop := by
  apply Real.tendsto_sqrt_atTop.comp
  apply tendsto_natCast_atTop_atTop.comp
  simpa [Dim] using (tendsto_add_atTop_nat 1)

theorem ratioLimit : Tendsto (fun n => uniform n / optimum n) atTop (𝓝 1) := by
  have h : Tendsto (fun n => 1 + 40/root n) atTop (𝓝 1) := by
    simpa using (tendsto_const_nhds (x := (1:ℝ))).add (roots.const_div_atTop 40)
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds h
    (fun n => (relative (Dim n)).1) (fun n => (relative (Dim n)).2)

theorem gapLimit : Tendsto (fun n => root n * (uniform n - optimum n)) atTop (𝓝 0) :=
  tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds (roots.const_div_atTop 80)
    (fun n => (scaledGap (Dim n)).1) (fun n => (scaledGap (Dim n)).2)

theorem sameLimit (c : ℝ) :
    Tendsto (fun n => root n * optimum n) atTop (𝓝 c) ↔
    Tendsto (fun n => root n * uniform n) atTop (𝓝 c) := by
  constructor
  · intro h
    simpa only [add_zero,mul_sub,add_sub_cancel] using h.add gapLimit
  · intro h
    simpa only [sub_zero,mul_sub,sub_sub_cancel] using h.sub gapLimit

#print axioms sandwich
#print axioms relative
#print axioms scaledGap
#print axioms roots
#print axioms ratioLimit
#print axioms gapLimit
#print axioms sameLimit
end Cube
