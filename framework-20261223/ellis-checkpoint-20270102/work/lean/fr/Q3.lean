import FrameBase
open Matrix
namespace Frame
/-- a map that commutes with every act here is a number -/
theorem kept_by_acts (F : M) (h0 : F * L0 = L0 * F) (h1 : F * L1 = L1 * F) (g0 : F * R0 = R0 * F) (g1 : F * R1 = R1 * F) :
    F = !![F 0 0,0,0,0; 0,F 0 0,0,0; 0,0,F 0 0,0; 0,0,0,F 0 0] := by
  have p := fun x y => congrFun (congrFun h0 x) y
  have q := fun x y => congrFun (congrFun h1 x) y
  have r := fun x y => congrFun (congrFun g0 x) y
  have s := fun x y => congrFun (congrFun g1 x) y
  simp only [Matrix.mul_apply, Fin.sum_univ_four] at p q r s
  have p00 := p 0 0; have p01 := p 0 1; have p02 := p 0 2; have p03 := p 0 3; have p20 := p 2 0; have p21 := p 2 1; have p22 := p 2 2; have p23 := p 2 3
  have r00 := r 0 0; have r01 := r 0 1; have r02 := r 0 2; have r03 := r 0 3; have r20 := r 2 0; have r21 := r 2 1; have r22 := r 2 2; have r23 := r 2 3
  have q00 := q 0 0; have q01 := q 0 1; have q02 := q 0 2; have q03 := q 0 3; have q10 := q 1 0; have q11 := q 1 1; have q12 := q 1 2; have q13 := q 1 3
  have s00 := s 0 0; have s01 := s 0 1; have s02 := s 0 2; have s03 := s 0 3; have s10 := s 1 0; have s11 := s 1 1; have s12 := s 1 2; have s13 := s 1 3
  clear p q r s h0 h1 g0 g1
  simp [L0] at p00 p01 p02 p03 p20 p21 p22 p23
  simp [R0] at r00 r01 r02 r03 r20 r21 r22 r23
  simp [L1] at q00 q01 q02 q03 q10 q11 q12 q13
  simp [R1] at s00 s01 s02 s03 s10 s11 s12 s13
  ext i j
  fin_cases i <;> fin_cases j <;> simp <;> linarith
end Frame
