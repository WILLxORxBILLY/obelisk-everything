import Std
namespace Orbit
open Lean.Grind
structure M (R : Type) where
  a : R
  b : R
  c : R
  d : R

variable {R : Type} [CommRing R]
def mul (x y : M R) : M R :=
  ⟨x.a*y.a+x.b*y.c, x.a*y.b+x.b*y.d, x.c*y.a+x.d*y.c, x.c*y.b+x.d*y.d⟩
infixl:70 " ⋆ " => mul
def sub (x y : M R) : M R := ⟨x.a-y.a,x.b-y.b,x.c-y.c,x.d-y.d⟩
def scale (r : R) (x : M R) : M R := ⟨r*x.a,r*x.b,r*x.c,r*x.d⟩
def tr (x : M R) := x.a + x.d
def pair (x y : M R) := sub (x ⋆ y) (y ⋆ x)

theorem first (d c : M R) :
    sub (d ⋆ d ⋆ c) (c ⋆ d ⋆ d) = scale (tr d) (pair d c) := by
  simp only [mul, sub, tr, scale, pair, M.mk.injEq]
  repeat' first | apply And.intro | grind

theorem second (d c : M R) :
    sub (d ⋆ c ⋆ c) (c ⋆ c ⋆ d) = scale (tr c) (pair d c) := by
  simp only [mul, sub, tr, scale, pair, M.mk.injEq]
  repeat' first | apply And.intro | grind

-- For an arbitrary intervening matrix, swapping the two factors
-- preserves the product, even over a commutative base ring.
theorem orbit (d c z : M R) :
    sub (d ⋆ d ⋆ c) (c ⋆ d ⋆ d) ⋆ z ⋆ sub (d ⋆ c ⋆ c) (c ⋆ c ⋆ d) =
    sub (d ⋆ c ⋆ c) (c ⋆ c ⋆ d) ⋆ z ⋆ sub (d ⋆ d ⋆ c) (c ⋆ d ⋆ d) := by
  rw [first, second]
  generalize pair d c = x
  simp only [mul, scale, M.mk.injEq]
  repeat' first | apply And.intro | grind

#print axioms first
#print axioms second
#print axioms orbit
end Orbit
