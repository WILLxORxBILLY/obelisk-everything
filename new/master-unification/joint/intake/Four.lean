import Std
namespace JointFour

-- Equal three-coordinate marginals give four families of opposite-edge equations.
-- Cells of h are actual minus reported mass.
theorem parity (h : Bool → Bool → Bool → Bool → Rat)
    (x : ∀ b c d, h false b c d + h true b c d = 0)
    (y : ∀ a c d, h a false c d + h a true c d = 0)
    (z : ∀ a b d, h a b false d + h a b true d = 0)
    (w : ∀ a b c, h a b c false + h a b c true = 0)
    (a b c d : Bool) :
    h a b c d = (if (a != b) != (c != d) then -h true true true true else h true true true true) := by
  have hx := x b c d
  have hy := y true c d
  have hz := z true true d
  have hw := w true true true
  clear x y z w
  cases a <;> cases b <;> cases c <;> cases d <;> simp <;> grind

-- Mass carried on each coordinate direction, with eight copies of every edge type.
theorem budget (d a b c f e₁ e₂ e₃ e₄ : Rat)
    (h : d = a+b+c+f) (p : 8*a ≤ e₁) (q : 8*b ≤ e₂)
    (r : 8*c ≤ e₃) (s : 8*f ≤ e₄) : 8*d ≤ e₁+e₂+e₃+e₄ := by
  grind

-- Posterior bias on one output at a vertex, before normalization.
theorem vertex (a total n u v : Rat) :
    (total*(1-a)*u+2*a*n*v) - (total*(1-a)+2*a*n)*u = 2*a*n*(v-u) := by
  grind

-- Exact reset against singleton perturbations forces a uniform row.
theorem exactRow (a u v : Rat) (ha : 0 < a) (h : 2*a*(v-u)=0) : v=u := by
  have hh : 2*a ≠ 0 := by grind
  have hp := (Rat.mul_eq_zero.mp h).resolve_left hh
  grind
#print axioms parity
#print axioms budget
#print axioms vertex
#print axioms exactRow
end JointFour
