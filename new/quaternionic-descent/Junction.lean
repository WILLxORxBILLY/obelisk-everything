import Std

/- Diagonal junction transport. Pair phases are integer numerators, without
   a denominator bound. Reducing the identities mod any denominator is safe.
   Number quaternion elements x+2y+4s using i^x j^y z^s. -/
namespace Junction
abbrev Q := BitVec 3
abbrev V := BitVec 2
def mul (a b : Q) : Q :=
  let s := (a.getLsbD 0 && b.getLsbD 0) ^^ (a.getLsbD 1 && b.getLsbD 1) ^^
    (a.getLsbD 1 && b.getLsbD 0)
  a ^^^ b ^^^ (if s then 4 else 0)
def walk (x : V) (a : Q) : V := x ^^^ a.truncate 2
abbrev Pair := V → Q → Q → Int

def delta (f : Pair) (x : V) (a b c : Q) :=
  f (walk x a) b c - f x (mul a b) c + f x a (mul b c) - f x a b

def cross (f : Pair) (x : V) (a b : Q) :=
  delta f x a b 4 - delta f x a 4 b + delta f x 4 a b

def triangle (f : Pair) :=
  f 0 1 1 - f 1 1 1 + f 1 2 2 - f 3 2 2 + f 3 3 3 - f 0 3 3

theorem telescope (f : Pair) : triangle f =
    cross f 0 1 2 + cross f 0 3 3 -
    delta f 0 1 1 1 - delta f 1 2 2 2 - delta f 3 3 3 3 := by
  have w01 : walk 0 1 = 1 := rfl
  have w03 : walk 0 3 = 3 := rfl
  have w04 : walk 0 4 = 0 := rfl
  have w12 : walk 1 2 = 3 := rfl
  have w33 : walk 3 3 = 0 := rfl
  have m11 : mul 1 1 = 4 := rfl
  have m22 : mul 2 2 = 4 := rfl
  have m33 : mul 3 3 = 4 := rfl
  have m12 : mul 1 2 = 3 := rfl
  have m14 : mul 1 4 = mul 4 1 := rfl
  have m24 : mul 2 4 = mul 4 2 := rfl
  have m34 : mul 3 4 = mul 4 3 := rfl
  simp only [triangle, cross, delta, w01, w03, w04, w12, w33, m11, m22, m33, m12,
    m14, m24, m34]
  omega

def rephase (f : Pair) (p : Q → Q → Int) (u : V → Q → Int) : Pair :=
  fun x a b => f x a b + p a b + u x a + u (walk x a) b - u x (mul a b)

theorem gauge (f : Pair) (p : Q → Q → Int) (u : V → Q → Int) :
    triangle (rephase f p u) = triangle f := by
  have w01 : walk 0 1 = 1 := rfl
  have w11 : walk 1 1 = 0 := rfl
  have w12 : walk 1 2 = 3 := rfl
  have w32 : walk 3 2 = 1 := rfl
  have w33 : walk 3 3 = 0 := rfl
  have w03 : walk 0 3 = 3 := rfl
  have m11 : mul 1 1 = 4 := rfl
  have m22 : mul 2 2 = 4 := rfl
  have m33 : mul 3 3 = 4 := rfl
  simp only [triangle, rephase, w01, w11, w12, w32, w33, w03, m11, m22, m33]
  omega

-- A stationary junction cannot give a nontrivial triangle.
theorem stationary (p : Q → Q → Int) : triangle (fun _ => p) = 0 := by
  simp [triangle]

-- Six local contacts make a hexagon. Gauge tag at a node touches
-- two neighbors. One independent anchor distinguishes empty from full.
theorem filter (a b c d e f : Bool)
    (ab : (a ^^ b) = false) (bc : (b ^^ c) = false)
    (cd : (c ^^ d) = false) (de : (d ^^ e) = false)
    (ef : (e ^^ f) = false) (anchor : a = true) :
    a && b && c && d && e && f := by
  grind

-- Averages of individual sign knobs discard unequal source indices.
-- Use natural numbers so the size of the source roster is unrestricted.
def tie (x y : Nat) : Nat := if x = y then 1 else 0

theorem one_source (a b c d e f : Nat) :
    (if a = 0 then 0 else 1) * tie a b * tie b c * tie c d * tie d e * tie e f =
    (if a ≠ 0 ∧ b = a ∧ c = a ∧ d = a ∧ e = a ∧ f = a then 1 else 0) := by
  unfold tie
  grind

#print axioms one_source
#print axioms telescope
#print axioms gauge
#print axioms stationary
#print axioms filter
end Junction
