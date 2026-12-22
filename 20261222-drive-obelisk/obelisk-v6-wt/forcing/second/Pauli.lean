import Changes

/-! A representation choice, checked entry by entry. Gaussian integers are
represented by their real and imaginary parts. No approximations or oracles. -/
namespace Obelisk.Second.Pauli
abbrev Entry := Int × Int
def mulG (a b : Entry) : Entry :=
  (a.1 * b.1 - a.2 * b.2, a.1 * b.2 + a.2 * b.1)
def addG (a b : Entry) : Entry := (a.1 + b.1, a.2 + b.2)
def negG (a : Entry) : Entry := (-a.1, -a.2)

structure Mat where
  a : Entry
  b : Entry
  c : Entry
  d : Entry
  deriving DecidableEq

def mul (m n : Mat) : Mat :=
  ⟨addG (mulG m.a n.a) (mulG m.b n.c), addG (mulG m.a n.b) (mulG m.b n.d),
   addG (mulG m.c n.a) (mulG m.d n.c), addG (mulG m.c n.b) (mulG m.d n.d)⟩

def opp (m : Mat) : Mat := ⟨negG m.a, negG m.b, negG m.c, negG m.d⟩
def signed (s : Bool) (m : Mat) : Mat := if s then opp m else m

/-- Identity, iX, iZ and iY, with (iX)(iZ) = iY. -/
def lift : Change → Mat
  | .nil => ⟨(1,0), (0,0), (0,0), (1,0)⟩
  | .io  => ⟨(0,0), (0,1), (0,1), (0,0)⟩
  | .od  => ⟨(0,1), (0,0), (0,0), (0,-1)⟩
  | .di  => ⟨(0,0), (1,0), (-1,0), (0,0)⟩

def phase (x y : Change) : Bool :=
  (seen x .I && seen y .I) ^^ (seen x .D && seen y .D) ^^ (seen x .D && seen y .I)

theorem product (x y : Change) :
    mul (lift x) (lift y) = signed (phase x y) (lift (fuse x y)) := by
  cases x <;> cases y <;> decide

theorem commutation (x y : Change) :
    mul (lift x) (lift y) = signed (other x y) (mul (lift y) (lift x)) := by
  cases x <;> cases y <;> decide

theorem anticommutation (x y : Change) :
    mul (lift x) (lift y) = opp (mul (lift y) (lift x)) ↔ other x y = true := by
  cases x <;> cases y <;> decide

theorem squares (x : Change) :
    mul (lift x) (lift x) = signed (active x) (lift .nil) := by
  cases x <;> decide

theorem distinct_up_to_sign (x y : Change) (s : Bool) :
    lift x = signed s (lift y) ↔ x = y ∧ s = false := by
  cases x <;> cases y <;> cases s <;> decide

theorem cocycle (x y z : Change) :
    (phase x y ^^ phase (fuse x y) z) = (phase y z ^^ phase x (fuse y z)) := by
  cases x <;> cases y <;> cases z <;> rfl

end Obelisk.Second.Pauli
#print axioms Obelisk.Second.Pauli.product
#print axioms Obelisk.Second.Pauli.anticommutation
#print axioms Obelisk.Second.Pauli.squares
#print axioms Obelisk.Second.Pauli.distinct_up_to_sign
#print axioms Obelisk.Second.Pauli.cocycle
