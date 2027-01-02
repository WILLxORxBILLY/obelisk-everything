import Ports

/-! The eight port records give the signed coordinate vectors of ℚ(i)².
The formulas use pairs of rationals in real, imaginary order. -/
set_option autoImplicit false
namespace WitnessPorts.Pauli

def X (v : Bits) : Bits := ⟨!v.x, v.y, v.k⟩
def Z (v : Bits) : Bits := ⟨v.x, v.y, v.k ^^ v.x⟩
def Y (v : Bits) : Bits := I (R v)

abbrev Scalar := Rat × Rat
abbrev Column := Scalar × Scalar

def neg (z : Scalar) : Scalar := (-z.1, -z.2)
def timesI (z : Scalar) : Scalar := (-z.2, z.1)

/-- (-1)^k i^y e_x, with x choosing a component. -/
def basis (v : Bits) : Column :=
  let s : Rat := if v.k then -1 else 1
  let z : Scalar := if v.y then (0,s) else (s,0)
  if v.x then ((0,0),z) else (z,(0,0))

private def read (w : Column) : Bits :=
  let x := w.1 == (0,0)
  let z := if x then w.2 else w.1
  ⟨x, z.1 == 0, z.1 == -1 || z.2 == -1⟩

theorem faithful : Function.Injective basis := by
  have left (v : Bits) : read (basis v) = v := by
    rcases v with ⟨x,y,k⟩
    cases x <;> cases y <;> cases k <;> rfl
  intro v u h
  exact (left v).symm.trans ((congrArg read h).trans (left u))

/-- X exchanges the components, Z changes the second sign, and Y
has rows (0, -i) and (i, 0). All identities hold on the eight records. -/
theorem actions (v : Bits) :
    let (p,q) := basis v
    basis (X v) = (q,p) ∧
    basis (Z v) = (p,neg q) ∧
    basis (I v) = (timesI p,timesI q) ∧
    basis (J v) = (neg p,neg q) ∧
    basis (R v) = (neg q,p) ∧
    basis (Y v) = (neg (timesI q),timesI p) := by
  rcases v with ⟨x,y,k⟩
  cases x <;> cases y <;> cases k <;> exact ⟨rfl,rfl,rfl,rfl,rfl,rfl⟩

variable {P : Type} {S : Op P} (F : Frame S)

def runX (p : Reg P) : Reg P := ⟨S (F.K false) (F.K true) p.x, p.y, p.k⟩
def runZ (p : Reg P) : Reg P := ⟨p.x, p.y, S (F.X false) p.x p.k⟩

/-- The same exchanges on encoded ports implement X, Z and Y. -/
theorem execute (v : Bits) :
    runX F (F.encode v) = F.encode (X v) ∧
    runZ F (F.encode v) = F.encode (Z v) ∧
    F.runI (runX F (runZ F (F.encode v))) = F.encode (Y v) := by
  have hx (u) : runX F (F.encode u) = F.encode (X u) := by
    unfold runX Frame.encode X
    rw [F.swapX]
  have hz : runZ F (F.encode v) = F.encode (Z v) := by
    unfold runZ Frame.encode Z
    rw [F.toggle]
  exact ⟨hx v,hz,by rw [hz,hx]; exact (F.execute (R v)).2.1⟩

end WitnessPorts.Pauli
#print axioms WitnessPorts.Pauli.faithful
#print axioms WitnessPorts.Pauli.actions
#print axioms WitnessPorts.Pauli.execute
