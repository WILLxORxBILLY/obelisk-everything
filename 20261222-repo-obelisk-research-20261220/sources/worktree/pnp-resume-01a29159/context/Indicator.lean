-- Definitions copied verbatim from HC4UniversalClosure.lean, lines 44,47,104–113.
def bit0Int (y : Int) : Int := y % 2
def choose2Mod2Int (y : Int) : Int := (y * (y - 1) / 2) % 2
/-- Pointwise XOR on `Fin n → Bool`. -/
def vxor {n : Nat} (x y : Fin n → Bool) : Fin n → Bool :=
  fun i => xor (x i) (y i)

/-- Integer 4th finite difference `Δ_{a,b,c,d} F (t)` over `(Fin n → Bool, ⊕)`. -/
def diff1Z {n : Nat} (a : Fin n → Bool) (F : (Fin n → Bool) → Int) (t : Fin n → Bool) : Int :=
  F (vxor t a) - F t

def diff4Z {n : Nat} (a b c d : Fin n → Bool) (F : (Fin n → Bool) → Int) (t : Fin n → Bool) : Int :=
  diff1Z d (diff1Z c (diff1Z b (diff1Z a F))) t
abbrev Bits := Fin 4 → Bool
def bit (b : Bool) : Int := if b then 1 else 0
def e (i : Fin 4) : Bits := fun j => decide (i=j)
def diff (f : Bits → Int) := diff4Z (e 0) (e 1) (e 2) (e 3) f (fun _ => false)
def z (x : Bits) := bit (x 0 && x 1)
def m (x : Bits) := 5 + 4*z x
def Y (x : Bits) := (m x - 1)/2 + z x*(bit (x 2) + bit (x 3) + bit (xor (x 2) (x 3)))
theorem low (x : Bits) : m x % 2 = 1 ∧ bit0Int (Y x) = 0 := by
  unfold bit0Int Y m z bit
  cases x 0 <;> cases x 1 <;> cases x 2 <;> cases x 3 <;> decide
set_option maxRecDepth 8000
set_option maxHeartbeats 4000000
theorem discrepancy : diff Y = -2 ∧ diff (fun x => bit0Int (Y x)) = 0 ∧
    diff (fun x => choose2Mod2Int (Y x)) % 2 = 1 := by decide +kernel
#print axioms low
#print axioms discrepancy
