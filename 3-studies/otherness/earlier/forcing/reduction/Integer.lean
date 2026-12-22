import Dense
import Mathlib.Tactic.FinCases

/-!
A separately additive cross term on integer records is already determined
by four diagonal values and six off-diagonal values. No bound or continuity
is required. Forming the second difference removes any affine term.
-/
namespace Forcing.Reconstruction
noncomputable section

private abbrev IVec := Fin 4 → ℤ

private def iAxis (i : Fin 4) : IVec := fun j => if i = j then 1 else 0

private theorem i_expand (A : IVec → ℝ) (h : ∀ x y, A (x+y) = A x + A y)
    (v : IVec) :
    A v = (v 0 : ℝ)*A (iAxis 0) + (v 1 : ℝ)*A (iAxis 1) +
      (v 2 : ℝ)*A (iAxis 2) + (v 3 : ℝ)*A (iAxis 3) := by
  let F : IVec →+ ℝ := ⟨⟨A, by have hz := h 0 0; rw [zero_add] at hz; linarith⟩, h⟩
  have scale (q : ℤ) (x : IVec) : A (q • x) = (q : ℝ) * A x := by
    change F (q • x) = (q : ℝ) * F x
    simpa only [zsmul_eq_mul] using map_zsmul F q x
  have e : v = v 0 • iAxis 0 + v 1 • iAxis 1 + v 2 • iAxis 2 + v 3 • iAxis 3 := by
    funext i
    fin_cases i <;> norm_num [iAxis]
  conv_lhs => rw [e]
  rw [h,h,h,scale,scale,scale,scale]

theorem integer_form {f : (Fin 4 → ℤ) → ℝ}
    (h : ∀ x y z, f (x+y+z) - f (x+y) - f z + f 0 =
      (f (x+z) - f x - f z + f 0) + (f (y+z) - f y - f z + f 0)) :
    ∃ a b c d e h i j k l : ℝ, ∀ v : Fin 4 → ℤ,
      f (v+v) - 2*f v + f 0 =
      a*(v 0:ℝ)^2 + b*(v 1:ℝ)^2 + c*(v 2:ℝ)^2 + d*(v 3:ℝ)^2 +
      2*(e*(v 0:ℝ)*(v 1:ℝ) + h*(v 0:ℝ)*(v 2:ℝ) + i*(v 0:ℝ)*(v 3:ℝ) +
         j*(v 1:ℝ)*(v 2:ℝ) + k*(v 1:ℝ)*(v 3:ℝ) + l*(v 2:ℝ)*(v 3:ℝ)) := by
  let B (x y : IVec) := f (x+y) - f x - f y + f 0
  have s (x y : IVec) : B x y = B y x := by unfold B; rw [add_comm x y]; ring
  have add (x y z : IVec) : B x (y+z) = B x y + B x z := by
    rw [s x (y+z),s x y,s x z]
    exact h y z x
  have row (x y : IVec) := i_expand (B x) (add x) y
  refine ⟨B (iAxis 0) (iAxis 0),B (iAxis 1) (iAxis 1),B (iAxis 2) (iAxis 2),
    B (iAxis 3) (iAxis 3),B (iAxis 0) (iAxis 1),B (iAxis 0) (iAxis 2),
    B (iAxis 0) (iAxis 3),B (iAxis 1) (iAxis 2),B (iAxis 1) (iAxis 3),
    B (iAxis 2) (iAxis 3),?_⟩
  intro v
  have diag : f (v+v) - 2*f v + f 0 = B v v := by unfold B; ring
  rw [diag,row v v,s v (iAxis 0),s v (iAxis 1),s v (iAxis 2),s v (iAxis 3),
    row (iAxis 0) v,row (iAxis 1) v,row (iAxis 2) v,row (iAxis 3) v,
    s (iAxis 1) (iAxis 0),s (iAxis 2) (iAxis 0),s (iAxis 3) (iAxis 0),
    s (iAxis 2) (iAxis 1),s (iAxis 3) (iAxis 1),s (iAxis 3) (iAxis 2)]
  ring

/-- Scale the four rationals by a single positive common denominator. -/
private theorem clear_four (a b c d : ℚ) :
    ∃ w : ℝ, 0 < w ∧ ∃ A B C D : ℤ,
      (A : ℝ) = w*a ∧ (B : ℝ) = w*b ∧ (C : ℝ) = w*c ∧ (D : ℝ) = w*d := by
  have ha : (0:ℝ) < a.den := by exact_mod_cast a.den_pos
  have hb : (0:ℝ) < b.den := by exact_mod_cast b.den_pos
  have hc : (0:ℝ) < c.den := by exact_mod_cast c.den_pos
  have hd : (0:ℝ) < d.den := by exact_mod_cast d.den_pos
  refine ⟨a.den*b.den*c.den*(d.den:ℝ),by positivity,
    a.num*b.den*c.den*d.den, b.num*a.den*c.den*d.den,
    c.num*a.den*b.den*d.den, d.num*a.den*b.den*c.den,?_,?_,?_,?_⟩
  all_goals push_cast; rw [Rat.cast_def]; field_simp

private theorem scale_score (p q x y w a b c d : ℝ) :
    score (obs p q x y) (align ⟨w*a,w*b,w*c,w*d⟩) =
      w^2 * score (obs p q x y) (align ⟨a,b,c,d⟩) := by
  simp only [score,obs,align,dot]; ring

theorem integer_restrict {p q x y r s t u : ℝ}
    (h : ∀ a b c d : ℤ, score (obs p q x y) (align ⟨a,b,c,d⟩) =
      score (obs r s t u) (align ⟨a,b,c,d⟩)) :
    score (obs p q x y) = score (obs r s t u) := by
  apply dense_unique
  intro a b c d
  obtain ⟨w,hw,A,B,C,D,e,f,g,j⟩ := clear_four a b c d
  have eq := h A B C D
  rw [e,f,g,j,scale_score,scale_score] at eq
  exact mul_left_cancel₀ (pow_ne_zero 2 hw.ne') eq

theorem integer_nonneg {p q x y : ℝ}
    (h : ∀ a b c d : ℤ, 0 ≤ score (obs p q x y) (align ⟨a,b,c,d⟩)) (v : V) :
    0 ≤ score (obs p q x y) v := by
  refine dense_nonneg ?_ v
  intro a b c d
  obtain ⟨w,hw,A,B,C,D,e,f,g,j⟩ := clear_four a b c d
  have pos := h A B C D
  rw [e,f,g,j,scale_score] at pos
  exact nonneg_of_mul_nonneg_right pos (pow_pos hw 2)

end
end Forcing.Reconstruction
#print axioms Forcing.Reconstruction.integer_form
#print axioms Forcing.Reconstruction.integer_restrict
#print axioms Forcing.Reconstruction.integer_nonneg
