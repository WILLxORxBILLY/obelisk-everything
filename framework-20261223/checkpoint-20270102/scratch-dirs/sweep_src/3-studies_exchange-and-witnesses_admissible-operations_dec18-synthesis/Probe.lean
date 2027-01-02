import Obelisk
import Supply
namespace Reentry
open Supply
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000

def A := change (change seed (1,3)) (2,6)
def E := change A (1,6)
def slots := List.range 8
def link (v : List Nat) (i j : Nat) := contact v (i,j)
def neighbors (v : List Nat) (i : Nat) := slots.filter (link v i)
def degree (v : List Nat) (i : Nat) := (neighbors v i).length
def signature (v : List Nat) (i : Nat) :=
  (degree v i,slots.map fun k => ((neighbors v i).filter fun j => degree v j == k).length)
def two (t : Bool) :=
  if t then (signature E 0,signature E 3) else (signature E 3,signature E 0)
def third (t : Bool) :=
  (neighbors E (if t then 0 else 3)).any fun i => signature E i == signature E 2

theorem conflict : two true = two false ∧ third true = true ∧ third false = false := by
  decide +kernel
theorem localMinimum {Y : Type} (m : Bool → Y) :
    (∃ d : {y // ∃ t, (two t,m t) = y} → Bool,
      ∀ t, d ⟨(two t,m t),t,rfl⟩ = t) ↔ m true ≠ m false := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h eq
    exact Bool.noConfusion (h true false (Prod.ext conflict.1 eq))
  · intro h i j e
    have same : m i = m j := congrArg Prod.snd e
    cases i <;> cases j <;> simp_all
theorem threeAttains :
    ∃ d : {y // ∃ t, (two t,third t) = y} → Bool,
      ∀ t, d ⟨(two t,third t),t,rfl⟩ = t := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  decide +kernel

-- Explicit complete arrangements through the test contact in E.
theorem included :
    ([(3,5),(0,1),(2,7),(4,6)].all (contact E) = true) ∧
    E = [1,2,4,10,16,32,70,128] := by decide +kernel

def write (v : List Nat) (e : Edge) :=
  if contact v e then change v e else v
def sample : List Edge := [(1,6),(7,2),(0,5),(0,3),(3,5),(0,3),(7,2),(1,6)]
def fired (v : List Nat) : List Edge → Bool
  | [] => true
  | e :: w => Obelisk.BinarySign.crossing (contact v e) (fired (write v e) w)
theorem everyStep (v : List Nat) (e : Edge) (w : List Edge) :
    fired v (e::w) = (contact v e && fired (write v e) w) := by
  rw [fired,Obelisk.BinarySign.crossing_eq_and]
theorem examplePath : fired A sample = true ∧ sample.foldl write A = change A (3,5) ∧
    sample.tail.foldl write E = change A (3,5) ∧ change A (3,5) ≠ E := by
  decide +kernel

-- The control that requests a fresh nonexcluded input to stay idle.
def current (_ : Bool) := E
theorem noRestart :
    ¬ (∃ d : {y // ∃ i, current i = y} → Bool, ∀ i, d ⟨current i,i,rfl⟩ = i) := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact fun h => Bool.noConfusion (h true false rfl)
theorem restartMinimum {Y : Type} (m : Bool → Y) :
    (∃ d : {y // ∃ i, (current i,m i) = y} → Bool,
      ∀ i, d ⟨(current i,m i),i,rfl⟩ = i) ↔ m true ≠ m false := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h e => Bool.noConfusion (h true false (Prod.ext rfl e))
  · intro h i j e
    have same : m i = m j := congrArg Prod.snd e
    cases i <;> cases j <;> simp_all
theorem restartAttains :
    ∃ d : {y // ∃ i, (current i,i) = y} → Bool,
      ∀ i, d ⟨(current i,i),i,rfl⟩ = i := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact fun _ _ e => congrArg Prod.snd e

-- For a family of possibly branching executions on unmarked states,
-- any realized prefix can be spliced to every allowed suffix.
variable {X Y : Type}
theorem restartConstraint (reach : X → X → Prop) (finish : X → X → Prop)
    (splice : ∀ x y z, reach x y → finish y z → finish x z)
    (x y : X) (leg : reach x y) (terminates : ∃ z, finish y z)
    (ok : X → X → Prop)
    (safeX : ∀ z, finish x z → ok x z) (safeY : ∀ z, finish y z → ok y z) :
    ∃ z, ok x z ∧ ok y z := by
  obtain ⟨z,h⟩ := terminates
  exact ⟨z,safeX z (splice x y z leg h),safeY z h⟩

theorem sameGoal (obs : X → Y) (goal : X → List Nat) (i j : X)
    (same : obs i = obs j) (diff : goal i ≠ goal j) :
    ¬ (∃ d : {y // ∃ x, obs x = y} → List Nat,
      ∀ x, d ⟨obs x,x,rfl⟩ = goal x) := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact fun h => diff (h i j same)


def table (v : List Nat) := slots.map fun i => slots.map (link v i)
def sees (g : List (List Bool)) (i j : Nat) := ((g.getD i []).getD j false)
def pairs (g : List (List Bool)) : Nat → List Nat → Bool
  | 0, xs => xs.isEmpty
  | _+1, [] => true
  | n+1, i :: xs => xs.any fun j => sees g i j && pairs g n (xs.erase j)
def classify (v : List Nat) :=
  let g := table v
  if !sees g 3 5 then 3
  else if pairs g 3 [0,1,2,4,6,7] then 2
  else if pairs g 4 slots then 1 else 0
def candidates (v : List Nat) : List Edge :=
  slots.flatMap fun i => (slots.filter (link v i)).map (i,·)
def parentClass (e : Edge) :=
  let t := change A e
  let ps := candidates t
  let kinds := ps.map fun f => classify (change t f)
  ps.length == 24 && kinds.count 0 == 13 && kinds.count 2 == 10 &&
    (ps.filter fun f => classify (change t f) == 1) == [e] &&
    change t e == A
theorem firstTarget : parentClass (3,5) = true := by decide +kernel
theorem secondTarget : parentClass (5,3) = true := by decide +kernel

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms conflict
#print axioms localMinimum
#print axioms threeAttains
#print axioms included
#print axioms everyStep
#print axioms examplePath
#print axioms noRestart
#print axioms restartMinimum
#print axioms restartAttains
#print axioms restartConstraint
#print axioms sameGoal
#print axioms firstTarget
#print axioms secondTarget
end Reentry
