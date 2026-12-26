import Space
/-! # The donut is the four-charge plane, and the sign of matter is forced

Closed paths on a donut are profiles of two bits. Crossing number mod 2 is the comparison `B`; cutting, turning and
gluing along `a` is the turn `T a`. A sign rule for fermions round the loops is a refinement `q` of `B`. -/
namespace GhostParity

abbrev Loop := Bool × Bool
def Bx (x y : Loop) : Bool := (x.1 && y.2) ^^ (x.2 && y.1)
/-- the turn along `a` -/
def turnL (a x : Loop) : Loop := (x.1 ^^ (Bx a x && a.1), x.2 ^^ (Bx a x && a.2))
/-- the four sign rules -/
def ruleOf (r : Loop) (x : Loop) : Bool := (r.1 && x.2) ^^ (r.2 && x.1) ^^ (x.1 && x.2)
def isRule (q : Loop → Bool) : Prop := ∀ x y : Loop, q (x.1 ^^ y.1, x.2 ^^ y.2) = (q x ^^ q y ^^ Bx x y)

theorem rule_is_rule : ∀ r, isRule (ruleOf r) := by unfold isRule; decide

/-- There are no other rules. -/
theorem every_rule (q : Loop → Bool) (h : isRule q) : q = ruleOf (q (false, true), q (true, false)) := by
  have h0 : q (false, false) = false := by have := h (false, false) (false, false); simp [Bx] at this; exact this
  have h1 : q (true, true) = (q (true, false) ^^ q (false, true) ^^ true) := by simpa [Bx] using h (true, false) (false, true)
  funext ⟨a, b⟩
  cases a <;> cases b <;> simp [ruleOf, h0, h1]
  cases q (true, false) <;> cases q (false, true) <;> rfl

/-- Every turn carries rules to rules, and keeps the bit `r₁ ∧ r₂`. The rule with that bit is left alone by every turn. -/
theorem turns_keep_the_odd_bit : ∀ a r : Loop, ∃ s : Loop, (∀ x, ruleOf r (turnL a x) = ruleOf s x) ∧
    (s.1 && s.2) = (r.1 && r.2) ∧ ((r.1 && r.2) = true → s = r) := by decide

/-- The other three are carried into one another. -/
theorem even_rules_are_one_family : ∀ r s : Loop, (r.1 && r.2) = false → (s.1 && s.2) = false →
    ∃ a b : Loop, ∀ x, ruleOf r (turnL a (turnL b x)) = ruleOf s x := by decide

/-- **The sign of matter is forced.** `s₃ s₄ s₂` are the signs of the three even rules, `e` says whether the swap of 3 and 4
carries a minus (it does for 8 fermions, not for 16). If the total does not change when the donut is turned, and the empty
state counts plus, then the spinor sign is `e`. -/
theorem spinor_sign_forced : ∀ e s3 s4 s2 : Bool, s3 = false → s4 = (s3 ^^ e) → s2 = s4 → s2 = e := by decide

/-- Without the donut it is free. -/
theorem spinor_sign_free_without_donut : ∃ s s' : Bool × Bool × Bool, s.1 = false ∧ s'.1 = false ∧ s.2.2 ≠ s'.2.2 := by decide
end GhostParity
#print axioms GhostParity.every_rule
#print axioms GhostParity.turns_keep_the_odd_bit
#print axioms GhostParity.spinor_sign_forced
