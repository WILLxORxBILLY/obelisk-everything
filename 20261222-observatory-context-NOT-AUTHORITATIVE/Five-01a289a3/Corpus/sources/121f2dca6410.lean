/-! Encode the six ordered pairs of distinct active labels by missing
label and one Boolean. No time or counter is supplied. Replacing one
entry by the mixed result exchanges the two orientations. -/
namespace TwistStudy.Memory.React.Formation.Handoff
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096

abbrev Label := Fin 3
abbrev Field := Fin 4
def symbol (i : Label) : Field := ⟨i.val+1,by omega⟩
def pick (i : Label) (b : Bool) := if b then i+2 else i+1
def pair (i : Label) (b : Bool) := (pick i b,pick i (!b))
def write (i : Label) (b side : Bool) :=
  if side then (pick i b,i) else (i,pick i (!b))
def answer (i : Label) (b side : Bool) := pick i (b ^^ side)

theorem distinct : ∀ i b, pick i b ≠ i ∧ pick i b ≠ pick i (!b) := by decide
theorem exhaustive : ∀ l r : Label, l ≠ r → ∃ i b, pair i b = (l,r) := by decide
theorem unique : ∀ i b j c, pair i b = pair j c ↔ i = j ∧ b = c := by decide
theorem transition : ∀ i b side, write i b side = pair (answer i b side) (!b) := by decide
theorem options : ∀ i b j, (∃ side, answer i b side = j) ↔ j ≠ i := by decide
theorem unique_side : ∀ i b s t, answer i b s = answer i b t → s = t := by decide
theorem unique_color : ∀ i b c s, answer i b s = answer i c s ↔ b = c := by decide
theorem reverse_pair : ∀ i b, pair i (!b) = (pair i b).swap := by decide
theorem reverse_request : ∀ i b side, answer i (!b) (!side) = answer i b side := by decide

-- The ordered roles can be asked for relative to a starting participant.
def address (i l : Label) (b : Bool) := decide (l ≠ pick i b)
theorem address_ok : ∀ i l b, l ≠ i → answer i b (address i l b) = l ∧
    address i l (!b) = !address i l b := by decide

-- A rule returns the next result. It sees the current ordered pair.
abbrev Policy := Label → Bool → Label
def Valid (q : Policy) := ∀ i b, q i b ≠ i
def Anonymous (q : Policy) := ∀ i b, q i b = q i (!b)
def follow (side : Bool) : Policy := fun i b => answer i b side

theorem realizable_rule (q : Policy) : Valid q ↔ ∀ i b, ∃ side, answer i b side = q i b := by
  simp only [options,Valid]

theorem follows (s : Bool) : Valid (follow s) ∧ ¬Anonymous (follow s) := by
  revert s; unfold Valid Anonymous; decide

#print axioms distinct
#print axioms exhaustive
#print axioms unique
#print axioms transition
#print axioms options
#print axioms unique_side
#print axioms unique_color
#print axioms reverse_pair
#print axioms reverse_request
#print axioms address_ok
#print axioms realizable_rule
#print axioms follows
end TwistStudy.Memory.React.Formation.Handoff
