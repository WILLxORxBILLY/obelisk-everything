import ObeliskV6.Bridges.RefinementTable
/-!
Recovery on the fixed charge type of Obelisk v6 at ceac0e4.
The sign table chiB is the input.  Its rows recover the neutral charge,
fusion, and the full family of quadratic refinements.  A particular member
of that family is specified by a mark of the original charge type.
-/
namespace ChargeReduction
open ObeliskV6.Cocycles.Z2xZ2
open ObeliskV6.Bridges.RefinementTable

def marked (t a : G) : Bool := qCone a ^^ chiB t a

theorem otherness (a b : G) :
    chiB a b = true ↔ a ≠ zero ∧ b ≠ zero ∧ a ≠ b := by
  obtain ⟨_|_, _|_⟩ := a <;> obtain ⟨_|_, _|_⟩ := b <;> decide

/-- The neutral charge is the unique charge with no other. -/
theorem neutral (a : G) : a = zero ↔ ∀ b, chiB a b = false := by
  constructor
  · rintro rfl b
    rfl
  · intro h
    have hx := h gX
    have hz := h gZ
    obtain ⟨_|_,_|_⟩ := a <;> first | rfl | contradiction

/-- The sign responses of the composite determine it uniquely. -/
theorem fusion (a b c : G) :
    c = add a b ↔ ∀ d, chiB c d = (chiB a d ^^ chiB b d) := by
  constructor
  · rintro rfl d
    obtain ⟨_|_,_|_⟩ := a <;> obtain ⟨_|_,_|_⟩ := b <;>
      obtain ⟨_|_,_|_⟩ := d <;> decide
  · intro h
    have hx := h gX
    have hz := h gZ
    obtain ⟨_|_,_|_⟩ := a <;> obtain ⟨_|_,_|_⟩ := b <;>
      obtain ⟨_|_,_|_⟩ := c <;> first | rfl | contradiction

/-- The mark and the sign table suffice without a separately supplied qCone. -/
theorem from_otherness (t a : G) :
    marked t a = (allG.any (chiB a) && !(chiB t a)) := by
  obtain ⟨_|_,_|_⟩ := t <;> obtain ⟨_|_,_|_⟩ := a <;> decide

theorem valid (t : G) : isRefinement (marked t) = true ∧ marked t zero = false := by
  obtain ⟨_|_,_|_⟩ := t <;> decide

theorem identified (a : G) : marked zero a = qCone a ∧ marked gXZ a = qWords a := by
  obtain ⟨_|_,_|_⟩ := a <;> decide

theorem mark_iff (t a : G) :
    marked t a = true ↔ a ≠ zero ∧ (t = zero ∨ t = a) := by
  obtain ⟨_|_,_|_⟩ := t <;> obtain ⟨_|_,_|_⟩ := a <;> decide

private def byValues (n x z xz : Bool) : G → Bool
  | (false, false) => n
  | (false, true)  => x
  | (true, false)  => z
  | (true, true)   => xz

private theorem parity (x z xz : Bool) (h : isRefinement (byValues false x z xz) = true) :
    xz = !(x ^^ z) := by
  cases x <;> cases z <;> cases xz <;> first | rfl | contradiction

theorem unique_mark (q : G → Bool) (h : isRefinement q = true) (hz : q zero = false) :
    ∃ t : G, (∀ a : G, q a = marked t a) ∧ ∀ u : G, (∀ a : G, q a = marked u a) → u = t := by
  let t : G := (!(q gX), !(q gZ))
  have ht : ∀ a : G, q a = marked t a := by
    intro a
    have hh : isRefinement (byValues (q zero) (q gX) (q gZ) (q gXZ)) = true := h
    rw [hz] at hh
    have hp := parity _ _ _ hh
    unfold t
    obtain ⟨_|_,_|_⟩ := a
    · exact hz.trans (by cases q gX <;> cases q gZ <;> rfl)
    · change q gX = _
      cases q gX <;> cases q gZ <;> rfl
    · change q gZ = _
      cases q gX <;> cases q gZ <;> rfl
    · exact hp.trans (by cases q gX <;> cases q gZ <;> rfl)
  have back : ∀ u : G, (!(marked u gX), !(marked u gZ)) = u := by
    rintro ⟨_|_,_|_⟩ <;> rfl
  refine ⟨t, ht, ?_⟩
  intro u hu
  exact (back u).symm.trans (by rw [← hu, ← hu])

end ChargeReduction
#print axioms ChargeReduction.neutral
#print axioms ChargeReduction.fusion
#print axioms ChargeReduction.from_otherness
#print axioms ChargeReduction.unique_mark
#print axioms ChargeReduction.valid
#print axioms ChargeReduction.mark_iff
#print axioms ChargeReduction.identified
#print axioms ChargeReduction.otherness
