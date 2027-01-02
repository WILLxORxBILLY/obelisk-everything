import Carry

/-!
One sort, one primitive ternary operation. The definitions before Law
are abbreviations for finite expressions in the operation and equality.
They impose no laws on their own.
-/
namespace Obelisk.One
variable {P : Type}
abbrev Op (P : Type) := P → P → P → P
noncomputable section
open Classical

/-- Coincident anchors mean no test. The diagonal of the raw table is unused. -/
def s (H : Op P) (a b : P) : P → P := if a = b then id else H a b

/-- Both input orders are tested. -/
def atPair (H : Op P) (a b : P) (f : P → P) : Prop :=
  f = s H a b ∨ f = s H b a

/-- A position obtained by answering once at a pair exchanged by f.
The reference b is always available. The common anchor a is excluded. -/
def sample (H : Op P) (a b : P) (f g : P → P) (p : P) : Prop :=
  p = b ∨ (p ≠ a ∧ ∃ t, t ≠ a ∧ t ≠ b ∧ s H t (f t) (g b) = p)

/-- These are the same two evaluations in opposite orders. -/
def pull (H : Op P) (a b p z : P) : P :=
  if p = b then z else s H a b (s H a (s H b p a) z)
def push (H : Op P) (a b p z : P) : P :=
  if p = b then z else s H a (s H b p a) (s H a b z)

/-- One biconditional. The function variables f and g merely abbreviate either
input order at a pair, so they can be expanded by finite substitution. -/
def Law (H : Op P) : Prop :=
  ∀ a b c, a ≠ b → a ≠ c → ∀ f g, atPair H a b f → atPair H a c g →
    ∀ p q, sample H a b f g p → sample H a b f g q → ∀ x y z,
    f (s H x y (g (pull H a b p z))) = s H (f x) (f y) (push H a b q z)
      ↔ b = c ∨ z = a

variable {H : Op P}
@[simp] theorem diag (H : Op P) (x : P) : s H x x = id := by simp [s]

namespace Law
variable (h : Law H)
include h

theorem unshifted {a b c : P} (ab : a ≠ b) (ac : a ≠ c) {f g : P → P}
    (hf : atPair H a b f) (hg : atPair H a c g) (x y z : P) :
    f (s H x y (g z)) = s H (f x) (f y) z ↔ b = c ∨ z = a := by
  simpa only [pull,push,ite_true] using
    h a b c ab ac f g hf hg b b (.inl rfl) (.inl rfl) x y z

theorem contact {a b c : P} (ab : a ≠ b) (ac : a ≠ c) {f g : P → P}
    (hf : atPair H a b f) (hg : atPair H a c g) (z : P) :
    f (g z) = z ↔ b = c ∨ z = a := by
  simpa using h.unshifted ab ac hf hg a a z

theorem twice (a b z : P) : s H a b (s H a b z) = z := by
  by_cases e : a = b
  · simp [e]
  exact (h.contact e e (.inl rfl) (.inl rfl) z).mpr (.inl rfl)

theorem sym (a b z : P) : s H a b z = s H b a z := by
  by_cases e : a = b
  · rw [e]
  have k := (h.contact e e (.inl rfl) (.inr rfl) z).mpr (.inl rfl)
  have t := congrArg (s H a b) k
  rw [h.twice] at t
  exact t.symm

theorem carry (a b x y z : P) :
    s H a b (s H x y z) = s H (s H a b x) (s H a b y) (s H a b z) := by
  by_cases e : a = b
  · simp [e]
  have k := (h.unshifted e e (.inl rfl) (.inl rfl) x y (s H a b z)).mpr (.inl rfl)
  rwa [h.twice] at k

/-- The remaining results apply as soon as there is a triple to test. -/
theorem anchor (many : ∀ a b : P, a ≠ b → ∃ c, a ≠ c ∧ b ≠ c)
    (a b : P) (ab : a ≠ b) : s H a b a = a := by
  obtain ⟨c,ac,bc⟩ := many a b ab
  have k := (h.contact ab ac (.inl rfl) (.inl rfl) a).mpr (.inr rfl)
  have t := congrArg (s H a b) k
  rw [h.twice] at t
  apply ((h.contact ab ac (.inl rfl) (.inl rfl) (s H a b a)).mp ?_).resolve_left bc
  rw [← t,h.twice,t]

theorem fixed (many : ∀ a b : P, a ≠ b → ∃ c, a ≠ c ∧ b ≠ c)
    (a b : P) (ab : a ≠ b) (z : P) : s H a b z = z ↔ z = a ∨ z = b := by
  constructor
  · intro k
    by_cases az : a = z
    · exact .inl az.symm
    have fix : s H a z z = z := (h.sym _ _ _).trans (h.anchor many _ _ (Ne.symm az))
    have r := (h.contact ab az (.inl rfl) (.inl rfl) z).mp (by rw [fix,k])
    exact .inr (r.resolve_right (Ne.symm az)).symm
  · rintro (rfl|rfl)
    · exact h.anchor many _ _ ab
    · exact (h.sym _ _ _).trans (h.anchor many _ _ ab.symm)

def exchange (h : Law H) (many : ∀ a b : P, a ≠ b → ∃ c, a ≠ c ∧ b ≠ c) :
    Universal.Exchange P where
  s := s H
  sym := h.sym
  twice := h.twice
  fixed := h.fixed many
  carry := h.carry

end Law
end
end Obelisk.One
#print axioms Obelisk.One.Law.exchange
#print axioms Obelisk.One.Law.carry
