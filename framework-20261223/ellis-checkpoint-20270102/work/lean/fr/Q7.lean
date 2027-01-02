import FrameBase
open Matrix
namespace Frame
/-- **7. Ties crossed: the frame is a mirror.** First with second, second with first. A translation keeps products, so the values are -1. -/
theorem ties_crossed (F : M) (a0 : R0 * F * L0ᵀ = -F) (a1 : R1 * F * L1ᵀ = -F) (b0 : L0 * F * R0ᵀ = -F) (b1 : L1 * F * R1ᵀ = -F) :
    F = !![F 0 0,0,0,0; 0,-F 0 0,0,0; 0,0,-F 0 0,0; 0,0,0,-F 0 0] := by
  have p := fun x y => congrFun (congrFun a0 x) y
  have q := fun x y => congrFun (congrFun a1 x) y
  have r := fun x y => congrFun (congrFun b0 x) y
  have s := fun x y => congrFun (congrFun b1 x) y
  simp only [Matrix.mul_apply, Fin.sum_univ_four, Matrix.neg_apply, Matrix.transpose_apply] at p q r s
  have p00 := p 0 0; have p01 := p 0 1; have p02 := p 0 2; have p03 := p 0 3; have p20 := p 2 0; have p21 := p 2 1; have p22 := p 2 2; have p23 := p 2 3
  have r02 := r 0 2; have r03 := r 0 3; have r20 := r 2 0; have r21 := r 2 1; have r22 := r 2 2; have r23 := r 2 3
  have q00 := q 0 0; have q01 := q 0 1; have q02 := q 0 2; have q03 := q 0 3; have q10 := q 1 0; have q11 := q 1 1; have q12 := q 1 2; have q13 := q 1 3
  have s01 := s 0 1; have s03 := s 0 3; have s10 := s 1 0; have s11 := s 1 1; have s12 := s 1 2; have s13 := s 1 3
  clear p q r s a0 a1 b0 b1
  simp [L0, R0] at p00 p01 p02 p03 p20 p21 p22 p23 r02 r03 r20 r21 r22 r23
  simp [L1, R1] at q00 q01 q02 q03 q10 q11 q12 q13 s01 s03 s10 s11 s12 s13
  ext i j
  fin_cases i <;> fin_cases j <;> simp <;> linarith
/-- its determinant is negative, so it is a mirror and no turn -/
theorem crossed_is_a_mirror (c : ℝ) (h : c ≠ 0) : (!![c,0,0,0; 0,-c,0,0; 0,0,-c,0; 0,0,0,-c] : M).det < 0 := by
  have e : (!![c,0,0,0; 0,-c,0,0; 0,0,-c,0; 0,0,0,-c] : M) = Matrix.diagonal ![c,-c,-c,-c] := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.diagonal]
  have k : 0 < c ^ 2 * c ^ 2 := by positivity
  rw [e, Matrix.det_diagonal, Fin.prod_univ_four]
  simp
  nlinarith
/-- **a place that holds its whole tie cannot hold a frame:** both together leave nothing -/
theorem tie_or_frame (F : M) (h : F = !![F 0 0,0,0,0; 0,0,0,0; 0,0,0,0; 0,0,0,0]) (c : L0 * F * L0ᵀ = F) : F = 0 := by
  have s := congrFun (congrFun c 0) 0
  have f11 : F 1 1 = 0 := by rw [h]; rfl
  simp only [Matrix.mul_apply, Fin.sum_univ_four, Matrix.transpose_apply] at s
  simp [L0, f11] at s
  rw [h, ← s]; ext i j; fin_cases i <;> fin_cases j <;> rfl
end Frame
