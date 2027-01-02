import Std
namespace Pentagon

-- The sign of a relation in a fixed order. localCross includes the
-- selected intermediate crossings and the target when crossed.
def transport (s active actorUsed localCross inverse : Bool) : Bool :=
  s ^^ (active && (localCross ^^ (actorUsed ^^ active) ^^ inverse))

theorem twice (s active used cross : Bool) :
    transport (transport s active used cross false) active (used ^^ active) cross false
      = (s ^^ active) := by
  cases s <;> cases active <;> cases used <;> cases cross <;> decide
theorem undo (s active used cross rev : Bool) :
    transport (transport s active used cross rev) active (used ^^ active) cross (!rev)
      = s := by
  cases s <;> cases active <;> cases used <;> cases cross <;> cases rev <;> decide

-- A shared word of effective hits cannot distinguish hidden lifts by its
-- projected execution. A signed column is a point of a two-element fibre.
def carry (w : List Bool) (s : Bool) := w.foldl (fun a b => a ^^ b) s
theorem relabel (w : List Bool) (s r : Bool) :
    carry w (s ^^ r) = (carry w s ^^ r) := by
  induction w generalizing s with
  | nil => rfl
  | cons a w ih =>
    change carry w ((s ^^ r) ^^ a) = (carry w (s ^^ a) ^^ r)
    rw [show ((s ^^ r) ^^ a) = ((s ^^ a) ^^ r) by cases s <;> cases a <;> cases r <;> decide, ih]
theorem block {V : Type} (obs : V) (f : V → Bool) (s : Bool) :
    ¬ (f obs = s ∧ f obs = !s) := by
  rintro ⟨a,b⟩
  have := a.symm.trans b
  cases s <;> contradiction

-- Seven anticommuting site symbols 0..6 and a commuting exterior
-- involution e. Track the coefficient, the sorted site subset and e.
structure W where
  mask : Nat
  ext : Bool
  neg : Bool
deriving DecidableEq, Repr

def right (p : W) (j : Nat) : W :=
  let sign := ((List.range 7).filter fun i => j < i && p.mask.testBit i).length % 2 == 1
  ⟨p.mask ^^^ (1 <<< j),p.ext,p.neg ^^ sign⟩
def step (p : W) (i : Nat) := right (right p i) (i+1)
def play (p : W) (l : List Nat) := l.foldl step p
def init : W := ⟨72,true,false⟩
def mark (p : W) : W :=
  let a := step p 3
  ⟨a.mask,!a.ext,!a.neg⟩
def state (n : Nat) := play init ([2,1,0,5,4,3].take n)
def loopA (p : W) := play (mark (step p 2)) [4,5]
def loopB (p : W) := mark (play p [0,1,2])
set_option maxRecDepth 4096
set_option maxHeartbeats 4000000
theorem opening :
    play (show W from ⟨9,true,true⟩) [0,3,1,2] = ⟨24,true,true⟩ := by decide +kernel
theorem positions :
    state 1 = ⟨68,true,true⟩ ∧ state 5 = ⟨17,true,true⟩ ∧ state 6 = ⟨9,true,false⟩ := by
  decide +kernel
theorem closure (s : Bool) :
    loopA ⟨68,true,s⟩ = ⟨0,false,s⟩ ∧ loopB ⟨17,true,s⟩ = ⟨0,false,s⟩ := by
  cases s <;> decide +kernel
def meet (j : Nat) := decide (j = 2 ∨ j = 4)
theorem incoming :
    (loopA (state 1)).neg = meet 2 ∧ (loopB (state 5)).neg = meet 4 ∧
    (∀ j : Fin 6, j.val ≠ 2 → j.val ≠ 4 →
      (loopA ⟨68,true,false⟩).neg = meet j.val ∧
      (loopB ⟨17,true,false⟩).neg = meet j.val) := by decide +kernel
#print axioms twice
#print axioms undo
#print axioms relabel
#print axioms block
#print axioms opening
#print axioms positions
#print axioms closure
#print axioms incoming
end Pentagon
