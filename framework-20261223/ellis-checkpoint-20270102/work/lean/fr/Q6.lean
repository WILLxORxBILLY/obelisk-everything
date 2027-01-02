import FrameBase
open Matrix
namespace Frame
/-- **5. All ties inside the places: only time goes over.** Each place holds its own translation, and nothing is shared. -/
theorem ties_inside (F : M) (a0 : P0 * F = -F) (a1 : P1 * F = -F) (b0 : F * P0ᵀ = -F) (b1 : F * P1ᵀ = -F) :
    F = !![F 0 0,0,0,0; 0,0,0,0; 0,0,0,0; 0,0,0,0] := by
  have p := fun x y => congrFun (congrFun a0 x) y
  have q := fun x y => congrFun (congrFun a1 x) y
  have r := fun x y => congrFun (congrFun b0 x) y
  have s := fun x y => congrFun (congrFun b1 x) y
  simp only [Matrix.mul_apply, Fin.sum_univ_four, Matrix.neg_apply, Matrix.transpose_apply] at p q r s
  have p2 := p 2; have p3 := p 3; have q1 := q 1; have r0 := r 0; have s0 := s 0
  simp [P0] at p2 p3
  simp [P1] at q1
  have r02 := r0 2; have r03 := r0 3; have s01 := s0 1
  simp [P0] at r02 r03
  simp [P1] at s01
  have p20 := p2 0; have p21 := p2 1; have p22 := p2 2; have p23 := p2 3
  have p30 := p3 0; have p31 := p3 1; have p32 := p3 2; have p33 := p3 3
  have q10 := q1 0; have q11 := q1 1; have q12 := q1 2; have q13 := q1 3
  ext i j
  fin_cases i <;> fin_cases j <;> simp <;> linarith
/-- **6. One meaning shared by all four: time and one axis go over.** Each place holds one fact, one is held across, and one by all four. -/
theorem one_shared_meaning (F : M) (a : P0 * F = -F) (b : F * P0ᵀ = -F) (c : L0 * F * L0ᵀ = F) (d : P1 * F * P1ᵀ = F) :
    F = !![F 0 0,0,0,0; 0,F 0 0,0,0; 0,0,0,0; 0,0,0,0] := by
  have p := fun x y => congrFun (congrFun a x) y
  have r := fun x y => congrFun (congrFun b x) y
  have s := fun x y => congrFun (congrFun c x) y
  have t := fun x y => congrFun (congrFun d x) y
  simp only [Matrix.mul_apply, Fin.sum_univ_four, Matrix.neg_apply, Matrix.transpose_apply] at p r s t
  have p20 := p 2 0; have p21 := p 2 1; have p22 := p 2 2; have p23 := p 2 3
  have p30 := p 3 0; have p31 := p 3 1; have p32 := p 3 2; have p33 := p 3 3
  have r02 := r 0 2; have r03 := r 0 3; have r12 := r 1 2; have r13 := r 1 3
  have s11 := s 1 1; have t01 := t 0 1; have t10 := t 1 0
  clear p r s t a b c d
  simp [P0] at p20 p21 p22 p23 p30 p31 p32 p33 r02 r03 r12 r13
  simp [L0] at s11
  simp [P1] at t01 t10
  ext i j
  fin_cases i <;> fin_cases j <;> simp <;> linarith
end Frame
