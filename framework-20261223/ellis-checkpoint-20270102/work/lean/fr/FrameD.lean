import FrameBase
open Matrix
namespace Frame
/-- what two joint turns leave alone (used twice) -/
theorem kept_by_turns (E : M) (h0 : E * T0 = T0 * E) (h1 : E * T1 = T1 * E) :
    E = !![E 0 0,0,0,0; 0,E 1 1,0,0; 0,0,E 1 1,0; 0,0,0,E 1 1] := by
  have p := fun x y => congrFun (congrFun h0 x) y
  have q := fun x y => congrFun (congrFun h1 x) y
  simp only [Matrix.mul_apply, Fin.sum_univ_four] at p q
  have p02 := p 0 2; have p03 := p 0 3; have p12 := p 1 2; have p13 := p 1 3; have p20 := p 2 0; have p30 := p 3 0
  have p21 := p 2 1; have p31 := p 3 1; have p22 := p 2 2; have p23 := p 2 3
  have q01 := q 0 1; have q03 := q 0 3; have q10 := q 1 0; have q30 := q 3 0; have q12 := q 1 2; have q32 := q 3 2
  have q21 := q 2 1; have q23 := q 2 3; have q11 := q 1 1; have q13 := q 1 3
  clear p q h0 h1
  simp [T0] at p02 p03 p12 p13 p20 p30 p21 p31 p22 p23
  simp [T1] at q01 q03 q10 q30 q12 q32 q21 q23 q11 q13
  ext i j
  fin_cases i <;> fin_cases j <;> simp <;> linarith
end Frame
