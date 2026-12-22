import Obelisk.Recovery
import Reconstruction
import Cross
import OrderTrace
namespace Undo
open Reconstruction
open Cross (Rec)
variable {V : Type} [DecidableEq V] {G : Graph V}

theorem actor (r : Rel V) (diag : ∀ i, r i i = false) (e : Move G) :
    turn r e e.src = r e.src := by
  funext j
  by_cases h : e.src = j
  · subst j; simp [turn,diag]
  · simp [turn,h,distinct e,diag]

theorem blind {Y Z : Type} (e : Move G) (p : (V → Bool) → Y) (z : Bool → Z) :
    Rec (fun w => (p (if w then turn G.edge e e.src else G.edge e.src),z w)) id ↔
    z true ≠ z false := by
  rw [OrderTrace.test]
  simp [actor _ G.loop e]

theorem restored {X Y Z : Type} (state : Bool → X) (eq : state true = state false)
    (p : X → Y) (z : Bool → Z) :
    Rec (fun w => (p (state w), z w)) id ↔ z true ≠ z false := by
  rw [OrderTrace.test]
  simp [eq]

abbrev N := Fin 4
abbrev T := Rel N
def K : Graph N where
  edge i j := decide (i ≠ j)
  symm := by decide +kernel
  loop := by decide +kernel
abbrev M := Move K
def ab : M := ⟨0,1,rfl⟩
def bc : M := ⟨1,2,rfl⟩
def cd : M := ⟨2,3,rfl⟩
def ca : M := ⟨2,0,rfl⟩
def ac : M := ⟨0,2,rfl⟩
def ba : M := ⟨1,0,rfl⟩
def dc : M := ⟨3,2,rfl⟩
def ad : M := ⟨0,3,rfl⟩
def da : M := ⟨3,0,rfl⟩
def seed : T := fun i j => decide ((i=0 ∧ (j=1 ∨ j=2)) ∨
  (j=0 ∧ (i=1 ∨ i=2)) ∨ (i=1 ∧ j=3) ∨ (j=1 ∧ i=3))
def go : T → List M → T
  | r, [] => r
  | r, e::es => go (turn r e) es
def enabled : T → List M → Bool
  | _, [] => true
  | r, e::es => r e.src e.dst && enabled (turn r e) es
def core (r : T) := (r 0 1,r 0 2,r 1 2)
def signal (r : T) := r 0 1 && r 0 2 && r 0 3
def prefix4 := [ab,bc,cd,bc]
def prefix5 := prefix4 ++ [ab]
def real := prefix5 ++ [ca]
def alt := [ac,ba,bc,dc,ad,da]
def run := go seed

theorem restoreCore : enabled seed real = true ∧
    core (run [ab]) ≠ core seed ∧ core (run prefix4) = core (run [ab]) ∧
    core (run prefix5) = core seed ∧ core (run real) = core seed ∧
    signal (run prefix4) = false ∧ signal (run prefix5) = false ∧
    signal (run real) = true := by decide +kernel

theorem readback : Rec (fun w : Bool => signal (run (if w then real else prefix4 ++ [ca]))) id ∧
    enabled seed (prefix4 ++ [ca]) = true ∧
    ¬ Rec (fun w : Bool => run (if w then prefix5 else prefix4) 0) id := by
  rw [OrderTrace.test,OrderTrace.test]
  refine ⟨by decide +kernel,by decide +kernel,?_⟩
  apply not_not_intro
  funext i
  revert i
  decide +kernel

abbrev Mask := Bool × Bool × Bool × Bool × Bool × Bool
def useIf (b : Bool) (e : M) : List M := if b then [e] else []
def selected (m : Mask) := match m with
  | (a,b,c,d,e,f) => useIf a ab ++ useIf b bc ++ useIf c cd ++ useIf d bc ++ useIf e ab ++ useIf f ca
def allSix : Mask := (true,true,true,true,true,true)
set_option maxHeartbeats 3000000
theorem omissions : ∀ m, enabled seed (selected m) = true →
    (signal (run (selected m)) = true ↔ m = allSix) := by
  simp only [Prod.forall]; decide +kernel

def Allowed := {m : Mask // enabled seed (selected m) = true}
theorem receipt : Rec (fun m : Allowed => signal (run (selected m.val)))
    (fun m => m.val = allSix) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro i j h
  apply propext
  rw [← omissions _ i.property,← omissions _ j.property,h]

def world (w : Bool) := run (if w then real else alt)
theorem alternative : enabled seed alt = true ∧
    (alt.map (fun e => (e.src,e.dst))).contains (0,1) = false ∧
    world true = world false := by
  refine ⟨by decide +kernel,by decide +kernel,?_⟩
  funext i j
  revert i j
  decide +kernel

theorem exact {Y Z : Type} (p : T → Y) (z : Bool → Z) :
    Rec (fun w => (p (world w),z w)) id ↔ z true ≠ z false :=
  restored _ alternative.2.2 p z

theorem invisiblePair (e : Move G) :
    Fires G.edge e ∧ Fires (turn G.edge e) e ∧ turn (turn G.edge e) e = G.edge :=
  ⟨e.ok,(OrderTrace.survives _ G.loop e).mpr e.ok,OrderTrace.reverseTurn _ G.loop e⟩

theorem pairRepair {Y Z : Type} (e : Move G) (p : Rel V → Y) (z : Bool → Z) :
    Rec (fun w => (p (if w then turn (turn G.edge e) e else G.edge),z w)) id ↔
      z true ≠ z false := by
  rw [OrderTrace.test]
  simp [(invisiblePair e).2.2]

theorem back (r : Rel V) (diag : ∀ i, r i i = false) (e : Move G) (a : V)
    (other : a ≠ e.dst) :
    turn r e a ≠ r a ↔ r e.src a = true := by
  constructor
  · intro h
    cases k : r e.src a
    · apply False.elim
      apply h
      funext j
      by_cases t : a = j
      · subst j; simp [turn,diag]
      · simp [turn,t,other,k]
    · rfl
  · intro yes eq
    have h := congrFun eq e.dst
    simp [turn,other,yes] at h

def eachChanges : T → List M → Bool
  | _, [] => true
  | r,e::es => ([0,1,2,3] : List N).any (fun i =>
      (r e.dst i != turn r e e.dst i)) && eachChanges (turn r e) es
theorem nontrivial : eachChanges seed real = true ∧ eachChanges seed alt = true ∧
    enabled (run real) real.reverse = true ∧ go (run real) real.reverse = seed := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  funext i j
  revert i j
  decide +kernel
#print axioms actor
#print axioms blind
#print axioms restored
#print axioms restoreCore
#print axioms readback
#print axioms omissions
#print axioms receipt
#print axioms alternative
#print axioms exact
#print axioms invisiblePair
#print axioms pairRepair
#print axioms back
#print axioms nontrivial
end Undo
