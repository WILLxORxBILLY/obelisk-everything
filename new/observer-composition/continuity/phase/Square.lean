import Std
set_option autoImplicit false
set_option maxHeartbeats 4000000
namespace Corner

-- Independent signed x,y,z, squared to +1. Ordered basis x,y,z.
-- Only x,y and y,z anticommute. False is the positive sign.
structure W where
  g : BitVec 3
  s : Bool
deriving DecidableEq, Repr

def μ (u v : W) : W :=
  ⟨u.g ^^^ v.g, u.s ^^ v.s ^^ (u.g[1] && v.g[0]) ^^ (u.g[2] && v.g[1])⟩
def neg (u : W) : W := ⟨u.g,!u.s⟩
def sign (b : Bool) (u : W) : W := ⟨u.g,b ^^ u.s⟩
def x : W := ⟨1,false⟩
def y : W := ⟨2,false⟩
def z : W := ⟨4,false⟩
def w (a : Bool) : W := ⟨7,!a⟩
def e (a b : Bool) := sign (a ^^ b) x

-- i cancels in comparisons of the two oriented actors.
theorem opposite : ∀ a b,
    μ z (w a) = sign a (μ x y) ∧
    μ (w a) (e a b) = sign b (μ y z) ∧
    μ (w a) (w a) = ⟨0,false⟩ := by decide

-- One equal pair and one cancellation among the four summands of
-- (x+y)(z+w). This calculation avoids adding fictitious grades.
theorem collapse : ∀ a,
    μ y (w a) = sign a (μ x z) ∧
    μ x (w a) = sign (!a) (μ y z) := by decide

-- Reverse order changes exactly the two off-diagonal summands.
theorem reverse : ∀ a,
    μ z x = μ x z ∧ μ (w a) y = μ y (w a) ∧
    μ z y = neg (μ y z) ∧ μ (w a) x = neg (μ x (w a)) := by decide

def uv (a : Bool) : W := if a then μ y z else μ x z
def vu (a : Bool) : W := if a then μ z y else μ z x

theorem orders : ∀ a, vu a = sign a (uv a) ∧ μ (uv a) (vu a) = ⟨0,false⟩ ∧
    μ (vu a) (uv a) = ⟨0,false⟩ := by decide

theorem signedProbe : ∀ a,
    μ (μ (uv a) x) (vu a) = sign a x ∧
    μ (μ (vu a) x) (uv a) = sign a x := by decide

theorem recover : ∀ a b c d,
    (e a b = e c d ∧ sign a x = sign c x) ↔ (a = c ∧ b = d) := by decide

theorem missed : e true true = e false false ∧ uv true ≠ uv false := by decide

-- Under bare signs, each control measures two incidences. The full
-- four-call defect factors through U-to-U and V-to-V comparisons.
def phase (m : BitVec 4) := m[0] ^^ m[1] ^^ m[2] ^^ m[3]
theorem pairChecks : ∀ m, phase m =
    ((m[0] ^^ m[3]) ^^ (m[1] ^^ m[2])) := by decide
theorem oneMiss : ∀ i j : Fin 4, ∃ m : BitVec 4,
    m[i.val]! = m[j.val]! ∧ phase m = true := by decide

#print axioms opposite
#print axioms collapse
#print axioms reverse
#print axioms orders
#print axioms signedProbe
#print axioms recover
#print axioms missed
#print axioms pairChecks
#print axioms oneMiss
end Corner
