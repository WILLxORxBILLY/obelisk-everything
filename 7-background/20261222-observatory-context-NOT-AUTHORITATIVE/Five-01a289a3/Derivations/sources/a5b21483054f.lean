import Rewire

/-! Outside the six fixed destinations, exchange the field roles for
one instance of rxy. This is the only new address used below. -/
namespace Erasure
open Obelisk.Readings.MixedWrites.Persistent
open Op
set_option maxHeartbeats 18000000
set_option maxRecDepth 18000
def switchSides (s : S) : S := (s.2.2.1,s.2.2.2,s.1,s.2.1)
theorem reciprocal (s : S) :
    applyWire s none = switchSides (step (switchSides s) rxy) := by
  have c : ∀ x y, F x y = F y x := by decide
  change (_,_,_,push _ (F s.2.1.1 s.2.2.1.1)) = _
  rw [c]
  rfl

def lap (s : S) := run s [some dry,none,some rxy,some xry]
def startAt (a b : V) (h : State) := board a b false true h
def orbit (a b : V) (h : State) (i : Fin 4) :=
  let s := startAt a b h
  if i = 0 then s else if i = 1 then lap s else if i = 2 then lap (lap s)
  else lap (lap (lap s))
def high : State := (2,2,2,2)

theorem lapShift (s : S) (h : State) : lap (offset h s) = offset h (lap s) := dirty _ _ _
theorem orbitDirty (a b : V) (h : State) (i : Fin 4) :
    orbit a b h i = offset h (orbit a b (0,0,0,0) i) := by
  have t : startAt a b h = offset h (startAt a b (0,0,0,0)) := biasPlain _ _ _
  unfold orbit
  simp only [t,lapShift]
  split <;> try rfl
  split <;> try rfl
  split <;> rfl

theorem quarter (s : S) : offset high (offset high s) = s ∧
    offset high s ≠ s := by
  have e : ∀ x, xor 2 (xor 2 x) = x := by decide
  have n : ∀ x, xor 2 x ≠ x := by decide
  exact ⟨by simp [offset,bias,high,e],fun w => n _ (congrArg (fun u : S => u.1.2) w)⟩

variable {a b : V}
theorem twoLaps (k : active a b) (h : State) :
    lap (lap (startAt a b h)) = offset high (startAt a b h) := by
  have p : ∀ x y : V, x ≠ 0 → y ≠ 0 → x ≠ y →
    lap (lap (startAt x y (0,0,0,0))) = offset high (startAt x y (0,0,0,0)) := by decide +kernel
  have t : startAt a b h = offset h (startAt a b (0,0,0,0)) := biasPlain _ _ _
  have c : ∀ x y, xor x (xor 2 y) = xor 2 (xor x y) := by decide
  rw [t,lapShift,lapShift,p a b k.1 k.2.1 k.2.2]
  simp only [offset,high,bias,c]

theorem fourLaps (k : active a b) (h : State) :
    lap (lap (lap (lap (startAt a b h)))) = startAt a b h := by
  rw [twoLaps k,lapShift,lapShift,twoLaps k,(quarter _).1]

theorem rotates (k : active a b) (h : State) (i : Fin 4) :
    lap (orbit a b h i) = orbit a b h (i+1) := by
  have p : ∀ j : Fin 4, j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 := by decide
  rcases p i with e|e|e|e <;> subst i <;> first | rfl | exact fourLaps k h

theorem half (k : active a b) (h : State) (i : Fin 4) :
    orbit a b h (i+2) = offset high (orbit a b h i) := by
  have e : ∀ j : Fin 4, j+2 = j+1+1 := by decide
  rw [e,← rotates k,← rotates k]
  unfold orbit
  simp only
  split
  · exact twoLaps k h
  split
  · rw [twoLaps k,lapShift]
  split
  · rw [fourLaps k,twoLaps k,(quarter _).1]
  rw [fourLaps k,twoLaps k,lapShift,(quarter _).1]

theorem swappedView (k : active a b) (h : State) (i : Fin 4) :
    view (orbit a b h i) =
      if i.val % 2 = 1 then (b,a,a,b) else (a,b,b,a) := by
  have p : ∀ x y : V, x ≠ 0 → y ≠ 0 → x ≠ y → ∀ j : Fin 4,
      view (orbit x y (0,0,0,0) j) =
      if j.val % 2 = 1 then (y,x,x,y) else (x,y,y,x) := by decide +kernel
  rw [orbitDirty]
  exact p a b k.1 k.2.1 k.2.2 i

theorem fourDifferent (k : active a b) (h : State) : faithful (orbit a b h) := by
  intro i j e
  have p := congrArg view e
  rw [swappedView k,swappedView k] at p
  have z : j ≠ i+2 := by
    intro w
    rw [w,half k] at e
    exact (quarter _).2 e.symm
  have g := k.2.2
  have n : ∀ u v : Fin 4, v ≠ u+2 → (u.val%2 = 1 ↔ v.val%2 = 1) → u = v := by decide
  apply n i j z
  split at p <;> split at p <;> simp at p <;> grind

theorem silentSquare (k : active a b) (h : State) (i : Fin 4) (w : List Op) :
    view (wordRun (orbit a b h (i+2)) w) = view (wordRun (orbit a b h i) w) := by
  rw [half k,shifts]
  rfl
end Erasure
#print axioms Erasure.reciprocal
#print axioms Erasure.lapShift
#print axioms Erasure.orbitDirty
#print axioms Erasure.quarter
#print axioms Erasure.twoLaps
#print axioms Erasure.fourLaps
#print axioms Erasure.rotates
#print axioms Erasure.half
#print axioms Erasure.swappedView
#print axioms Erasure.fourDifferent
#print axioms Erasure.silentSquare
