import Obelisk
import Obelisk.Readings.PortRecovery
open Obelisk.Readings.PortRecovery
namespace Concordance

theorem paired (q : V) (hq : q ≠ 0) (a b s t : Bool) :
    (∃ u : Bool, square q (a,s) (a,u) ∧ square q (b,u) (b,t)) ↔
      t = (s ^^ (a ^^ b)) := by
  have hn : (q != 0) = true := by exact bne_iff_ne.mpr hq
  simp only [square_law, shear, hn, Bool.and_true, Prod.mk.injEq, true_and]
  cases a <;> cases b <;> cases s <;> cases t <;> decide

def tick (p : Bool × Bool) := (!p.1, p.2 ^^ p.1)

theorem half (c s : Bool) : tick (tick (c,s)) = (c,!s) := by
  cases c <;> cases s <;> decide

theorem full (c s : Bool) : tick (tick (tick (tick (c,s)))) = (c,s) := by
  rw [half, half, Bool.not_not]

-- The same visible record at two visits. 'a' and 'b' are the increments between them.
def readVisit (s a b j : Bool) := if j then ((s ^^ a) ^^ b) else s

theorem distinguish (s a b : Bool) :
    (∃ d : {v // ∃ j, readVisit s a b j = v} → Bool,
        ∀ j, d ⟨readVisit s a b j, j, rfl⟩ = j) ↔ a ≠ b := by
  rw [Obelisk.recovery_iff_constant_on_fibres (readVisit s a b) (fun j => j)]
  cases s <;> cases a <;> cases b <;> decide

-- The two orientations of each mixed pair are linked by crossing and changing the even label.
def good (w : Bool → Bool → Bool → Bool) : Prop :=
  ∀ y e, w y e false ≠ w y (!e) true

theorem all_tables (w : Bool → Bool → Bool → Bool) :
    good w ↔ ∃ f : Bool → Bool → Bool,
      ∀ y e d, w y e d = (if d then !(f y (!e)) else f y e) := by
  constructor
  · intro h
    refine ⟨fun y e => w y e false, ?_⟩
    intro y e d
    cases d
    · rfl
    · have z := h y (!e)
      rw [Bool.not_not] at z
      change w y e true = !(w y (!e) false)
      revert z
      cases w y e true <;> cases w y (!e) false <;> decide
  · rintro ⟨f, hf⟩ y e
    rw [hf, hf, Bool.not_not]
    change f y e ≠ !(f y e)
    cases f y e <;> decide

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.Readings.PortRecovery.square_law
#print axioms paired
#print axioms half
#print axioms full
#print axioms distinguish
#print axioms all_tables
-- a,b are low bits of x-y,y-z. K,L add 2b,2a in the respective coordinates.
-- Simultaneous negation toggles the high bits by (a,b).
def sameClass (a b u v : Bool) : Prop :=
    (u = false ∧ v = false) ∨ (u = a ∧ v = b)

theorem jointFix : ∀ a b : Bool, ((a && b) = true ↔
    sameClass a b b a ∧ ¬ sameClass a b b false) := by
  unfold sameClass
  decide

def answers (a b : Bool) := (a && b, a && (a ^^ b), (a ^^ b) && b)

theorem futureLink : ∀ a b c d : Bool,
    answers a b = answers c d ↔ a = c ∧ b = d := by
  decide

#print axioms jointFix
#print axioms futureLink
theorem common_increment (s m c : Bool) :
    ((s ^^ c) ^^ (m ^^ c)) = (s ^^ m) := by
  cases s <;> cases m <;> cases c <;> decide

#print axioms common_increment
end Concordance
