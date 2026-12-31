import Mathlib

namespace Wall

theorem lowerSide {U V k : ℝ} (hv : 0 < V) (h : U+V*(79/1000)<0)
   (hκ : k ≤ 79/1000) : U+V*k < 0 := by
  nlinarith

theorem upperSide {U V k : ℝ} (hv : V < 0) (h : U+V*(323/2000)<0)
   (hκ : 323/2000 ≤ k) : U+V*k < 0 := by
  nlinarith

theorem paidR {R f g m y : ℝ} (h : |y| ≤ f*g*m) : R*y ≤ |R| *f*g*m := by
  calc
    R*y ≤ |R*y| := le_abs_self _
    _ = |R| * |y| := abs_mul _ _
    _ ≤ |R| * (f*g*m) := by exact mul_le_mul_of_nonneg_left h (abs_nonneg _)
    _ = _ := by ring

theorem dual {ι : Type} [Fintype ι] {w K L : ι → ℝ}
    (hw : ∀ i, 0 ≤ w i)
    (ha : 0 ≤ ∑ i, w i * K i)
    (hb : ∑ i, w i * L i < 0) :
    ∃ i, L i < K i := by
  by_contra! h
  have z : (∑ i, w i * K i) ≤ ∑ i, w i * L i :=
    Finset.sum_le_sum (fun i _ => mul_le_mul_of_nonneg_left (h i) (hw i))
  exact not_lt.mpr (ha.trans z) hb

theorem productFactors (y S x p q : ℝ) :
    (y^2-(S/2+x)*y+p)*(y^2-(S/2-x)*y+q) =
    y^4-S*y^3+(S^2/4-x^2+p+q)*y^2-((p+q)*S/2-x*(p-q))*y+p*q := by ring

theorem pole (t S u h : ℝ) (hs : S ≠ 0) :
    ((S+t)*u+(S-t)*(-u))/(2*S) - (S^2-t^2)*h =
    t/S*u - (S^2-t^2)*h := by
  field_simp
  ring

theorem rectangle (a b c s t : ℝ) :
    a*((1-s)*(1-t))+b*(s*(1-t))+c*((1-s)*t)+(b+c-a)*(s*t)
      = a+s*(b-a)+t*(c-a) := by ring

#print axioms lowerSide
#print axioms upperSide
#print axioms paidR
#print axioms dual
#print axioms productFactors
#print axioms pole
#print axioms rectangle

end Wall
