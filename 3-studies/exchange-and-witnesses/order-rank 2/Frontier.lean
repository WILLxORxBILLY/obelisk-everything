import Origin
/-!
Three proof steps over the original comparison signature.
The rank arguments and dimensional optima are in space.md.
-/
set_option autoImplicit false
namespace Response.Algebra
variable {W : Type} (B : Algebra W)

def J (v a : W) := B.join a (B.flipAt v a)

theorem J_read (v a t : W) :
    B.test (B.J v a) t = (B.test a v && B.test v t) := by
  cases e : B.test a v <;> simp [J, B.law, flipAt, e]

theorem J_second (v a t : W) :
    B.test t (B.J v a) = (B.test a v && B.test v t) := by
  rw [B.sym t, B.J_read]

def select (x a y : W) :=
  let u := B.J x a
  let v := B.J (B.join a y) u
  B.join (B.J (B.join y v) u) v

theorem selector_read (x a y t : W) :
    B.test (B.select x a y) t = (B.test x a && B.test y t) := by
  simp only [select, B.law, B.J_read, B.J_second, B.second, B.sym a x, B.sym y x]
  cases B.test x a <;> cases B.test x y <;> cases B.test a t <;>
    cases B.test y t <;> rfl

theorem selector (x a y : W) :
    B.select x a y = if B.test x a then y else B.join y y := by
  apply B.sep
  intro t
  cases h : B.test x a <;> simp [B.selector_read, B.law, h]

def delta (f : W → W) (x : W) := B.join (f x) x

theorem adjoint_step (f : W → W)
    (hf : ∀ x y, B.test (f x) (f y) = B.test x y)
    (sf : ∀ x, f (f x) = x) (x y : W) :
    B.test (f x) y = B.test x (f y) := by
  simpa only [sf] using hf x (f y)

/-- The doubled-space isotropic identity at the core of the lower bound.
No linearity of the encoder and no coordinates are assumed. -/
theorem doubled (f g : W → W)
    (hf : ∀ x y, B.test (f x) (f y) = B.test x y)
    (hg : ∀ x y, B.test (g x) (g y) = B.test x y)
    (sf : ∀ x, f (f x) = x) (sg : ∀ x, g (g x) = x)
    (comm : ∀ x, f (g x) = g (f x)) (p q : W) :
    xor (B.test (B.delta f p) (B.delta g q))
        (B.test (B.delta f q) (B.delta g p)) = false := by
  rw [B.sym (B.delta f q)]
  simp only [delta, B.law, B.second, B.adjoint_step f hf sf,
    B.adjoint_step g hg sg, comm]
  cases B.test p (g (f q)) <;> cases B.test p (g q) <;>
    cases B.test p (f q) <;> cases B.test p q <;> rfl

#print axioms selector
#print axioms doubled
end Response.Algebra


namespace Response.Algebra
variable {W : Type} (B : Algebra W)

/-- The inverse in the first component removes the need for involutions.
This is the order matrix identity for arbitrary invertible isometries. -/
theorem order_pairing (f g fi gi : W → W)
    (hf : ∀ x y, B.test (f x) (f y) = B.test x y)
    (hg : ∀ x y, B.test (g x) (g y) = B.test x y)
    (sf : ∀ x, f (fi x) = x) (sg : ∀ x, g (gi x) = x) (p q : W) :
    xor (B.test (B.delta fi p) (B.delta g q))
        (B.test (B.delta f q) (B.delta gi p)) =
    xor (B.test p (f (g q))) (B.test p (g (f q))) := by
  have af (x y : W) : B.test (fi x) y = B.test x (f y) := by
    rw [← hf (fi x) y, sf]
  have ag (x y : W) : B.test (gi x) y = B.test x (g y) := by
    rw [← hg (gi x) y, sg]
  rw [B.sym (B.delta f q)]
  simp only [delta, B.law, B.second, af, ag]
  cases B.test p (g (f q)) <;> cases B.test p (f (g q)) <;>
    cases B.test p (g q) <;> cases B.test p (f q) <;> cases B.test p q <;> rfl

#print axioms order_pairing
end Response.Algebra
