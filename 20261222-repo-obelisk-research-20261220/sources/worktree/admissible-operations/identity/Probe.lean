import Obelisk
import Supply
namespace IdentityStudy
open Supply
set_option maxRecDepth 12000
set_option maxHeartbeats 12000000

-- Bilinear update, with a zero self comparison. No finiteness required.
theorem row {X I : Type} (B : X → X → Bool) (add : X → X → X)
    (lin : ∀ x y z, B x (add y z) = (B x y != B x z))
    (alt : ∀ x, B x x = false) (v : I → X) (a b : I) [DecidableEq I] :
    ∀ i, B (v a) (if i = b then add (v b) (v a) else v i) = B (v a) (v i) := by
  intro i
  by_cases e : i = b
  · simp [e,lin,alt]
  · simp [e]

-- What would the actor open between two of its positive neighbors?
theorem flip (link : Bool) :
    opening true (link != true) = !(opening true link) := by
  cases link <;> decide

-- An actor used alone on its positive neighbors toggles each edge by the
-- parity of how many times either endpoint received the action.
theorem parity (link left right : Bool) :
    ((link != left) != right) = link ↔ left = right := by
  cases link <;> cases left <;> cases right <;> decide

def d : List Edge := [(2,3),(6,3),(0,3),(1,3)]
def block := lap.take 2 ++ d ++ lap.drop 2
def allSteps := (List.replicate 6 block).flatten
theorem full : (allSteps.length == 168 && audit (0,1) seed allSteps 24 &&
    (List.range 8).all (fun i => block.any (fun e => e.1 == i) &&
      block.any (fun e => e.2 == i))) = true := by decide +kernel

def v3 := (lap.take 2).foldl change seed
def v7 := d.foldl change v3
def mask (x : Nat) := (List.range 8).foldl (fun n i =>
  if x.testBit i then n ^^^ ([102,121,193,130,34,211,167,108].getD i 0) else n) 0
def reading (xs : List Nat) := xs.map mask
theorem repeatActor : (v3 == [1,3,7,8,16,32,64,128] &&
    v7 == [1,3,7,77,16,32,64,128] && reading v3 == reading v7 &&
    mask 69 == 0 && d.all (fun e => e.2 != 2) &&
    block.getD 2 (9,9) == (2,3) && block.getD 6 (9,9) == (2,3) &&
    block.getD 3 (9,9) == (6,3) && block.getD 7 (9,9) == (3,6)) = true := by
  decide +kernel

-- Distinguish the two occurrences by their role in the specified run.
def snapshot (b : Bool) := if b then v7 else v3
def observe (b : Bool) := reading (snapshot b)
def nextEdge (b : Bool) := block.getD (if b then 7 else 3) (9,9)
theorem collisionAtReturn : ¬ (∃ f : {y // ∃ x, observe x = y} → Edge,
    ∀ x, f ⟨observe x,x,rfl⟩ = nextEdge x) := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro h
  exact (by decide +kernel : nextEdge true ≠ nextEdge false)
    (h true false (by decide +kernel))

theorem repairAtReturn {Y : Type} (r : Bool → Y) :
    (∃ f : {y // ∃ x, (observe x,r x) = y} → Edge,
      ∀ x, f ⟨(observe x,r x),x,rfl⟩ = nextEdge x) ↔ r true ≠ r false := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    have eq : observe true = observe false := by decide +kernel
    exact (by decide +kernel : nextEdge true ≠ nextEdge false)
      (h true false (Prod.ext eq e))
  · intro h x y e
    have eq := congrArg Prod.snd e
    change r x = r y at eq
    cases x <;> cases y <;> simp_all

def extra (b : Bool) := ((snapshot b).getD 3 0).testBit 0
theorem attained : ∃ f : {y // ∃ x, extra x = y} → Edge,
    ∀ x, f ⟨extra x,x,rfl⟩ = nextEdge x := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x y
  cases x <;> cases y <;> decide +kernel

-- Arithmetic on graph rows for the 28-step invariant test.
def rows : List Nat := [102,121,193,130,34,211,167,108]
def advance (g : List Nat) (e : Edge) :=
  let m := (g.getD e.1 0) ^^^ (1 <<< e.2)
  (List.range 8).map fun i => g.getD i 0 ^^^ (if i == e.2 then m else 0) ^^^
    (if m.testBit i then 1 <<< e.2 else 0)
def walks (g : List Nat) :=
  let deg := g.map fun r => ((List.range 8).filter r.testBit).length
  ((List.range 8).map fun i => (deg.getD i 0) *
    (((List.range 8).filter (g.getD i 0).testBit).map fun j => deg.getD j 0).sum).sum
def auditWalks : List Nat → List Edge → Bool
  | g, [] => g == rows
  | g, e::w =>
    let h := advance g e
    walks g != walks h && auditWalks h w
theorem allDifferent : auditWalks rows block = true := by decide +kernel

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms row
#print axioms flip
#print axioms parity
#print axioms full
#print axioms repeatActor
#print axioms collisionAtReturn
#print axioms repairAtReturn
#print axioms attained
#print axioms allDifferent
end IdentityStudy
