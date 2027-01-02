import Quarter
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace Forcing.Reconstruction
noncomputable section
@[ext] structure V where
  a : ℝ
  b : ℝ
  c : ℝ
  d : ℝ

def X (v : V) : V := ⟨v.b,v.a,v.d,v.c⟩
def Z (v : V) : V := ⟨v.a,-v.b,v.c,-v.d⟩
def K (v : V) : V := ⟨-v.c,-v.d,v.a,v.b⟩
def Y (v : V) : V := ⟨v.d,-v.c,-v.b,v.a⟩
def revV (v : V) : V := ⟨-v.a,-v.b,-v.c,-v.d⟩
def dot (u v : V) := u.a*v.a+u.b*v.b+u.c*v.c+u.d*v.d
def Idot (T : V → V) := ∀ u v, dot (T u) (T v) = dot u v
def Blind (T : V → V) := Idot T ∧ Function.Commute T X ∧ Function.Commute T Z
def Sym (T : V → V) := ∀ u v, dot (T u) v = dot u (T v)
def anti (T B : V → V) := ∀ u, T (B u) = revV (B (T u))
def e₁ : V := ⟨1,0,0,0⟩
def e₂ : V := ⟨0,1,0,0⟩
def e₃ : V := ⟨0,0,1,0⟩
def e₄ : V := ⟨0,0,0,1⟩
end
end Forcing.Reconstruction
