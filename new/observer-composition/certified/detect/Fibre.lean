import Std
set_option autoImplicit false
namespace Curvature
abbrev M := BitVec 4

-- Two rows packed as 00 00. Columns use the two low and two high bits.
def hit (t x : M) : Nat := (t == x).toNat
def count (p q t : M) : Nat :=
  hit t 0 + hit t p + hit t q + hit t (p ^^^ q)

set_option maxHeartbeats 5000000
set_option maxRecDepth 20000

theorem coset : ∀ p q t, count p q t ≤ count p q 0 := by decide

-- For a=0,1,2,3, p and q stand for V(e₁),V(e₂); xor in the
-- corresponding columns of the outer product with a.
def total (p q w x y z : M) : Nat :=
  count p q w + count (p ^^^ 1) (q ^^^ 4) x +
  count (p ^^^ 2) (q ^^^ 8) y + count (p ^^^ 3) (q ^^^ 12) z
def aligned (p q : M) : Prop :=
  (p = 0 ∧ q = 0) ∨ (p = 1 ∧ q = 4) ∨
  (p = 2 ∧ q = 8) ∨ (p = 3 ∧ q = 12)
instance (p q : M) : Decidable (aligned p q) := by unfold aligned; infer_instance

theorem cap : ∀ p q, total p q 0 0 0 0 ≤ 7 := by decide
theorem exact : ∀ p q, total p q 0 0 0 0 = 7 ↔ aligned p q := by decide

theorem seven (p q w x y z : M) : total p q w x y z ≤ 7 := by
  have h := cap p q
  have h₀ := coset p q w
  have h₁ := coset (p ^^^ 1) (q ^^^ 4) x
  have h₂ := coset (p ^^^ 2) (q ^^^ 8) y
  have h₃ := coset (p ^^^ 3) (q ^^^ 12) z
  unfold total at *
  omega

theorem saturation (p q w x y z : M) (h : total p q w x y z = 7) :
    aligned p q := by
  apply (exact p q).mp
  have hh := cap p q
  have h₀ := coset p q w
  have h₁ := coset (p ^^^ 1) (q ^^^ 4) x
  have h₂ := coset (p ^^^ 2) (q ^^^ 8) y
  have h₃ := coset (p ^^^ 3) (q ^^^ 12) z
  unfold total at *
  omega

theorem constant : ∀ t, total 0 0 t t t t = 7 ↔ t = 0 := by decide

#print axioms coset
#print axioms cap
#print axioms exact
#print axioms seven
#print axioms saturation
#print axioms constant
end Curvature

namespace Core
abbrev A := BitVec 2
def symp (x y : A) : Bool := (x[0] && y[1]) ^^ (x[1] && y[0])
def pmul (x y : A) : A :=
  if x = 0 ∨ y = 0 then 0 else if x = y then x else x ^^^ y

structure V where
  h : Bool
  p : A
  q : A
deriving DecidableEq

def mul (x y : V) : V :=
  ⟨(x.h && y.h) ^^ symp x.p y.p ^^ symp x.q y.q,
   pmul x.p y.p ^^^ (if x.h then y.p else 0) ^^^ (if y.h then x.p else 0),
   pmul x.q y.q ^^^ (if x.h then y.q else 0) ^^^ (if y.h then x.q else 0)⟩

set_option maxHeartbeats 5000000
set_option maxRecDepth 10000
theorem coreMismatch : ∀ a b p q r s,
    let x := V.mk a p q
    let y := V.mk b r s
    mul x (mul x y) ≠ mul x y ↔
      ((symp p r = true ∧ q ≠ 0) ∨ (symp q s = true ∧ p ≠ 0)) := by decide
#print axioms coreMismatch
end Core
