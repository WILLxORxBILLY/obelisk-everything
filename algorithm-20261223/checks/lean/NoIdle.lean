/-!
# The No Idle State Theorem, re-proved (Dec 26, mine). Lean 4.36.0 core only (no Mathlib, nothing from the collection).

The record calls it "No Idle State Theorem (`State Exists ↔ Active Calculation Across Two Distinct Ends`)";
its statement is `state_exists_iff_active_two_ends` in
`1-obl-language/20261222-repo-obelisk-obl-foundations/obl-direction-29580/UnifiedDots.lean` (line 350), with
`Traceless` (`ObeliskV6/Forms/Traceless.lean`, lines 44 to 70) and `Same` (`ObeliskV6/Forms/BinaryForm.lean`, line 316).
The definitions below restate those three; the proofs are mine. Part 1 is proved over any field.
-/
namespace ObeliskNoIdle

/-- A traceless 2×2 map [[a, b], [c, −a]]. -/
structure Traceless (α : Type) where
  a : α
  b : α
  c : α

variable {α : Type} [Lean.Grind.Field α]

def Traceless.sq (A : Traceless α) : α := A.a * A.a + A.b * A.c
def Traceless.app (A : Traceless α) (u w : α) : α × α := (A.a * u + A.b * w, A.c * u - A.a * w)
def Traceless.zero : Traceless α := ⟨0, 0, 0⟩
def Same (u v u' v' : α) : Prop := u * v' - v * u' = 0

/-- Part 1, over any field: two eigen-directions that are not the same force opposite eigenvalues, and sq = l₁². -/
theorem two_ends_opposite (A : Traceless α) (l₁ l₂ u w u' w' : α)
    (h1 : A.app u w = (l₁ * u, l₁ * w)) (h2 : A.app u' w' = (l₂ * u', l₂ * w'))
    (hd : ¬ Same u w u' w') : l₂ = -l₁ ∧ A.sq = l₁ * l₁ := by
  simp only [Traceless.app, Prod.mk.injEq] at h1 h2
  simp only [Same] at hd
  obtain ⟨e1, e2⟩ := h1
  obtain ⟨e3, e4⟩ := h2
  have key : (l₁ + l₂) * (u * w' - w * u') = 0 := by grind
  have hl : l₂ = -l₁ := by
    have : l₁ + l₂ = 0 := by
      apply Classical.byContradiction; intro hne
      exact hd (by grind)
    grind
  refine ⟨hl, ?_⟩
  have hu : (A.sq - l₁ * l₁) * u = 0 := by simp only [Traceless.sq]; grind
  have hw : (A.sq - l₁ * l₁) * w = 0 := by simp only [Traceless.sq]; grind
  have : (A.sq - l₁ * l₁) * (u * w' - w * u') = 0 := by grind
  have : A.sq - l₁ * l₁ = 0 := Classical.byContradiction fun hne => hd (by grind)
  grind

/-- Parts 2 and 3, over the rationals as in the record: idle ends force the zero map, and a nonzero map exists exactly
    when the ends are active, l₁ ≠ l₂, with 0 < sq. -/
theorem state_exists_iff_active_two_ends (A : Traceless Rat) (l₁ l₂ u w u' w' : Rat)
    (h1 : A.app u w = (l₁ * u, l₁ * w)) (h2 : A.app u' w' = (l₂ * u', l₂ * w'))
    (hd : ¬ Same u w u' w') :
    l₂ = -l₁ ∧ A.sq = l₁ * l₁ ∧ (l₁ = l₂ → A = Traceless.zero) ∧
      (A ≠ Traceless.zero ↔ (l₁ ≠ l₂ ∧ 0 < A.sq)) := by
  obtain ⟨hl, hsq⟩ := two_ends_opposite A l₁ l₂ u w u' w' h1 h2 hd
  simp only [Traceless.app, Prod.mk.injEq] at h1 h2
  simp only [Same] at hd
  obtain ⟨e1, e2⟩ := h1
  obtain ⟨e3, e4⟩ := h2
  have idle : l₁ = l₂ → A = Traceless.zero := by
    intro he
    have hz : l₁ = 0 := by grind
    have ha : A.a = 0 := Classical.byContradiction fun hn => hd (by grind)
    have hb : A.b = 0 := Classical.byContradiction fun hn => hd (by grind)
    have hc : A.c = 0 := Classical.byContradiction fun hn => hd (by grind)
    cases A with
    | mk a b c =>
      simp only at ha hb hc
      subst ha hb hc; rfl
  refine ⟨hl, hsq, idle, ?_, ?_⟩
  · intro hA
    have hne : l₁ ≠ l₂ := fun he => hA (idle he)
    have hl0 : l₁ ≠ 0 := fun h0 => hne (by grind)
    refine ⟨hne, ?_⟩
    rw [hsq]
    by_cases hp : 0 < l₁
    · exact Rat.mul_pos hp hp
    · have hn : 0 < -l₁ := by grind
      have := Rat.mul_pos hn hn
      grind
  · intro ⟨hne, _⟩ hA
    subst hA
    simp only [Traceless.zero] at e1 e2 e3 e4
    have : l₁ = 0 := Classical.byContradiction fun hn => hd (by grind)
    exact hne (by grind)

end ObeliskNoIdle

#print axioms ObeliskNoIdle.two_ends_opposite
#print axioms ObeliskNoIdle.state_exists_iff_active_two_ends
