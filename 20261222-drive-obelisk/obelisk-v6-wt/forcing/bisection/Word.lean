import Parity
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith

/-! No finite product of the two signed exchanges, the two record moves
and their inverses can implement an exact half-step. -/
namespace Obelisk.Bisection.Parity
noncomputable section

abbrev Mat := Matrix (Fin 3) (Fin 3) ℝ
def F : Mat := !![1,0,0; 0,0,-1; 0,1,0]
def G : Mat := !![0,-1,0; 1,0,0; 0,0,1]
def a : ℝ := 1 / 3
def b : ℝ := 2 * Real.sqrt 2 / 3
def MX : Mat := !![1,0,0; 0,-a,-b; 0,b,-a]
def MZ : Mat := !![-a,0,b; 0,1,0; -b,0,-a]
def Letter (U : Mat) : Prop :=
  U = F ∨ U = G ∨ U = MX ∨ U = MZ ∨
  U = F.transpose ∨ U = G.transpose ∨ U = MX.transpose ∨ U = MZ.transpose

theorem of_letter {U : Mat} (h : Letter U) : Entries U := by
  have ha : D a := ⟨1,0,1,by unfold a; norm_num⟩
  have hb : D b := ⟨0,2,1,by unfold b; push_cast; ring⟩
  intro i j
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;>
    fin_cases i <;> fin_cases j <;>
    simp [F,G,MX,MZ,D.zero,D.one,D.one.neg,ha.neg,hb.neg,hb]

theorem no_square {U : Mat} (h : Entries U) : U ^ 2 ≠ F := by
  intro e
  rw [sq] at e
  have comm : U * F = F * U := by rw [← e, mul_assoc]
  have coord (i j : Fin 3) := congrArg (fun X : Mat => X i j) comm
  have h01 := coord 0 1
  have h02 := coord 0 2
  have h11 := coord 1 1
  have h12 := coord 1 2
  have q11 := congrArg (fun X : Mat => X 1 1) e
  have q21 := congrArg (fun X : Mat => X 2 1) e
  simp [Matrix.mul_apply, Fin.sum_univ_succ, F] at h01 h02 h11 h12 q11 q21
  have z : U 0 1 = 0 := by linarith
  have r : U 1 2 = -U 2 1 := by linarith
  have t : U 2 2 = U 1 1 := by linarith
  rw [z,r] at q11
  rw [z,t] at q21
  have same : U 1 1 = U 2 1 := by
    have hs : (U 1 1)^2 = (U 2 1)^2 := by nlinarith
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp hs with hh|hh
    · exact hh
    · rw [hh] at q21
      nlinarith [sq_nonneg (U 2 1)]
  apply (h 1 1).no_half_square
  rw [← same] at q21
  nlinarith

theorem no_word (L : List Mat) (h : ∀ U ∈ L, Letter U) : L.prod ^ 2 ≠ F :=
  no_square (Entries.word L (fun U hU => of_letter (h U hU)))

end
end Obelisk.Bisection.Parity
#print axioms Obelisk.Bisection.Parity.of_letter
#print axioms Obelisk.Bisection.Parity.no_square
#print axioms Obelisk.Bisection.Parity.no_word
