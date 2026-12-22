import Obelisk.Recovery
import Mathlib.Algebra.Field.Rat
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/- The actual first vote, in a proof chart sending the second and third
   members of its generating triple to infinity and zero. -/
namespace LocalVote
abbrev P := Option ℚ

def H (x y z : P) : P :=
  if x = y then z else
  match x,y,z with
  | none, some b, some t => some (2*b-t)
  | some a, none, some t => some (2*a-t)
  | some a, some b, none => some ((a+b)/2)
  | some a, some b, some t =>
      if 2*t-a-b = 0 then none else some (((a+b)*t-2*a*b)/(2*t-a-b))
  | _, _, _ => none

def vote (z : P) := H (H z (some 0) none) z none
theorem regular (x : ℚ) (hx : x ≠ 0) : vote (some x) = some (3*x/4) := by
  have t : x/2 ≠ x := by intro e; apply hx; linarith
  simp [vote,H,hx,t]
  ring

theorem exact_test (w : ℚ) (hw : w ≠ 0) (z : P) :
    vote z = vote (some w) ↔ z = some w := by
  rw [regular w hw]
  cases z with
  | none => simp [vote,H]
  | some x =>
    by_cases e : x = 0
    · subst x
      simp [vote,H,Ne.symm hw]
    rw [regular x e,Option.some.injEq,Option.some.injEq]
    constructor <;> intro h <;> linarith

def result (w : ℚ) (z : P) := decide (vote z = vote (some w))
theorem detects (w : ℚ) (hw : w ≠ 0) :
    ∃ dec : {b // ∃ z, result w z = b} → Prop,
      ∀ z, dec ⟨result w z,z,rfl⟩ = (z = some w) := by
  apply (Obelisk.recovery_iff_constant_on_fibres (result w) (fun z => z = some w)).mpr
  intro x y eq
  apply propext
  rw [←exact_test w hw x,←exact_test w hw y]
  exact (decide_eq_true_iff.symm.trans ((iff_of_eq (congrArg (fun b => b = true) eq)).trans
    decide_eq_true_iff))


/- A one-slot writer returning (j, clean) only changes input location j.
   No premise says that j is i, or that a detector was separately installed.
   The comparison below is the one used by the seven-port history digit. -/
theorem write_site {I X : Type} (raw clean : I → X) (i j : I)
    (intact : ∀ k, k ≠ i → raw k = clean k)
    (only_write : ∀ k, k ≠ j → raw k = clean k)
    (a b : X) (wanted : clean i = a) (arrived : raw i = b) :
    raw j = clean j ↔ a = b := by
  constructor
  · intro h
    have same : raw i = clean i := by
      by_cases e : i = j
      · exact e.symm ▸ h
      exact only_write i e
    exact wanted.symm.trans (same.symm.trans arrived)
  · intro h
    by_cases e : j = i
    · subst j
      exact arrived.trans (h.symm.trans wanted.symm)
    exact intact j e

-- Both A and B are arbitrary. There is no default transport.
theorem actual_route {I X : Type} (raw clean : I → X) (i j : I) (z : X) (A B : X → X)
    (intact : ∀ k, k ≠ i → raw k = clean k)
    (only_write : ∀ k, k ≠ j → raw k = clean k)
    (wanted : clean i = A z) (arrived : raw i = B z) :
    raw j = clean j ↔ A z = B z :=
  write_site raw clean i j intact only_write _ _ wanted arrived

#print axioms LocalVote.write_site
#print axioms LocalVote.actual_route
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms LocalVote.regular
#print axioms LocalVote.exact_test
#print axioms LocalVote.detects
end LocalVote
