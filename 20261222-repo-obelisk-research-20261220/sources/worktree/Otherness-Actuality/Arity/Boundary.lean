import Loops
import Obelisk.Recovery
set_option autoImplicit false
namespace Otherness.Boundary
open Otherness.Loops
def word (b : Bool) : List X := if b then seven else []
def unary (b : Bool) := run (word b)
def whole (b : Bool) := ((record (word b)).1, unary b)
theorem same : whole false = whole true := by
  change ((record []).1,run []) = ((record seven).1,run seven)
  have h : run seven = run [] := funext sevenId
  rw [scores.1,scores.2.1,h]

def step (q p : X) := if B p q then add p q else p
def act (q : X) (z : X × X) :=
  if B (add z.1 z.2) q then (step q z.1,step q z.2) else z
def pair (b : Bool) := (word b).foldl (fun z q => act q z) (D,F)
def mark : X := (false,false,false,false,false,true)
def extra (b : Bool) := B (pair b).1 mark
set_option synthInstance.maxSize 1024
set_option maxRecDepth 32000
set_option maxHeartbeats 4000000
theorem pairOutput : pair false = (D,F) ∧ pair true = (add D G,add F G) := by
  decide +kernel
theorem separated : ∀ b, extra b = b := by decide +kernel

attribute [irreducible] unary pair word
abbrev Exact {Y : Type} (r : Bool → Y) :=
  ∃ d : {y // ∃ b, r b = y} → Bool, ∀ b, d ⟨r b,b,rfl⟩ = b

theorem everyArityFails :
    ¬ Exact (fun b => ((whole b),fun (n : Nat) (x : Fin n → X) (i : Fin n) => unary b (x i))) := by
  rw [Exact,Obelisk.recovery_iff_constant_on_fibres]
  intro k
  have eq : unary false = unary true := congrArg Prod.snd same
  apply Bool.false_ne_true
  apply k false true
  refine Prod.ext same ?_
  change (fun (n : Nat) (x : Fin n → X) (i : Fin n) => unary false (x i)) =
    (fun (n : Nat) (x : Fin n → X) (i : Fin n) => unary true (x i))
  rw [eq]

theorem noFactor :
    ¬ ∃ d : {y // ∃ b, whole b = y} → X × X, ∀ b, d ⟨whole b,b,rfl⟩ = pair b := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro k
  have e : extra false = extra true := congrArg (fun z : X × X => B z.1 mark) (k false true same)
  rw [separated,separated] at e
  contradiction

theorem minimumRepair {Y : Type} (e : Bool → Y) :
    Exact (fun b => (whole b,e b)) ↔ e false ≠ e true := by
  rw [Exact,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h k => Bool.false_ne_true (h false true (Prod.ext same k))
  · intro ne x y h
    have eq := congrArg Prod.snd h
    change e x = e y at eq
    cases x <;> cases y <;> first | rfl | exact (ne eq).elim | exact (ne eq.symm).elim

theorem bitSuffices : Exact (fun b => (whole b,extra b)) := by
  rw [Exact,Obelisk.recovery_iff_constant_on_fibres]
  intro x y h
  have e := congrArg Prod.snd h
  change extra x = extra y at e
  rwa [separated,separated] at e

theorem invariantFails {Y : Type} (observe : X × X → Y)
    (inv : ∀ q x y, observe (step q x,step q y) = observe (x,y)) :
    ¬ Exact (fun b => (whole b,observe (pair b))) := by
  have stable (w : List X) (z : X × X) :
      observe (w.foldl (fun p q => act q p) z) = observe z := by
    induction w generalizing z with
    | nil => rfl
    | cons q w ih =>
      rw [List.foldl_cons,ih]
      unfold act
      split
      · exact inv _ _ _
      · rfl
  rw [Exact,Obelisk.recovery_iff_constant_on_fibres]
  intro k
  have p (b : Bool) : observe (pair b) = observe (D,F) := by
    unfold pair
    exact stable _ _
  exact Bool.false_ne_true (k false true (Prod.ext same ((p false).trans (p true).symm)))

theorem tableLaw (f : Bool → Bool → Bool)
    (diag : ∀ a, f a a = a)
    (blocks : ∀ a b s, f (a ^^ b) s = (f a s ^^ f b s)) :
    f = (fun a _ => a) ∨ f = (fun a s => a && s) := by
  have z : f false true = false := by
    have h := blocks true true true
    rw [diag] at h
    exact h
  have u := diag false
  have v := diag true
  cases e : f true false
  · right; funext a s; cases a <;> cases s <;> first | exact z | exact u | exact v | exact e
  · left; funext a s; cases a <;> cases s <;> first | exact z | exact u | exact v | exact e
end Otherness.Boundary
