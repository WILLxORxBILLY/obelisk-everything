import Std
namespace Fixed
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

theorem binary (a b : Mat R) :
    alt (prod b a) (prod a b) (prod b a) =
    alt (prod b a) (prod a b) (prod a b) := by
  rw [(outer _ _).1, (outer _ _).2]
  have ht : trace (prod b a) = trace (prod a b) := by
    simp only [trace, prod]
    grind
  rw [ht]

def decode (a b c d e f : Bool) : Bool :=
  if a != c then (if a then b else d)
  else if b != e then (if b then a else f)
  else if a == b then a
  else if a then d else f

theorem triad : ∀ a b c d e f : Bool,
    (a && b) = false → (c && d) = false → (e && f) = false →
    decode a b c d e f = false := by decide

theorem escape : decode true true true true true true = true := by decide
-- All continuations outside the initial report must occupy one of these forms.
def alive (a b c d e f g : Bool) :=
  (a==b && b==c && c==d && d==e && e==f) ||
  (a==b && b==c && c==e && e==f && f==g) ||
  (b==c && c==d && d==e && e==f && f==g)

theorem singleton : ∀ a b c d e f g : Bool, alive a b c d e f g = true →
    (a=b ∧ b=c ∧ c=d ∧ d=e ∧ e=f) ∨
    (a=b ∧ b=c ∧ c=e ∧ e=f ∧ f=g) ∨
    (b=c ∧ c=d ∧ d=e ∧ e=f ∧ f=g) := by
  intro a b c d e f g
  unfold alive
  simp only [Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq]
  grind

theorem fork {X Y : Type} (r : X → Y) (t : X → Bool) (u v : X)
    (same : r u = r v) (diff : t u ≠ t v) :
    ¬ ∃ f : Y → Bool, ∀ x, f (r x) = t x := by
  rintro ⟨f,h⟩
  exact diff ((h u).symm.trans ((congrArg f same).trans (h v)))
#print axioms binary
#print axioms triad
#print axioms escape
#print axioms singleton
#print axioms fork
end Fixed
