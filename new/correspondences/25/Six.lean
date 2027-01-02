import Std
namespace Six
open Lean.Grind

structure Mat (R : Type) where
  a : R
  b : R
  c : R
  d : R

variable {R : Type} [CommRing R]
def prod (x y : Mat R) : Mat R :=
  ⟨x.a*y.a+x.b*y.c, x.a*y.b+x.b*y.d, x.c*y.a+x.d*y.c, x.c*y.b+x.d*y.d⟩
def sub (x y : Mat R) : Mat R :=
  ⟨x.a-y.a, x.b-y.b, x.c-y.c, x.d-y.d⟩
def scale (t : R) (x : Mat R) : Mat R :=
  ⟨t*x.a, t*x.b, t*x.c, t*x.d⟩
def trace (x : Mat R) := x.a+x.d
def det (x : Mat R) := x.a*x.d-x.b*x.c
def scalar (t : R) : Mat R := ⟨t,0,0,t⟩
def bracket (x y : Mat R) := sub (prod y x) (prod x y)
def alt (x y m : Mat R) := sub (prod (prod y m) x) (prod (prod x m) y)

theorem outer (x y : Mat R) : alt x y x = scale (trace x) (bracket x y) ∧
    alt x y y = scale (trace y) (bracket x y) := by
  simp only [alt, bracket, prod, sub, scale, trace, Mat.mk.injEq]
  constructor <;> repeat' first | apply And.intro | grind

theorem central (x y : Mat R) : prod (bracket x y) (bracket x y) =
    scalar (-det (bracket x y)) := by
  simp only [bracket, prod, sub, det, scalar, Mat.mk.injEq]
  repeat' first | apply And.intro | grind

theorem scaled (u v : R) (x : Mat R) :
    prod (scale u x) (scale v x) = scale (u*v) (prod x x) := by
  simp only [scale, prod, Mat.mk.injEq]
  repeat' first | apply And.intro | grind

theorem six (x y : Mat R) :
    prod (alt x y y) (alt x y x) = prod (alt x y x) (alt x y y) := by
  rw [(outer x y).1, (outer x y).2, scaled, scaled]
  have h : trace x * trace y = trace y * trace x := by grind
  rw [h]

theorem reset (x y : Mat R) :
    prod (alt x y y) (alt x y x) =
    scale (trace y * trace x) (scalar (-det (bracket x y))) := by
  rw [(outer x y).1, (outer x y).2, scaled, central]

theorem five_weights (n : Nat) (h : n = 6 ∨ n = 12)
    (k : Nat) (b : k ≤ 5) : n ≠ 2^k := by
  match k with
  | 0 | 1 | 2 | 3 | 4 | 5 => simp_all <;> omega
  | _+6 => omega

theorem force {X Y : Type} (r : X → Y) (T : X → Bool) {a b : X}
    (s : r a = r b) (d : T a ≠ T b) :
    ¬ ∃ f : Y → Bool, ∀ z, f (r z) = T z := by
  rintro ⟨f,h⟩
  exact d ((h a).symm.trans ((congrArg f s).trans (h b)))
#print axioms six
#print axioms reset
#print axioms five_weights
#print axioms force
end Six
