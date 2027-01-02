import Mathlib
/-! # The first direction of three joined edges. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 26, 2026; explanations rewritten Dec 27.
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
/-- **4. X on two edges leaves exactly the first direction alone,** and then so does X on the third -/
theorem two_fix_the_first_direction (v : V) : (X1 (place v) = place v ∧ X2 (place v) = place v) ↔ v = ![v 0, 0, 0, 0] := by
  constructor
  · rintro ⟨h1, h2⟩
    have a := congrFun (congrFun (congrFun h1 1) 0) 1
    have b := congrFun (congrFun (congrFun h1 1) 1) 0
    have c := congrFun (congrFun (congrFun h2 0) 1) 1
    simp [X1, X2, place] at a b c
    ext i; fin_cases i <;> simp <;> linarith
  · intro h
    rw [h]
    constructor <;> funext p q r <;> fin_cases p <;> fin_cases q <;> fin_cases r <;> simp [X1, X2, place]
/-- **5. Trade two edges:** edges 2 and 3 change places and one of them turns over -/
def quarter (f : V8) : V8 := fun p q r => if q = 0 then f p r q else -f p r q
/-- the joint member on X stays; the profile Y on all three changes sign. So only X on all three is left alone by every shared turn. -/
theorem only_X_is_left_alone (f : V8) : quarter (g f) = g (quarter f) ∧ quarter (Y1 (Y2 (Y3 f))) = fun p q r => -(Y1 (Y2 (Y3 (quarter f)))) p q r := by
  constructor <;> funext p q r <;> fin_cases p <;> fin_cases q <;> fin_cases r <;> simp [quarter, g, X1, X2, X3, Y1, Y2, Y3, J1, J2, J3]
/-- and it trades the two planes: one way round becomes the other -/
theorem quarter_trades_the_ways (f : V8) : quarter (J2 (Y3 f)) = fun p q r => -(Y2 (J3 (quarter f))) p q r := by
  funext p q r; fin_cases p <;> fin_cases q <;> fin_cases r <;> simp [quarter, X1, X2, X3, Y1, Y2, Y3, J1, J2, J3]
end Directions
#print axioms Directions.two_fix_the_first_direction
#print axioms Directions.only_X_is_left_alone
#print axioms Directions.quarter_trades_the_ways
