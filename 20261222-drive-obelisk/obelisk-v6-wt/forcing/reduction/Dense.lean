import Reconstruct
import Mathlib.Topology.Algebra.Order.Archimedean
import Mathlib.Topology.DenseEmbedding

/-! Passing to real coefficients after the form is known. The only
continuity used here is that of the resulting polynomial in the four
unaligned coordinates. -/
namespace Forcing.Reconstruction
noncomputable section

private def rawScore (p q x y : ℝ) (v : ℝ × ℝ × ℝ × ℝ) :=
  score (obs p q x y) (align ⟨v.1,v.2.1,v.2.2.1,v.2.2.2⟩)

private theorem rawContinuous (p q x y : ℝ) : Continuous (rawScore p q x y) := by
  unfold rawScore
  simp only [score,obs,align,dot]
  fun_prop

private theorem rawDense :
    DenseRange (Prod.map ((↑) : ℚ → ℝ) (Prod.map ((↑) : ℚ → ℝ)
      (Prod.map ((↑) : ℚ → ℝ) ((↑) : ℚ → ℝ)))) := by
  have h : DenseRange ((↑) : ℚ → ℝ) := Rat.denseRange_cast
  exact h.prodMap (h.prodMap (h.prodMap h))

private def unalign (v : V) : ℝ × ℝ × ℝ × ℝ :=
  ((align v).a,(align v).b,(align v).c,(align v).d)

private theorem raw_agree (p q x y : ℝ) (v : V) :
    rawScore p q x y (unalign v) = score (obs p q x y) v := by
  change score (obs p q x y) (align (align v)) = _
  rw [involutive v]

theorem dense_nonneg {p q x y : ℝ}
    (h : ∀ a b c d : ℚ, 0 ≤ score (obs p q x y) (align ⟨a,b,c,d⟩)) (v : V) :
    0 ≤ score (obs p q x y) v := by
  rw [← raw_agree]
  refine rawDense.induction_on (unalign v) (isClosed_le continuous_const (rawContinuous p q x y)) ?_
  exact fun ⟨a,b,c,d⟩ => h a b c d

theorem dense_unique {p q x y r s t u : ℝ}
    (h : ∀ a b c d : ℚ, score (obs p q x y) (align ⟨a,b,c,d⟩) =
      score (obs r s t u) (align ⟨a,b,c,d⟩)) :
    score (obs p q x y) = score (obs r s t u) := by
  have e := rawDense.equalizer (rawContinuous p q x y) (rawContinuous r s t u)
    (funext fun ⟨a,b,c,d⟩ => h a b c d)
  funext v
  rw [← raw_agree,← raw_agree r s t u,e]

end
end Forcing.Reconstruction
#print axioms Forcing.Reconstruction.dense_nonneg
#print axioms Forcing.Reconstruction.dense_unique
