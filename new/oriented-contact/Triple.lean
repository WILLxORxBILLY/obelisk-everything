import Std
namespace Ten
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
def det (x : M R) := x.a*x.d-x.b*x.c
def adj (x : M R) : M R := ⟨x.d,-x.b,-x.c,x.a⟩

theorem cycle (x y : M R) : det (x ⋆ y) = det (y ⋆ x) := by
  simp only [det,mul]
  grind

-- Difference in y of the two chronological histories, latest block on the left.
def diff (v w c d : M R) :=
  sub ((v ⋆ d ⋆ w) ⋆ (v ⋆ c ⋆ w)) ((v ⋆ c ⋆ w) ⋆ (v ⋆ d ⋆ w))

theorem split (v w c d : M R) :
    diff v w c d =
    sub (scale (det w) (v ⋆ c ⋆ adj d ⋆ adj v))
        (scale (det v) (adj w ⋆ adj d ⋆ c ⋆ w)) := by
  simp only [diff,mul,sub,scale,adj,det,M.mk.injEq]
  repeat' first | apply And.intro | grind

theorem mixed (v v' w w' c d : M R) (hv : det v = det v') (hw : det w = det w') :
    sub (diff v w c d) (diff v w' c d) = sub (diff v' w c d) (diff v' w' c d) := by
  simp only [split, hv, hw, sub, M.mk.injEq]
  repeat' first | apply And.intro | grind

theorem ten (a b c d e f : M R) :
    sub (diff (f ⋆ e) (b ⋆ a) c d) (diff (f ⋆ e) (a ⋆ b) c d) =
    sub (diff (e ⋆ f) (b ⋆ a) c d) (diff (e ⋆ f) (a ⋆ b) c d) :=
  mixed _ _ _ _ _ _ (cycle _ _) (cycle _ _)

-- Any nonzero projected marked fibre contradicts the extraction condition.
theorem singleton {α β : Type} [DecidableEq α] [DecidableEq β] (read : α → β)
    (inj : Function.Injective read) (x y : α) (b : α → Int) :
    (if read y = read x then b y else 0) = (if y = x then b y else 0) := by
  by_cases h : read y = read x
  · simp [inj h]
  · have hn : y ≠ x := fun e => h (congrArg read e)
    simp [h, hn]

#print axioms cycle
#print axioms split
#print axioms mixed
#print axioms ten
#print axioms singleton
end Ten
