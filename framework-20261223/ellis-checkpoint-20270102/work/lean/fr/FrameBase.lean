import Mathlib
/-! # The frame, forced. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 26, 2026.
One place = one pair of witnesses. L k acts for its first witness, R k for its second (as in Gravity.lean).
A record held by two places is read as a map F from the four directions here to the four directions there:
"word P here and word Q there have joint value s" is the equation Q · F · Pᵀ = s · F. For an act Pᵀ = -P, for a readable word Pᵀ = P. -/
open Matrix
namespace Frame
abbrev M := Matrix (Fin 4) (Fin 4) ℝ
abbrev V := Fin 4 → ℝ
def L0 : M := !![0,-1,0,0; 1,0,0,0; 0,0,0,-1; 0,0,1,0]
def L1 : M := !![0,0,-1,0; 0,0,0,1; 1,0,0,0; 0,-1,0,0]
def L2 : M := !![0,0,0,-1; 0,0,-1,0; 0,1,0,0; 1,0,0,0]
def R0 : M := !![0,-1,0,0; 1,0,0,0; 0,0,0,1; 0,0,-1,0]
def R1 : M := !![0,0,-1,0; 0,0,0,-1; 1,0,0,0; 0,1,0,0]
def R2 : M := !![0,0,0,-1; 0,0,1,0; 0,-1,0,0; 1,0,0,0]
/-- the joint quarter turns of the two witnesses that leave the held translation alone; T k = (1 + L k)(1 - R k)/2 -/
def T0 : M := !![1,0,0,0; 0,1,0,0; 0,0,0,-1; 0,0,1,0]
def T1 : M := !![1,0,0,0; 0,0,0,1; 0,0,1,0; 0,-1,0,0]
def T2 : M := !![1,0,0,0; 0,0,-1,0; 0,1,0,0; 0,0,0,1]
/-- the two readable words used below: L0·R0 and L1·R1 -/
def P0 : M := !![-1,0,0,0; 0,-1,0,0; 0,0,1,0; 0,0,0,1]
def P1 : M := !![-1,0,0,0; 0,1,0,0; 0,0,-1,0; 0,0,0,1]
/-- the held translation, as a direction: L k u = R k u for every k -/
def u : V := ![1,0,0,0]
end Frame
