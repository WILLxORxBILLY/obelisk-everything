import Obelisk
import Kernel.Step
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.BinarySign.compiled_action
#print axioms ObeliskCore.Cell4.mul_comm
namespace OldVsNew
-- Cases copied from the December 8 source, projected to its reply and update function.
inductive BabblePort | p0 | p1 deriving DecidableEq
inductive HiddenMode | rest | primed0 | primed1 deriving DecidableEq

def pulse (m : HiddenMode) (p : BabblePort) : Int × HiddenMode :=
    match m, p with
    | .rest,    .p0 => (0,  .primed0)
    | .rest,    .p1 => (0,  .primed1)
    | .primed0, .p0 => (0,  .primed0)
    | .primed0, .p1 => (1,  .rest)
    | .primed1, .p0 => (-1, .rest)
    | .primed1, .p1 => (0,  .primed1)
def replies (m : HiddenMode) := ((pulse m .p0).1, (pulse m .p1).1)
theorem minimum {Y : Type} (keep : HiddenMode → Y) :
    (∃ decode : {y // ∃ s, keep s = y} → Int × Int,
      ∀ s, decode ⟨keep s, s, rfl⟩ = replies s) ↔
       ∀ s t, keep s = keep t → s = t := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h s t e
    have r := h s t e
    cases s <;> cases t <;> first | rfl | exact absurd r (by decide)
  · intro h s t e
    exact congrArg replies (h s t e)

def press (m : HiddenMode) := (pulse m .p0).2
def inspect₁ (m : HiddenMode) := (pulse m .p1).1
def four {S : Type} (f : S → S) (s : S) := f (f (f (f s)))
theorem old_difference :
    inspect₁ .rest ≠ inspect₁ (four press .rest) := by decide

open Obelisk.BinarySign
variable {n : Nat}
def move (l r w : Word n) := (l.mul w).mul r
theorem mask_cancel (a b c : Mask n) :
    xor (xor a (xor (xor a b) c)) c = b := by
  funext i
  simp only [Obelisk.BinarySign.xor]
  cases a i <;> cases b i <;> cases c i <;> rfl
theorem twice (l r w : Word n) :
    move l r (move l r w) =
    (⟨w.x,w.z, w.p + (move l r (move l r ⟨w.x,w.z,0⟩)).p⟩ : Word n) := by
  simp only [move, Word.mul, mask_cancel]
  congr 1
  apply Fin.ext
  simp only [Fin.val_add]
  omega
theorem evenPhase : ∀ (l r : Fin 4) (a b c d : Bool),
    let t := l + (l + 0 + phase a + r + phase b) + phase c + r + phase d
    t + t = 0 := by decide +kernel
theorem evenStep (l r : Word n) (x z : Mask n) :
    let p := (move l r (move l r ⟨x,z,0⟩)).p
    p + p = 0 := by
  simp only [move, Word.mul]
  exact evenPhase _ _ _ _ _ _
theorem cancelPhase : ∀ p t : Fin 4, t+t = 0 → p+t+t = p := by decide +kernel
theorem returns (l r w : Word n) : four (move l r) w = w := by
  unfold four
  rw [twice l r w, twice]
  rw [cancelPhase w.p _ (evenStep l r w.x w.z)]
theorem cannot_replay (l r w : Word n) (reply₁ : Word n → Int)
    (first : reply₁ w = inspect₁ .rest) :
    reply₁ (four (move l r) w) ≠ inspect₁ (four press .rest) := by
  rw [returns, first]
  exact old_difference
theorem cell_forgets_order (a b : ObeliskCore.Cell4) (decode : ObeliskCore.Cell4 → Int) :
    ¬ (decode (a.mul b) = 1 ∧ decode (b.mul a) = -1) := by
  rw [ObeliskCore.Cell4.mul_comm a b]
  omega
#print axioms minimum
#print axioms old_difference
#print axioms mask_cancel
#print axioms twice
#print axioms evenPhase
#print axioms evenStep
#print axioms cancelPhase
#print axioms returns
#print axioms cannot_replay
#print axioms cell_forgets_order
end OldVsNew
