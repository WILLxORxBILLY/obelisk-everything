import FrameBase
open Matrix
namespace Frame
/-- **6b. Leave out the fact of all four, and the frame in that plane is open by one turn.** That turn is made by the shared meaning, the kept item (step 68). -/
theorem ties_alone_leave_a_turn (F : M) (a : P0 * F = -F) (b : F * P0ᵀ = -F) (c : L0 * F * L0ᵀ = F) :
    F = !![F 0 0,F 0 1,0,0; -F 0 1,F 0 0,0,0; 0,0,0,0; 0,0,0,0] := by
  have p := fun x y => congrFun (congrFun a x) y
  have r := fun x y => congrFun (congrFun b x) y
  have s := fun x y => congrFun (congrFun c x) y
  simp only [Matrix.mul_apply, Fin.sum_univ_four, Matrix.neg_apply, Matrix.transpose_apply] at p r s
  have p20 := p 2 0; have p21 := p 2 1; have p22 := p 2 2; have p23 := p 2 3
  have p30 := p 3 0; have p31 := p 3 1; have p32 := p 3 2; have p33 := p 3 3
  have r02 := r 0 2; have r03 := r 0 3; have r12 := r 1 2; have r13 := r 1 3
  have s11 := s 1 1; have s10 := s 1 0
  clear p r s a b c
  simp [P0] at p20 p21 p22 p23 p30 p31 p32 p33 r02 r03 r12 r13
  simp [L0] at s11 s10
  ext i j
  fin_cases i <;> fin_cases j <;> simp <;> linarith
end Frame
