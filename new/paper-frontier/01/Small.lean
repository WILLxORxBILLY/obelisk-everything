-- Lean 4.15.0, core. All sums of bits use xor.
def q (u v : Bool) := u && v

theorem localSign (a b c d f : Bool) :
    let left := a ^^ b ^^ d   -- 123 from 012,013,023
    let right := b ^^ c ^^ f  -- 134 from 013,014,034
    (((!b && left) ^^ ((b ^^ right) && (c ^^ right))) ^^ (!right && left))
      = q (c ^^ f) (a ^^ d ^^ f) := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases f <;> decide

theorem future (u v x y : Bool) :
    (∀ a b, q (u ^^ a) (v ^^ b) = q (x ^^ a) (y ^^ b)) ↔ u = x ∧ v = y := by
  cases u <;> cases v <;> cases x <;> cases y <;> decide

theorem polarization (u v a b : Bool) :
    (q (u ^^ a) (v ^^ b) ^^ q u v ^^ q a b) = ((u && b) ^^ (v && a)) := by
  cases u <;> cases v <;> cases a <;> cases b <;> decide

-- Z8 active, S = -signature/16, B = -P/16. Units of -1/16.
-- Canonical representative k S + j B. 2 S = 2 B.
def sample (k j x : Nat) := (k + j*x*x) % 16
theorem twoTests (k l i j : Nat) (hk : k < 2) (hl : l < 2)
    (hi : i < 16) (hj : j < 16)
    (h : sample k i 1 = sample l j 1)
    (g : sample k i 3 = sample l j 3) : k = l ∧ i = j := by
  unfold sample at h g
  omega

-- Even dimension precludes absolute trace one for a reflection.
theorem traceParity (r d : Nat) : (2*r : Int) - 2*d ≠ 1 ∧ (2*r : Int) - 2*d ≠ -1 := by
  omega
#print axioms localSign
#print axioms future
#print axioms polarization
#print axioms twoTests
#print axioms traceParity

-- Input bits are evaluations of x^4 y, x^3 y^2, x^2 y^3, x y^4.
-- The hypotheses are the integrated Wu identities, not formalized topology.
theorem anisotropic (a b c d : Bool)
    (wu2 : a = (a ^^ b ^^ c)) (wu1 : (a ^^ b ^^ c ^^ d) = false) :
    (a ^^ d) = false := by
  revert wu2 wu1
  cases a <;> cases b <;> cases c <;> cases d <;> decide

def anisPlane (a b : Bool) := (a ^^ b ^^ (a && b))

theorem twoAnisotropicPlanes :
    let Q := fun a b c d => anisPlane a b ^^ anisPlane c d
    Q true false true false = false ∧ Q false true true false = false ∧
    Q true true false false = true := by decide

def pathCharge (a b c d e : Bool) :=
  (a ^^ b ^^ c ^^ d ^^ e ^^ (a && b) ^^ (b && c) ^^ (c && d) ^^ (d && e))

theorem pathFlip (a b c d e : Bool) :
    pathCharge (!a) b (!c) d (!e) = !(pathCharge a b c d e) := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> decide

#print axioms anisotropic
#print axioms twoAnisotropicPlanes
#print axioms pathFlip
