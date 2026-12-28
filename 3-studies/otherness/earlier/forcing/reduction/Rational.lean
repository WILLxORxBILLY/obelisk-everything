import Reconstruct
import Mathlib.Algebra.Module.Rat
import Mathlib.Tactic.FinCases

/-!
A separately additive cross term on rational records is already determined
by four diagonal values and six off-diagonal values. No bound or continuity
is required. Forming the second difference removes any affine term.
-/
namespace Forcing.Reconstruction
noncomputable section

private abbrev RVec := Fin 4 → ℚ

private def qAxis (i : Fin 4) : RVec := fun j => if i = j then 1 else 0

private theorem q_expand (A : RVec → ℝ) (h : ∀ x y, A (x+y) = A x + A y)
    (v : RVec) :
    A v = (v 0 : ℝ)*A (qAxis 0) + (v 1 : ℝ)*A (qAxis 1) +
      (v 2 : ℝ)*A (qAxis 2) + (v 3 : ℝ)*A (qAxis 3) := by
  let F : RVec →+ ℝ := ⟨⟨A, by have hz := h 0 0; rw [zero_add] at hz; linarith⟩, h⟩
  have scale (q : ℚ) (x : RVec) : A (q • x) = (q : ℝ) * A x := by
    change F (q • x) = (q : ℝ) * F x
    simpa only [Rat.cast_id,smul_eq_mul] using map_ratCast_smul F ℚ ℝ q x
  have e : v = v 0 • qAxis 0 + v 1 • qAxis 1 + v 2 • qAxis 2 + v 3 • qAxis 3 := by
    funext i
    fin_cases i <;> norm_num [qAxis]
  conv_lhs => rw [e]
  rw [h,h,h,scale,scale,scale,scale]

theorem rational_form {f : (Fin 4 → ℚ) → ℝ}
    (h : ∀ x y z, f (x+y+z) - f (x+y) - f z + f 0 =
      (f (x+z) - f x - f z + f 0) + (f (y+z) - f y - f z + f 0)) :
    ∃ a b c d e h i j k l : ℝ, ∀ v : Fin 4 → ℚ,
      f (v+v) - 2*f v + f 0 =
      a*(v 0:ℝ)^2 + b*(v 1:ℝ)^2 + c*(v 2:ℝ)^2 + d*(v 3:ℝ)^2 +
      2*(e*(v 0:ℝ)*(v 1:ℝ) + h*(v 0:ℝ)*(v 2:ℝ) + i*(v 0:ℝ)*(v 3:ℝ) +
         j*(v 1:ℝ)*(v 2:ℝ) + k*(v 1:ℝ)*(v 3:ℝ) + l*(v 2:ℝ)*(v 3:ℝ)) := by
  let B (x y : RVec) := f (x+y) - f x - f y + f 0
  have s (x y : RVec) : B x y = B y x := by unfold B; rw [add_comm x y]; ring
  have add (x y z : RVec) : B x (y+z) = B x y + B x z := by
    rw [s x (y+z),s x y,s x z]
    exact h y z x
  have row (x y : RVec) := q_expand (B x) (add x) y
  refine ⟨B (qAxis 0) (qAxis 0),B (qAxis 1) (qAxis 1),B (qAxis 2) (qAxis 2),
    B (qAxis 3) (qAxis 3),B (qAxis 0) (qAxis 1),B (qAxis 0) (qAxis 2),
    B (qAxis 0) (qAxis 3),B (qAxis 1) (qAxis 2),B (qAxis 1) (qAxis 3),
    B (qAxis 2) (qAxis 3),?_⟩
  intro v
  have diag : f (v+v) - 2*f v + f 0 = B v v := by unfold B; ring
  rw [diag,row v v,s v (qAxis 0),s v (qAxis 1),s v (qAxis 2),s v (qAxis 3),
    row (qAxis 0) v,row (qAxis 1) v,row (qAxis 2) v,row (qAxis 3) v,
    s (qAxis 1) (qAxis 0),s (qAxis 2) (qAxis 0),s (qAxis 3) (qAxis 0),
    s (qAxis 2) (qAxis 1),s (qAxis 3) (qAxis 1),s (qAxis 3) (qAxis 2)]
  ring

end
end Forcing.Reconstruction
#print axioms Forcing.Reconstruction.rational_form
