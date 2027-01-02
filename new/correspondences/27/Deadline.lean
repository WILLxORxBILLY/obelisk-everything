import Std
namespace Deadline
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

theorem sandwich (x y : Mat R) :
    prod (prod x (bracket x y)) x = scale (det x) (bracket x y) ∧
    prod (prod y (bracket x y)) y = scale (det y) (bracket x y) := by
  simp only [bracket, prod, sub, det, scale, Mat.mk.injEq]
  constructor <;> repeat' first | apply And.intro | grind

theorem det_prod (x y : Mat R) : det (prod x y) = det x * det y := by
  simp only [det, prod]
  grind

theorem bridge (a b e : Mat R) :
    let x := prod e (prod b a)
    let y := prod e (prod a b)
    prod (prod x (bracket x y)) x = prod (prod y (bracket x y)) y := by
  intro x y
  have h : det x = det y := by
    simp only [x,y,det_prod]
    grind
  rw [(sandwich x y).1, (sandwich x y).2, h]

theorem assoc (x y z : Mat R) : prod (prod x y) z = prod x (prod y z) := by
  simp only [prod, Mat.mk.injEq]
  repeat' first | apply And.intro | grind

theorem trimmed (a b e : Mat R) (cancel : ∀ l r, prod e l = prod e r → l = r) :
    let x := prod e (prod b a)
    let y := prod e (prod a b)
    prod (prod b a) (prod (bracket x y) x) =
    prod (prod a b) (prod (bracket x y) y) := by
  intro x y
  apply cancel
  have h := bridge a b e
  simp only [assoc] at h
  simpa only [x,y,assoc] using h

inductive Route where | direct | tail | gap deriving DecidableEq

def route (r s t : Bool) := if r == s then Route.direct else
    if s == t then Route.tail else Route.gap

theorem matchExists : ∀ r s t : Bool, match route r s t with
  | .direct => r=s
  | .tail => s=t
  | .gap => r=t := by
  intro r s t
  cases r <;> cases s <;> cases t <;> rfl

def bill : Route → Nat
  | .direct => 6
  | .tail => 8
  | .gap => 14
theorem cap : ∀ i j k : Route, bill i + bill j + bill k ≤ 42 := by
  intro i j k
  cases i <;> cases j <;> cases k <;> decide
def decode (a b c d e f : Bool) : Bool :=
  if a != c then (if a then b else d)
  else if b != e then (if b then a else f)
  else if a == b then a
  else if a then d else f

theorem triad : ∀ a b c d e f : Bool,
    (a && b) = false → (c && d) = false → (e && f) = false →
    decode a b c d e f = false := by decide

theorem escape : decode true true true true true true = true := by decide
#print axioms binary
#print axioms sandwich
#print axioms bridge
#print axioms trimmed
#print axioms matchExists
#print axioms cap
#print axioms triad
#print axioms escape
end Deadline
