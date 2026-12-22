import Bridge
import Names

/-!
The exact closure boundary for the register model. Only the four original
trial inputs and a single joint event on two outputs are compared.
-/
namespace Obelisk.Duplication.Machine
open Obelisk.One Obelisk.Recursion
noncomputable section
variable {P : Type} {H : Op P} {A : P → Prop} {i o e : P}

/-- A single inequality probe cannot separate two pairs of distinct ports. -/
theorem bare {a b c d : P} (ab : a ≠ b) (cd : c ≠ d) (p : P) :
    (a ≠ p ∨ b ≠ p) ↔ (c ≠ p ∨ d ≠ p) := by
  have hit {x y : P} (xy : x ≠ y) : x ≠ p ∨ y ≠ p := by
    by_cases h : x = p
    · exact .inr (fun he => xy (h.trans he.symm))
    · exact .inl h
  exact iff_of_true (hit ab) (hit cd)

def Stable (H : Op P) (A : P → Prop) (i o e : P) : Prop :=
  ∀ f : Bus P → Bus P, Built H A f →
    let t := trial f i o e
    (t o ∨ t i) ↔ (t e ∨ t (s H i o e))

theorem stable_guard (st : Stable H A i o e) : Guard H A i o e := by
  intro f hf ho hi he
  exact ((st f hf).mpr (.inl he)).elim ho hi

theorem stable_iff (h : Axiom H) (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e) :
    Stable H A i o e ↔ ¬Copies H A i o e := by
  refine ⟨fun st => guard_blocks ie oe (stable_guard st),?_⟩
  intro no f hf
  have ed := (h.fourth i o e io ie oe).2.2.1.symm
  have all {a b : P} (ne : a ≠ b) :
      (trial f i o e a ∨ trial f i o e b) ↔ ∃ u, trial f i o e u := by
    constructor
    · rintro (hit|hit)
      · exact ⟨a,hit⟩
      · exact ⟨b,hit⟩
    · rintro ⟨u,hu⟩
      by_contra bad
      obtain ⟨x,y⟩ := not_or.mp bad
      exact no_leak h io ie oe no hf ne x y hu
  exact (all io.symm).trans (all ed).symm

/-- Extension of the four observed answers to an admissible signed-record
test is a bridge hypothesis. The primitive table has no such extension axiom. -/
def Extends (H : Op P) (A : P → Prop) (i o e : P) : Prop :=
  ∀ f : Bus P → Bus P, Built H A f →
    let t := trial f i o e
    ∃ z Q, Names.Valid z Q ∧ (Q Names.isMark ↔ t o) ∧ (Q Names.isntMark ↔ t i) ∧
      (Q Names.bothMark ↔ t e) ∧ (Q Names.neitherMark ↔ t (s H i o e))

theorem stable_of_extension (ext : Extends H A i o e) : Stable H A i o e := by
  intro f hf
  obtain ⟨z,Q,hq,a,b,c,d⟩ := ext f hf
  exact (or_congr a b).symm.trans ((Names.balance hq).trans (or_congr c d))

theorem named_half {K I : Type} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    [DecidableEq I] {H : Op (Option K)} {A : Option K → Prop}
    (h : Axiom H) (chart : s H = Line.S)
    (ext : Extends H A none (some 0) (some 1))
    {f : (I → Option K) → (I → Option K)} (hf : Built H A f)
    (source out : I) (init : Option K → I → Option K)
    (read : ∀ x, init x source = x)
    (other : ∀ j, j ≠ source → init (some 0) j = init none j)
    (ho : f (init (some 0)) out = some 1)
    (hi : f (init none) out = some (-1))
    (he : f (init (some 1)) out = none ∨ f (init (some 1)) out = some 0) :
    ∃ t : K, HalfAt 1 1 t :=
  force_half h chart (stable_guard (stable_of_extension ext)) hf source out init read other ho hi he

end
end Obelisk.Duplication.Machine
#print axioms Obelisk.Duplication.Machine.bare
#print axioms Obelisk.Duplication.Machine.stable_iff
#print axioms Obelisk.Duplication.Machine.stable_of_extension
#print axioms Obelisk.Duplication.Machine.named_half
