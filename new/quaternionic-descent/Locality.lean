import Std

/-! Finite part of the one-way carrier test. q, x, y are the square
of the return mask and its two comparison bits. -/
namespace Locality

def first (x : Bool) := !x
def second (q x y : Bool) := !(q ^^ (first x && y))

-- e,f are singular and hit each other. After adding b*f the pairing
-- with e becomes x xor b. Another h*e changes the square by h*(x xor b).
def square (q x y b h : Bool) :=
  q ^^ (b && y) ^^ (h && (x ^^ b))

theorem translator : ∀ q x y : Bool,
    let b := first x
    let h := second q x y
    (x ^^ b) = true ∧ square q x y b h = true ∧
      square q x y b (!h) = false := by decide

-- Both bits are forced for this pair of prescribed shifts.
theorem unique : ∀ q x y b h : Bool,
    square q x y b h = true → square q x y b (!h) = false →
      b = first x ∧ h = second q x y := by decide

-- Denominator-cleared upper bound D² p ≤ M + 2D. Q,S totals are
-- over D² weighted outcomes after averaging a uniform orbit.
theorem price (D M p id charged silent : Nat)
    (h : p = id + charged + silent) (h0 : id ≤ M)
    (h1 : charged ≤ D) (h2 : silent ≤ D) :
    p ≤ M+2*D := by omega

theorem saturation (D M p : Nat)
    (cap : p ≤ M+2*D) (full : p = 3*D) : D ≤ M := by omega

-- Removing prior entanglement gives D+2M instead of M+2D on d=16.
theorem distinction (M : Nat) (h : M < 256) :
    256 + 2*M < M + 2*256 := by omega

theorem examples : (4 + 2*256)*16384 = 129*256^2 ∧
    (4 + 2*1024)*262144 = 513*1024^2 ∧
    (256 + 2*4)*8192 = 33*256^2 := by decide

#print axioms translator
#print axioms unique
#print axioms price
#print axioms saturation
#print axioms distinction
#print axioms examples
end Locality
