import Changes

/-! Relate the equation on comparison labels to a statement on actual ports. -/
namespace Obelisk.Second
variable {P : Type*} [DecidableEq P]

/-- Two overlaps need not determine the relation of the outside pairs.
The chains ab,bc,ab and ab,bc,cd suffice. -/
theorem no_raw_composition {a b c d : P} (ab : a ≠ b) (cd : c ≠ d)
    (gap : Apart a b c d) :
    ¬ ∃ m : Kind → Kind → Kind, ∀ r s t u v w : P, r ≠ s → t ≠ u → v ≠ w →
      m (profile r s t u) (profile t u v w) = profile r s v w := by
  rintro ⟨m,h⟩
  have h₁ := h a b b c a b ab gap.2.2.1 ab
  have h₂ := h a b b c c d ab gap.2.2.1 cd
  have a₁ : profile a b b c = .O := by unfold profile; grind [Apart]
  have a₂ : profile b c c d = .O := by unfold profile; grind [Apart]
  have a₃ : profile a b c d = .D := by unfold profile; grind [Apart]
  have a₄ : profile a b a b = .I := by simp [profile]
  rw [← profile_swap b c a b, a₁, a₄] at h₁
  rw [a₁, a₂, a₃] at h₂
  exact Kind.noConfusion (h₁.symm.trans h₂)

/-- Hold the same reference distinction throughout one comparison of changes. -/
def OnPorts (a b : P) (m : Change → Change → Change) : Prop :=
  ∀ r s t u v w : P, r ≠ s → t ≠ u → v ≠ w →
    m (delta (profile a b r s) (profile a b t u))
      (delta (profile a b t u) (profile a b v w)) =
      delta (profile a b r s) (profile a b v w)

theorem ports_iff {a b c d : P} (ab : a ≠ b) (cd : c ≠ d)
    (gap : Apart a b c d) (m : Change → Change → Change) :
    OnPorts a b m ↔ Endpoint m := by
  constructor
  · intro h i j k
    obtain ⟨r,s,rs,hi⟩ := profile_realized ab cd gap i
    obtain ⟨t,u,tu,hj⟩ := profile_realized ab cd gap j
    obtain ⟨v,w,vw,hk⟩ := profile_realized ab cd gap k
    rw [← hi, ← hj, ← hk]
    exact h r s t u v w rs tu vw
  · intro h r s t u v w _ _ _
    exact h _ _ _

theorem unique_at_ports {a b c d : P} (ab : a ≠ b) (cd : c ≠ d)
    (gap : Apart a b c d) : ∃! m, OnPorts a b m := by
  simp only [ports_iff ab cd gap]
  exact unique_fusion

omit [DecidableEq P] in
/-- With four abstract labels, two disjoint changes have no shared middle.
This obstruction uses ordinary unordered differences of distinct endpoints. -/
theorem four_labels {a b c d : P} (gap : Apart a b c d) :
    ¬ ∃ r s t, SamePair a b r s ∧ SamePair c d s t := by
  grind [SamePair, Apart]

end Obelisk.Second
#print axioms Obelisk.Second.no_raw_composition
#print axioms Obelisk.Second.unique_at_ports
#print axioms Obelisk.Second.four_labels
