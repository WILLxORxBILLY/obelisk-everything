import After

/-! States are indexed by the four distinct observed traces. X, Z, Y
are the unknown updates and a, b, c their unknown answer columns. -/
namespace ChangeQuestion.Word
open ObeliskV6.Cocycles.Z2xZ2
set_option autoImplicit false
abbrev Trace := Bool × Bool × Bool × Bool × Bool × Bool × Bool × Bool
abbrev Move := G → G
abbrev Bit := G → Bool
def x (p : G) := p.1
def z (p : G) := p.2
def y (p : G) := xor p.1 p.2
variable (X Z Y : Move) (a b c : Bit)
def track (p : G) : Trace :=
  let s1 := X p
  let s2 := Z s1
  let s3 := Y s2
  let s4 := Z s3
  let s5 := Y s4
  let s6 := X s5
  let s7 := Y s6
  let s8 := X s7
  (xor (a p) (b s1), xor (b s1) (c s2), xor (c s2) (b s3),
    xor (b s3) (c s4), xor (c s4) (a s5), xor (a s5) (c s6),
    xor (c s6) (a s7), xor (a s7) (b s8))

def target (p : G) : Trace :=
  (xor (x p) (!z p), xor (!z p) (y p), xor (y p) (z p),
   xor (z p) (!y p), xor (!y p) (x p), xor (x p) (y p),
   xor (y p) (!x p), xor (!x p) (z p))

def Fits := ∀ p, track X Z Y a b c p = target p

def Raw (f : Bit) := ∀ p,
  a p = xor (x p) (f p) ∧
  b (X p) = xor (!z p) (f p) ∧
  c (Z (X p)) = xor (y p) (f p) ∧
  b (Y (Z (X p))) = xor (z p) (f p) ∧
  c (Z (Y (Z (X p)))) = xor (!y p) (f p) ∧
  a (Y (Z (Y (Z (X p))))) = xor (x p) (f p) ∧
  c (X (Y (Z (Y (Z (X p)))))) = xor (y p) (f p) ∧
  a (Y (X (Y (Z (Y (Z (X p))))))) = xor (!x p) (f p) ∧
  b (X (Y (X (Y (Z (Y (Z (X p)))))))) = xor (z p) (f p)

def Exact := ∀ p,
  X p = (p.1,!p.2) ∧ Z p = (!p.1,p.2) ∧ Y p = (!p.1,!p.2) ∧
  a p = x p ∧ b p = z p ∧ c p = y p
end ChangeQuestion.Word

#print axioms ChangeQuestion.Word.target
#print axioms ChangeQuestion.Word.track
