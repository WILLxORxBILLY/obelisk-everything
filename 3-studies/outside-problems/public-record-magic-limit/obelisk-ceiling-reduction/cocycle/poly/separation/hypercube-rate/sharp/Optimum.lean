import Spin
open Finset
noncomputable section
namespace Cube
variable {D : Type} [DecidableEq D] [Fintype D]
structure Law (D : Type) [DecidableEq D] [Fintype D] where
  q : Site D → Site D → ℝ
  nn : ∀ i j, 0 ≤ q i j
  diag : ∀ i, q i i = 0
  total : ∑ i, ∑ j, q i j = 1

def payoff (w : Law D) (u : Ket D) := ∑ i, ∑ j, w.q i j * corr u i j
def values (w : Law D) : Set ℝ := {v | ∃ u : Ket D, ‖u‖ = 1 ∧ payoff w u = v}
def g (w : Law D) := sSup (values w)
def G₂ (D : Type) [DecidableEq D] [Fintype D] := sInf (Set.range (g (D := D)))

lemma valueBound (w : Law D) (u : Ket D) (hu : ‖u‖ = 1) : payoff w u ≤ g w := by
  have b : BddAbove (values w) := by
    refine ⟨1,?_⟩
    rintro _ ⟨v,hv,rfl⟩
    rw [← w.total]
    refine sum_le_sum fun i _ => sum_le_sum fun j _ =>
      mul_le_of_le_one_right (w.nn i j) ?_
    simpa [corr,normP,hv] using norm_inner_le_norm (𝕜 := ℂ) (P i v) (P j v)
  exact le_csSup b ⟨u,hu,rfl⟩

variable [Nonempty D]

def edges (D : Type) [DecidableEq D] [Fintype D] [Nonempty D] : Law D where
  q i j := if j ∈ nb i then 1 / ((Fintype.card (Site D):ℝ)*Fintype.card D) else 0
  nn i j := by split <;> positivity
  diag i := by simp [support]
  total := by
    simp only [← sum_filter,filter_mem_eq_inter,univ_inter,sum_const,regular,nsmul_eq_mul,card_univ]
    field_simp

lemma edgeUpper : g (edges D) ≤ 2 / Real.sqrt (Fintype.card D) := by
  obtain ⟨a,_,ha,_⟩ := axes (D := D)
  refine csSup_le (s := values (edges D)) ⟨_,a,ha,rfl⟩ ?_
  rintro _ ⟨u,hu,rfl⟩
  have e := incident u hu
  simpa only [payoff,edges,ite_mul,zero_mul,mul_one,← sum_filter,filter_mem_eq_inter,
    univ_inter,← mul_sum,div_eq_inv_mul] using e

lemma everyLaw (w : Law D) : 1 / (4 * Real.sqrt (Fintype.card D) + 2) ≤ g w := by
  obtain ⟨a,b,ha,hb,l,r⟩ := axes (D := D)
  obtain ⟨c,hc,m⟩ := allMixed (D := D)
  let k := 4 * Real.sqrt (Fintype.card D)
  have hk : 0 < k := by unfold k; positivity
  have pt (i j : Site D) : 1 ≤ corr a i j + corr b i j + k * corr c i j := by
    have aa : 0 ≤ corr a i j := norm_nonneg _
    have bb : 0 ≤ corr b i j := norm_nonneg _
    have cc : 0 ≤ k * corr c i j := mul_nonneg hk.le (norm_nonneg _)
    obtain ⟨s,x⟩ := i
    obtain ⟨t,y⟩ := j
    cases s <;> cases t
    · rw [l]; linarith
    · linarith [(div_le_iff₀ hk).mp (m x y)]
    · have e := (div_le_iff₀ hk).mp (m y x)
      rw [corrSym c] at e
      linarith
    · rw [r]; linarith
  have mass : 1 ≤ payoff w a + payoff w b + k * payoff w c := by
    rw [← w.total]
    simp only [payoff,mul_sum,← sum_add_distrib]
    refine sum_le_sum fun i _ => sum_le_sum fun j _ => ?_
    have h := mul_le_mul_of_nonneg_left (pt i j) (w.nn i j)
    linarith
  apply (div_le_iff₀ (show 0 < k+2 by positivity)).mpr
  linarith [valueBound w a ha,valueBound w b hb,mul_le_mul_of_nonneg_left
    (valueBound w c hc) hk.le]

theorem optimized :
    1 / (4 * Real.sqrt (Fintype.card D) + 2) ≤ G₂ D ∧
    G₂ D ≤ 2 / Real.sqrt (Fintype.card D) := by
  have lb : ∀ v ∈ Set.range (g (D := D)), 1 / (4 * Real.sqrt (Fintype.card D) + 2) ≤ v := by
    rintro _ ⟨w,rfl⟩
    exact everyLaw w
  exact ⟨le_csInf ⟨_,edges D,rfl⟩ lb,
    (csInf_le ⟨_,lb⟩ (Set.mem_range_self (f := g) (edges D))).trans edgeUpper⟩

theorem sharpExponent :
    1/6 ≤ Real.sqrt (Fintype.card D) * G₂ D ∧ Real.sqrt (Fintype.card D) * G₂ D ≤ 2 := by
  obtain ⟨l,h⟩ := optimized (D := D)
  have t : (1 : ℝ) ≤ Fintype.card D := by exact_mod_cast
    (show 1 ≤ Fintype.card D from Fintype.card_pos)
  have p : 0 < Real.sqrt (Fintype.card D) := by positivity
  have u : 1 ≤ Real.sqrt (Fintype.card D) := by
    nlinarith [Real.sq_sqrt (show (0:ℝ) ≤ Fintype.card D by positivity)]
  constructor
  · have a := (div_le_iff₀ (by positivity)).mp l
    have b : 0 ≤ G₂ D := le_trans (by positivity) l
    nlinarith [mul_nonneg b (sub_nonneg.mpr u)]
  · linarith [(le_div_iff₀ p).mp h]

theorem separation (h : 116 < Fintype.card D) : G₂ D < 1 / Real.sqrt 29 := by
  apply lt_of_le_of_lt (optimized (D := D)).2
  rw [div_lt_div_iff₀ (by positivity) (by positivity)]
  have l : (116:ℝ) < Fintype.card D := by exact_mod_cast h
  nlinarith [Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 29),
    Real.sq_sqrt (show (0:ℝ) ≤ Fintype.card D by positivity),
    Real.sqrt_nonneg (Fintype.card D:ℝ),Real.sqrt_nonneg 29]

end Cube
#print axioms Cube.valueBound
#print axioms Cube.edgeUpper
#print axioms Cube.everyLaw
#print axioms Cube.optimized
#print axioms Cube.sharpExponent
#print axioms Cube.separation
