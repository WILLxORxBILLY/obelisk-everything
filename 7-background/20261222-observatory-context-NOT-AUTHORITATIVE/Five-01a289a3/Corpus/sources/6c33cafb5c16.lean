import Obelisk
import Controller

namespace Succession
open ReturnClock AutonomousReturn
set_option maxHeartbeats 60000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096

def panel (i : Scene) : List Bool :=
  let r := edgeBit (atSite i)
  [r 0 2, r 0 5, r 2 5, r 2 6, r 2 11, r 5 13, r 6 11]
abbrev Sensor := Fin 7
def omitOne (j : Sensor) (i : Scene) := (panel i).set j.val false
def missing (j : Sensor) (i : Scene) := (panel i)[j.val]?.getD false
def aSide (j : Sensor) := ([2,20,2,16,0,9,0] : List Scene)[j.val]?.getD 0
def bSide (j : Sensor) := ([13,21,15,20,3,22,26] : List Scene)[j.val]?.getD 0

/-- The witnesses exclude every choice of representative, including either
implementation of the three transitions that have two names. -/
theorem essential (j : Sensor) (select : Scene → Port) (valid : ∀ i, select i ∈ allowed i) :
    ¬ Recover (omitOne j) select ∧
    Recover (fun i => (omitOne j i, missing j i)) allowed ∧
    ∀ {Y : Type} (k : Scene → Y), Recover (fun i => (omitOne j i,k i)) select →
      k (aSide j) ≠ k (bSide j) := by
  have collision : ∀ n, omitOne n (aSide n) = omitOne n (bSide n) ∧
      (∀ a, a ∈ allowed (aSide n) → a ∉ allowed (bSide n)) := by decide +kernel
  have e := (collision j).1
  have ne : select (aSide j) ≠ select (bSide j) := by
    intro same
    apply (collision j).2 _ (valid (aSide j))
    rw [same]
    exact valid _
  refine ⟨fun h => ne ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ e),?_,?_⟩
  · have whole : Recover panel allowed := by
      apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
      decide +kernel
    have restore : ∀ n i, (omitOne n i).set n.val (missing n i) = panel i := by decide +kernel
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro i k eq
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mp whole
    rw [← restore j i,← restore j k]
    exact congrArg (fun p : List Bool × Bool => p.1.set j.val p.2) eq
  · intro Y k h he
    exact ne ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ (Prod.ext e he))

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms essential
end Succession
