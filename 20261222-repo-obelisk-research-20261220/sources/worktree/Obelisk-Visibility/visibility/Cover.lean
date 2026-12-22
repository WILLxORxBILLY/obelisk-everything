import Switch
set_option autoImplicit false
open Recursive Recursive.Term Presence Four TwoWorlds
namespace Visibility.Switch

def cap (z : Bool) : Term Idx :=
  if z then diff (atom 4) (diff (atom 14) (atom 51))
  else diff (atom 3) (diff (atom 4) (atom 38))

def added (p : Bool) : Bool ⊕ Corner → Term Idx
  | .inl z => cap z
  | .inr w => recipe p w

def larger (p : Bool) := extend D (added p)

set_option maxRecDepth 4096
set_option maxHeartbeats 2000000

theorem dominates : ∀ p x y i, bit p (x,y) i = true →
    atBit (cap (xor (xor x y) p)) i = true := by decide +kernel

theorem noCap (z : Bool) : ¬ Same D f (cap z) := by
  intro h
  cases z with
  | false =>
    have e := h 12
    exact (show atBit f 12 ≠ atBit (cap false) 12 by decide +kernel) e
  | true =>
    have e := h 2
    exact (show atBit f 2 ≠ atBit (cap true) 2 by decide +kernel) e

theorem different : present (larger false) (old f) ∧
    ¬ present (larger true) (old f) := by
  have h := oppositeMembership
  unfold larger
  unfold world at h
  rw [exactPresence,exactPresence] at h ⊢
  constructor
  · rcases h.1 with e|⟨w,hw⟩
    · exact .inl e
    · exact .inr ⟨.inr w, hw⟩
  · rintro (e|⟨z|w,hw⟩)
    · exact missing e
    · exact noCap z hw
    · exact h.2 (.inr ⟨w,hw⟩)

def common (p : Bool) (required : Idx → Prop) :=
  ∃ row, ∀ i, required i → larger p row (.inl i) = true

theorem transfer (p q : Bool) (required : Idx → Prop) :
    common p required → common q required := by
  rintro ⟨i|(z|⟨x,y⟩),h⟩
  · exact ⟨.inl i,h⟩
  · exact ⟨.inr (.inl z),h⟩
  · exact ⟨.inr (.inl (xor (xor x y) p)),
      fun i hi => dominates p x y i (h i hi)⟩

theorem allPositive (required : Idx → Prop) :
    common false required ↔ common true required :=
  ⟨transfer false true required, transfer true false required⟩

end Visibility.Switch
#print axioms Visibility.Switch.dominates
#print axioms Visibility.Switch.different
#print axioms Visibility.Switch.allPositive
