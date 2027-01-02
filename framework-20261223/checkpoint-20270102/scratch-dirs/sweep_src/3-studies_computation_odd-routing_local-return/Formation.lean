import Obelisk
import Ring
namespace LocalReturn
open Future
open Separate (Law)
open Obelisk.Readings.MixedWrites.Persistent (V F xor)
open ObeliskV6.Bridges.ExchangeSelectors.Return (X Reads)
open ObeliskV6.Bridges.LiveRelay
#check Autonomous.vis
#check Autonomous.four
#check Obelisk.recovery_iff_constant_on_fibres
#check Future.universal
#check Future.Ring.cut

variable {I : Type} {side : I → Bool} {p : Plan side} {k : Law}
def On (s : Board I) (d : I) := (s d).1 ≠ 0
def Clean (p : Plan side) (s : Board I) := ∀ d, On s d → Settled p d
def Ready (p : Plan side) (s : Board I) (d : I) :=
  ∀ i j, p.src d = some (i,j) → On s i ∧ On s j
def Start (p : Plan side) (s : Board I) := ∀ d, On s d ↔ p.src d = none
def restrictPlan (p : Plan side) (b : I → Bool) : Plan side where
  src d := if b d then p.src d else none
  legal := by
    intro d i j e
    split at e
    · exact p.legal d i j e
    · contradiction

-- Arbitrary subsets may read at once. No reads of the destination are required.
inductive Trace (k : Law) (p : Plan side) (s : Board I) : Board I → Prop where
 | start : Trace k p s s
 | more {t} (h : Trace k p s t) (b : I → Bool) :
    Trace k p s (snap k (restrictPlan p b) t)

theorem initial {s : Board I} (h : Start p s) : Clean p s :=
  fun i a => Settled.root i ((h i).mp a)

theorem active {s : Board I} {i j : I} : cmd s i j ≠ 0 ↔ On s i ∧ On s j :=
  (by decide : ∀ x y : V, F x y ≠ 0 ↔ x ≠ 0 ∧ y ≠ 0) _ _

theorem inherits {s : Board I} (h : Clean p s) {d : I} (r : Ready p s d) : Settled p d := by
  cases e : p.src d with
  | none => exact .root d e
  | some z =>
    obtain ⟨i,j⟩ := z
    exact .via d i j e (h i (r i j e).1) (h j (r i j e).2)

theorem preserved {s t : Board I} (init : Clean p s) (tr : Trace k p s t) : Clean p t := by
  induction tr with
  | start => exact init
  | @more u _ b ih =>
    intro d a
    by_cases live : On u d
    · exact ih d live
    apply inherits ih
    intro i j e
    apply active.mp
    intro zero
    have old : (u d).1 = 0 := Classical.byContradiction live
    cases eq : b d <;> simp [On,snap,restrictPlan,eq,e,k.showAdd,zero,old,
      (by decide : xor 0 0 = 0)] at a

-- This property concerns the actual list of productive wires, evaluated
-- as a fixed plan even on counterfactual payloads.
def Admitted (p : Plan side) (s : Board I) (b : I → Bool) :=
  ∀ d, b d → Ready p s d

theorem hereditary (b : I → Bool) {d : I} (h : Settled p d) :
    Settled (restrictPlan p b) d := by
  induction h with
  | root d e => exact .root d (by simp [restrictPlan,e])
  | via d i j e _ _ a c =>
    cases f : b d with
    | false => exact .root d (by simp [restrictPlan,f])
    | true => exact .via d i j (by simp [restrictPlan,e,f]) a c

theorem safe {s t : Board I} {b : I → Bool}
    (init : Clean p s) (tr : Trace k p s t) (ok : Admitted p t b) :
    Acyclic (restrictPlan p b) := by
  intro d
  cases f : b d with
  | false => exact .root d (by simp [restrictPlan,f])
  | true => exact hereditary b (inherits (preserved init tr) (ok d f))

variable [DecidableEq I]
theorem everyBatch (small : Small I) {s t : Board I} {b : I → Bool}
    (init : Clean p s) (tr : Trace k p s t) (ok : Admitted p t b) (law : Law) :
    ∃ w, ∀ x, exec law (restrictPlan p b) w (snap law (restrictPlan p b) x) = x :=
  uniform law small (safe init tr ok)
