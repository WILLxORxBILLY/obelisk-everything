import Obelisk
import Foundation

namespace Succession
open ReturnClock AutonomousReturn
set_option maxHeartbeats 60000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096

/- Everything above the chart operates on the present physical state alone.
Bit weights just name tuples. The only comparison is a discrepancy between orders. -/
def bit (s : Z) (i j : Port) := (edgeBit s i j).toNat
def inner (s : Z) := bit s 0 5 + 2 * bit s 5 13 + 4 * bit s 6 11
def cross (s : Z) := bit s 0 2 + 2 * bit s 2 5 + 4 * bit s 2 6 + 8 * bit s 2 11
def readout (s : Z) := (inner s,cross s)

def shade : Nat → Fin 4
  | 1 | 5 => 1
  | 11 | 15 => 2
  | 2 | 4 | 7 => 3
  | _ => 0

def resolve (i : Nat) (j : Fin 4) : List Port :=
  match i,j.val with
  | 1,0 | 2,1 | 2,2 => [4]
  | 1,1 | 3,0 | 5,0 => [5]
  | 1,2 | 3,1 | 5,1 => [0]
  | 1,3 | 3,2 | 7,0 => [4,5]
  | 2,0 | 7,1 => [13]
  | 2,3 | 7,2 => [6]
  | 3,3 | 5,2 | 7,3 => [11]
  | _,_ => []
def options (s : Z) := resolve (inner s) (shade (cross s))
def advance (s : Z) : Z := match options s with
  | [] => s
  | a::_ => act a s
def evolve (s : Z) : Nat → Z
  | 0 => s
  | n+1 => advance (evolve s n)

/- The chart below is only a proof witness. The transition cannot inspect it. -/
def chart : List Z := [
  z 2 3 1 0, z 2 3 1 2, z 1 3 1 2, z 1 3 1 0,
  z 1 3 3 0, z 1 3 3 2, z 0 3 3 2, z 0 3 3 0,
  z 0 3 1 0, z 2 3 2 0, z 2 3 0 0, z 2 3 3 0,
  z 2 3 3 2, z 3 3 3 2, z 3 3 1 2, z 0 3 1 2,
  z 0 0 1 2, z 3 0 1 2, z 3 0 3 2, z 2 0 3 2,
  z 2 0 0 2, z 2 3 0 2, z 2 3 2 2, z 3 3 2 2,
  z 3 3 0 2, z 3 3 0 0, z 3 3 2 0]
def atSite (i : Scene) := chart[i.val]?.getD root
def along (i : Scene) : Scene := if i == 8 then 0 else if i == 26 then 9 else i+1
def back (i : Scene) : Scene := if i == 0 then 8 else if i == 9 then 26 else i-1
def allowed (i : Scene) := options (atSite i)
def observe (i : Scene) := readout (atSite i)
def later (i : Scene) : Nat → Scene
  | 0 => i
  | n+1 => along (later i n)

/-- Every permitted representative performs the same productive physical update. -/
theorem commonSuccessor : ∀ i, advance (atSite i) = atSite (along i) ∧
    atSite i ≠ atSite (along i) ∧ allowed i ≠ [] ∧
    (∀ a, a ∈ allowed i → act a (atSite i) = atSite (along i)) ∧
    (allowed i = [4,5] ↔ i = 13 ∨ i = 23 ∨ i = 25) ∧
    (allowed i ≠ [4,5] → (allowed i).length = 1) := by decide +kernel

theorem follows (i : Scene) (n : Nat) :
    evolve (atSite i) n = atSite (later i n) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [evolve,ih,later,(commonSuccessor _).1]

theorem returns :
    atSite 0 = (start,0) ∧ atSite 9 = (pulse,0) ∧ atSite 18 = z 3 0 3 2 ∧
    later 0 9 = 0 ∧ later 9 9 = 18 ∧ later 9 18 = 9 ∧
    (∀ i : Fin 8, atSite (later 0 (i.val+1)) ≠ atSite 0) ∧
    (∀ i : Fin 17, atSite (later 9 (i.val+1)) ≠ atSite 9) ∧
    (∀ i, back (along i) = i ∧ along (back i) = i) := by decide +kernel

theorem conjugate : ∀ i, step (dock (actual i)) = dock (actual (along i)) := by
  decide +kernel

theorem preserves (i : Scene) (n : Nat) :
    iterate n (dock (actual i)) = dock (actual (later i n)) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [iterate,ih,later,conjugate]

theorem physicalRecord : Recover (fun i => fiveShape (atSite i))
    (fun i => (question i, fun n => iterate n (dock (actual i)))) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  have h : ∀ i j, fiveShape (atSite i) = fiveShape (atSite j) → i = j := by decide +kernel
  intro i j e
  rw [h i j e]

#print axioms commonSuccessor
#print axioms follows
#print axioms returns
#print axioms conjugate
#print axioms preserves
#print axioms physicalRecord
end Succession
