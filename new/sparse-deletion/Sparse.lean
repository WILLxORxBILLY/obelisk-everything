import Std
namespace Sparse
open Lean.Grind

structure M (R : Type) where
  a : R
  b : R
  c : R
  d : R

variable {R : Type} [CommRing R]
def mul (x y : M R) : M R :=
  ⟨x.a*y.a+x.b*y.c, x.a*y.b+x.b*y.d, x.c*y.a+x.d*y.c, x.c*y.b+x.d*y.d⟩
def sub (x y : M R) : M R :=
  ⟨x.a-y.a,x.b-y.b,x.c-y.c,x.d-y.d⟩
def scale (t : R) (x : M R) : M R :=
  ⟨t*x.a,t*x.b,t*x.c,t*x.d⟩
def det (x : M R) : R := x.a*x.d-x.b*x.c
def comm (x y : M R) := sub (mul y x) (mul x y)

theorem sandwich (x y : M R) :
    mul (mul x (comm x y)) x = scale (det x) (comm x y) ∧
    mul (mul y (comm x y)) y = scale (det y) (comm x y) := by
  simp only [comm, mul, sub, det, scale, M.mk.injEq]
  constructor <;> repeat' first | apply And.intro | grind

theorem det_mul (x y : M R) : det (mul x y) = det x * det y := by
  simp only [mul, det]
  grind

theorem twelve (a b e : M R) :
    let x := mul b (mul e a)
    let y := mul a (mul e b)
    mul (mul x (comm x y)) x = mul (mul y (comm x y)) y := by
  intro x y
  have h : det x = det y := by
    simp only [x,y,det_mul]
    grind
  rw [(sandwich x y).1,(sandwich x y).2,h]

-- In a balanced signed eight-point set every coordinate has
-- equally many occurrences on the two sign halves.
theorem parity (a b c d e f g h : Bool)
    (eq : a.toNat+b.toNat+c.toNat+d.toNat = e.toNat+f.toNat+g.toNat+h.toNat)
    (even : (a.toNat+b.toNat+c.toNat+d.toNat+e.toNat+f.toNat+g.toNat+h.toNat)%4=0) :
    (a ^^ b ^^ c ^^ d) = false := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all <;> omega

theorem sharp (a b : Nat) (h : a+b=8) (ha : a=0 ∨ 4≤a)
    (hb : b=0 ∨ 4≤b) : a=0 ∨ b=0 ∨ (a=4 ∧ b=4) := by omega
theorem threshold (a k m : Nat) (h : 2*k<a) (bound : a ≤ 2*m) :
    k+1 ≤ m := by omega
#print axioms twelve
#print axioms parity
#print axioms sharp
#print axioms threshold
end Sparse
