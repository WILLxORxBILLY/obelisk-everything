import Mathlib
/-! # Three joined edges as directions. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 26, 2026; explanations rewritten Dec 27.
Each edge has two directions, 0 and 1. Three edges: eight. J, X, Y act on one edge: J takes 0 to 1 and 1 to minus 0, X keeps 0 and flips
the sign of 1, Y = J after X trades the two. L k, R k are the charged words of two planes, exactly as in the earlier files. -/
open Matrix
namespace Directions
abbrev V8 := Fin 2 → Fin 2 → Fin 2 → ℝ
abbrev V := Fin 4 → ℝ
def J1 (f : V8) : V8 := fun p q r => if p = 0 then -f 1 q r else f 0 q r
def J2 (f : V8) : V8 := fun p q r => if q = 0 then -f p 1 r else f p 0 r
def J3 (f : V8) : V8 := fun p q r => if r = 0 then -f p q 1 else f p q 0
def X1 (f : V8) : V8 := fun p q r => if p = 0 then f p q r else -f p q r
def X2 (f : V8) : V8 := fun p q r => if q = 0 then f p q r else -f p q r
def X3 (f : V8) : V8 := fun p q r => if r = 0 then f p q r else -f p q r
def Y1 (f : V8) : V8 := J1 (X1 f)
def Y2 (f : V8) : V8 := J2 (X2 f)
def Y3 (f : V8) : V8 := J3 (X3 f)
def g (f : V8) : V8 := X1 (X2 (X3 f))
def L0 : Matrix (Fin 4) (Fin 4) ℝ := !![0,-1,0,0; 1,0,0,0; 0,0,0,-1; 0,0,1,0]
def L1 : Matrix (Fin 4) (Fin 4) ℝ := !![0,0,-1,0; 0,0,0,1; 1,0,0,0; 0,-1,0,0]
def L2 : Matrix (Fin 4) (Fin 4) ℝ := !![0,0,0,-1; 0,0,-1,0; 0,1,0,0; 1,0,0,0]
def R0 : Matrix (Fin 4) (Fin 4) ℝ := !![0,-1,0,0; 1,0,0,0; 0,0,0,1; 0,0,-1,0]
def R1 : Matrix (Fin 4) (Fin 4) ℝ := !![0,0,-1,0; 0,0,0,-1; 1,0,0,0; 0,1,0,0]
def R2 : Matrix (Fin 4) (Fin 4) ℝ := !![0,0,0,-1; 0,0,1,0; 0,-1,0,0; 1,0,0,0]
/-- the four directions that the joint member leaves alone: 0 on every edge (0); 1 on all but edge 1 (1); all but edge 2 (2); all but edge 3 (3) -/
def place (v : V) : V8 := fun p q r =>
  ![![![v 0, 0], ![0, v 1]], ![![0, v 2], ![v 3, 0]]] p q r
/-- **1. The joint member leaves exactly these four of the eight alone** -/
theorem joint_member_is_the_place (f : V8) : g f = f ↔ ∃ v, f = place v := by
  constructor
  · intro h
    refine ⟨![f 0 0 0, f 0 1 1, f 1 0 1, f 1 1 0], ?_⟩
    have e := fun p q r => congrFun (congrFun (congrFun h p) q) r
    have a := e 0 0 1; have b := e 0 1 0; have c := e 1 0 0; have d := e 1 1 1
    simp [g, X1, X2, X3] at a b c d
    funext p q r
    fin_cases p <;> fin_cases q <;> fin_cases r <;> simp [place] <;> linarith
  · rintro ⟨v, rfl⟩
    funext p q r
    fin_cases p <;> fin_cases q <;> fin_cases r <;> simp [g, X1, X2, X3, place]
/-- **2. One way round is the first charge plane, matrix for matrix.** -/
theorem round_is_L (v : V) : J2 (Y3 (place v)) = place (L0 *ᵥ v) ∧ J3 (Y1 (place v)) = place (L1 *ᵥ v) ∧ J1 (Y2 (place v)) = place (L2 *ᵥ v) := by
  refine ⟨?_, ?_, ?_⟩ <;> funext p q r <;> fin_cases p <;> fin_cases q <;> fin_cases r <;>
    simp [J1, J2, J3, Y1, Y2, Y3, X1, X2, X3, place, L0, L1, L2, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
/-- **3. The other way round is the second charge plane, matrix for matrix.** -/
theorem back_is_R (v : V) : Y2 (J3 (place v)) = place (R0 *ᵥ v) ∧ Y3 (J1 (place v)) = place (R1 *ᵥ v) ∧ Y1 (J2 (place v)) = place (R2 *ᵥ v) := by
  refine ⟨?_, ?_, ?_⟩ <;> funext p q r <;> fin_cases p <;> fin_cases q <;> fin_cases r <;>
    simp [J1, J2, J3, Y1, Y2, Y3, X1, X2, X3, place, R0, R1, R2, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
end Directions
#print axioms Directions.joint_member_is_the_place
#print axioms Directions.round_is_L
#print axioms Directions.back_is_R
