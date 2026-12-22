import Obelisk.Recovery
import Fork
namespace Port
open Cross (Rec)
open Fork (Raw inside bridge join signs)
-- The pair identities remain. A true flag means its contact endpoint is retained.
def swap (x : Raw) (i j : Bool) : Raw :=
  (if i then x.2.1 else x.1, if i then x.1 else x.2.1,
   if j then x.2.2.2 else x.2.2.1, if j then x.2.2.1 else x.2.2.2)
def lost (l r : Bool) (x : Raw) :=
  ((!l) && (inside x).1) || ((!r) && (inside x).2)
def readout (l r : Bool) (x : Raw) :=
  (inside x, if lost l r x then none else some (bridge x))

set_option maxHeartbeats 4000000
theorem orbit : ∀ l r x y, readout l r x = readout l r y ↔
    ∃ i j : Bool, (l = true → i = false) ∧ (r = true → j = false) ∧
      join (swap x i j) = join y := by
  simp only [Prod.forall]; decide +kernel

theorem survival : ∀ l r x,
    readout l r x = readout l r (signs x false true) ↔ lost l r x = true := by
  simp only [Prod.forall]; decide +kernel

theorem full : ∀ l r, Rec (readout l r) bridge ↔ l = true ∧ r = true := by
  simp only [Rec,Obelisk.recovery_iff_constant_on_fibres]
  simp only [Prod.forall]; decide +kernel

theorem old : ∀ l r, Rec (readout l r) inside ∧ ¬Rec inside (readout l r) := by
  simp only [Rec,Obelisk.recovery_iff_constant_on_fibres]
  simp only [Prod.forall]; decide +kernel

-- One message is needed only on the collapsed fibres.
def bit (l r : Bool) (x : Raw) := lost l r x && bridge x
theorem enough : ∀ l r, Rec (fun x => (readout l r x,bit l r x)) join := by
  simp only [Rec,Obelisk.recovery_iff_constant_on_fibres]
  simp only [Prod.forall]; decide +kernel

theorem minimum {Z : Type} (l r : Bool) (z : Raw → Z)
    (h : Rec (fun x => (readout l r x,z x)) join) (x : Raw)
    (bad : lost l r x = true) : z x ≠ z (signs x false true) := by
  intro e
  have a := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h x (signs x false true)
    (Prod.ext ((survival l r x).mpr bad) e)
  have d : bridge x = !bridge x := (congrArg Prod.snd a).trans (Fork.frames x x).2.2.2
  cases k : bridge x <;> simp [k] at d

theorem later {Q Y : Type} (l r : Bool) (tests : Q → Raw → Y)
    (accessible : ∀ q, Rec (readout l r) (tests q)) (x : Raw)
    (bad : lost l r x = true) :
    (fun q => tests q x) = (fun q => tests q (signs x false true)) := by
  funext q
  exact (Obelisk.recovery_iff_constant_on_fibres _ _).mp (accessible q) _ _
    ((survival l r x).mpr bad)

#print axioms orbit
#print axioms survival
#print axioms full
#print axioms old
#print axioms enough
#print axioms minimum
#print axioms later
end Port

namespace Port
open Fork (Raw inside bridge join)
open Cross (Rec)
def positive (x : Raw) := (inside x).1 || (inside x).2
def erase (x : Raw) := readout false false x
theorem active : ∀ x, positive x = true → erase x = (inside x,none) := by
  simp only [Prod.forall]; decide +kernel
theorem neutral : ∀ x, positive x = false → erase x = (inside x,some (bridge x)) := by
  simp only [Prod.forall]; decide +kernel
#print axioms active
#print axioms neutral
end Port
