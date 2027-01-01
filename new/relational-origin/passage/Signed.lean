import Std
namespace Working
variable {S : Type} [Mul S]
-- No matrix model needed. mul is the ordered product on current signed values.
-- Coordinates of a bank triple are actor, target, witness.
def onFive (a x w : S) : S × S × S :=
  let a' := a * w
  let w' := w * x
  let x' := x * w'
  let w'' := w' * a'
  (a' * w'', x', w'')

theorem stale (a x w : S) (h : w * x = a) (p : a * (a * w) = w)
    (q : (a * w) * w = a) :
    onFive a x w = (a, x * a, w) := by
  unfold onFive
  simp only [h,p,q]

theorem insensitive (a b x w : S) :
    (onFive a x w).2.1 = (onFive b x w).2.1 := rfl

-- For actors a and b with a²=b²=1 the four steps preserve b.
theorem relay (a b x one : S) (assoc : ∀ y z v : S, (y*z)*v = y*(z*v))
    (left : ∀ y, one*y = y) (right : ∀ y, y*one = y)
    (aa : a*a=one) (bb : b*b=one) :
    ((x*b)*(b*a), (b*a)*a) = (x*a, b) := by
  rw [assoc, ← assoc b b a, bb, left, assoc b a a, aa, right]

-- The fifth-step counterexample only has the desired meaning on a correlated bank.
theorem cannotSubstitute (a b x w : S) (d : x * a ≠ x * b) :
    ¬ ((onFive a x w).2.1 = x * a ∧ (onFive b x w).2.1 = x * b) := by
  rintro ⟨f,g⟩
  exact d (f.symm.trans ((insensitive a b x w).trans g))

#print axioms stale
#print axioms insensitive
#print axioms relay
#print axioms cannotSubstitute
end Working
