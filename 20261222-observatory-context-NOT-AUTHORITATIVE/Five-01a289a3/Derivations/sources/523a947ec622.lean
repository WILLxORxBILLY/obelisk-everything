import NativeSupport

/-! A single additional choice of destination. The two constructions
exchange visible data on the indicated inputs and leave hidden data
in its original slots. No cost optimality claim for these words. -/
namespace Erasure
open Obelisk.Readings.MixedWrites.Persistent
open Op
set_option maxHeartbeats 14000000
set_option maxRecDepth 16000
abbrev Wire := Option Op
def applyWire (s : S) : Wire → S
  | some o => step s o
  | none => (s.1,s.2.1,s.2.2.1,push s.2.2.2 (F s.2.1.1 s.2.2.1.1))
def run (s : S) : List Wire → S
  | [] => s
  | o::w => run (applyWire s o) w

def exchange : List Wire :=
  [some rxd,some dxy,some rxd,some dry,none,some dry,none,
   some dxy,some xrd,some rxy,some dry,some xrd,some dry,some rxd]
def reverseBoth : List Wire :=
  [some dxy,some rxy,some dry,none,some dry,none,some dxy,some xrd,
   some dxy,some xry,some rxd,some xrd,some rxd,some xrd,some dry,some rxy]

def rotate (s : S) : S := (s.2.2.2,s.2.1,s.2.2.1,s.1)
theorem rotateTwice (s : S) : rotate (rotate s) = s := rfl

theorem oneMore (s : S) : applyWire s none = rotate (step (rotate s) xrd) := rfl

theorem cancel (w : List Wire) : faithful (fun s => run s w) := by
  induction w with
  | nil => exact fun _ _ e => e
  | cons o w ih =>
    intro s t h
    have q := ih (applyWire s o) (applyWire t o) h
    cases o with
    | some o => exact recoverState [o] s t q
    | none =>
      have e := congrArg rotate q
      exact congrArg rotate (recoverState [xrd] (rotate s) (rotate t) e)

theorem dirty (h : State) (s : S) (w : List Wire) :
    run (offset h s) w = offset h (run s w) := by
  have q (s : S) (o : Wire) : applyWire (offset h s) o = offset h (applyWire s o) := by
    cases o with
    | some o => exact commute h s o
    | none =>
      exact congrArg rotate (commute (h.2.2.2,h.2.1,h.2.2.1,h.1) (rotate s) xrd)
  induction w generalizing s with
  | nil => rfl
  | cons o w ih => rw [run,q,ih,run]

variable {a b : V}
theorem extendsNaturally (k : active a b) (s : S) (w : List Wire) :
    both a b (run s w) = run (both a b s) w := by
  have q (s : S) (o : Wire) : both a b (applyWire s o) = applyWire (both a b s) o := by
    cases o with
    | some o => exact reflected k s o
    | none => exact congrArg rotate (reflected k (rotate s) xrd)
  induction w generalizing s with
  | nil => rfl
  | cons o w ih => rw [run,ih,q,run]

theorem swapRecords (k : active a b) (i j : Bool) (h : State) :
    run (board a b i j h) exchange = board a b j i h := by
  have p : ∀ a b : V, a ≠ 0 → b ≠ 0 → a ≠ b → ∀ i j : Bool,
      run (board a b i j (0,0,0,0)) exchange = board a b j i (0,0,0,0) := by decide +kernel
  unfold board
  rw [biasPlain,dirty,biasPlain (orient a b j) _ h]
  exact congrArg (offset h) (p a b k.1 k.2.1 k.2.2 i j)

theorem invertRecords (k : active a b) (i j : Bool) (h : State) :
    run (board a b i j h) reverseBoth = board a b (!i) (!j) h := by
  have p : ∀ a b : V, a ≠ 0 → b ≠ 0 → a ≠ b → ∀ i j : Bool,
      run (board a b i j (0,0,0,0)) reverseBoth = board a b (!i) (!j) (0,0,0,0) :=
    by decide +kernel
  unfold board
  rw [biasPlain,dirty,biasPlain (orient a b (!i)) _ h]
  exact congrArg (offset h) (p a b k.1 k.2.1 k.2.2 i j)

def branch (w : List Wire) (v : Amp) : Amp := fun s => v (run s w)
theorem branchRule (k : active a b) (w : List Wire) (v : Amp) :
    project a b (branch w v) = branch w (project a b v) := by
  funext s
  simp only [project,branch,avg,extendsNaturally k]

theorem implement (k : active a b) (u : Bool × Bool) :
    avg (ray a b u) (branch reverseBoth (ray a b u)) = project a b (ray a b u) := by
  rw [projects k]
  apply congrArg (avg _)
  funext s
  have p (i : Bool) : run s reverseBoth = point a b u i ↔ s = point a b (change u) i := by
    have q : run (point a b (change u) i) reverseBoth = point a b u i := by
      simp only [point,change,invertRecords k,Bool.not_not]
    exact ⟨fun h => cancel reverseBoth _ _ (h.trans q.symm),fun h => h ▸ q⟩
  simp only [branch,ray,diff,atom,p]

theorem erased (k : active a b) (u : Bool × Bool) :
    project a b (ray a b u) = project a b (ray a b (u.2,u.1)) :=
  (sharp k _ _).mpr (by simp [parity,Bool.xor_comm])
end Erasure
#print axioms Erasure.rotateTwice
#print axioms Erasure.oneMore
#print axioms Erasure.cancel
#print axioms Erasure.dirty
#print axioms Erasure.extendsNaturally
#print axioms Erasure.swapRecords
#print axioms Erasure.invertRecords
#print axioms Erasure.branchRule
#print axioms Erasure.implement
#print axioms Erasure.erased
