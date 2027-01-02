import Std
namespace Service
abbrev I := Fin 7
abbrev S := I × I
def dif (p : S) := p.1 - p.2
def y (d : I) := decide (d = 1 ∨ d = 6)
def step (p : S) : S :=
  if y (dif p) then (p.1, p.2 - 1) else (p.1 + 1, p.2)
def back (p : S) : S :=
  if y (dif p - 1) then (p.1,p.2+1) else (p.1-1,p.2)
def iter (n : Nat) (p : S) : S := Nat.rec p (fun _ v => step v) n
def phase (d : I) := decide (d = 0 ∨ d = 1)
set_option maxRecDepth 4096
set_option maxHeartbeats 16000000
theorem drift : ∀ r s : I, dif (step (r,s)) = r - s + 1 := by decide +kernel
theorem inverse : ∀ r s : I, back (step (r,s)) = (r,s) ∧ step (back (r,s)) = (r,s) := by
  decide +kernel
theorem seven : ∀ r s : I, iter 7 (r,s) = (r-2,s-2) := by decide +kernel
theorem correction : ∀ d : I, phase (d+1) = (phase d ^^ y d) := by decide +kernel
theorem indistinguishable :
    ¬∃ f : Bool → Bool, ∀ d : I, phase d = f (y d) := by
  rintro ⟨f,h⟩
  have a : true = f false := h 0
  have b : false = f false := h 2
  rw [← b] at a
  contradiction

-- E, Y owner, local row 51. Long ungranted plateau 2,3,4,5.
def mask (j : I) : Nat :=
  match j.val with
  | 0 => 113 | 1 => 71 | 2 => 30 | 3 => 120 | 4 => 99 | 5 => 15 | _ => 60
def readAt (j d : I) := (mask j).testBit d.val
def low (old : Bool) (d : I) :=
  if old then readAt 4 d else !(readAt 6 d)
def poll (old : Bool) (i j k : I) :=
  if readAt 0 i then (readAt 1 j && readAt 3 k) else low old j
def together (i j : I) :=
  i = j ∨ (2 ≤ i.val ∧ i.val ≤ j.val ∧ j.val ≤ 5)
theorem still : ∀ d : I, ∀ old : Bool, poll old d d d = y d := by decide +kernel
theorem torn : together 2 5 ∧ poll true 2 5 5 = true ∧ y 5 = false := by unfold together; decide +kernel
theorem safe : ∀ i j k : I, together i j → together j k →
  y i = false → y j = false → y k = false → poll false i j k = false := by
  unfold together
  decide +kernel

-- Any two adaptive reads fail even on stable input. A second read
-- must separate both labels inside each first branch.
def split (a b : I) (v : Bool) :=
  ∀ i j : I, readAt a i = v → readAt a j = v → readAt b i = readAt b j → y i = y j
theorem obstruction : ∀ a : I, ∃ v : Bool, ∀ b : I, ¬split a b v := by
  unfold split
  decide +kernel

#print axioms drift
#print axioms inverse
#print axioms seven
#print axioms correction
#print axioms indistinguishable
#print axioms still
#print axioms torn
#print axioms safe
#print axioms obstruction
end Service
