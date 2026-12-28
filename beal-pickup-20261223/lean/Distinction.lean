import ObeliskFundamental
set_option autoImplicit false
/-!
Section 10 of NEW-RESULTS.md ("a step adds a distinction"), proved on the register kernel's own
terms: `Term`, `pair`, `turn`, `Same` from
`20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/lean/Fundamental.lean` (namespace
`ObeliskFundamental`), with F2's `Sym` and `SilentDiag`.  Build: compile the kernel's
`Obelisk/Recovery.lean` and `Fundamental.lean` first (RUN.md).

* `old_value_reads_coefficient`: the turned target, read by its own former value, gives the turn's
  coefficient B(y, x); before the turn that reading is 0 (self-silence).
* `unmoved_iff_silent`: no turn moves x (as a profile) exactly when x is silent to every item:
  the radical, indiscernible from neither.
* `actor_still_positive`: after a changing step the actor still compares positively with the new
  target, so a changing step is available again.
-/
namespace Distinction
open ObeliskFundamental

variable {U : Type} {D : U → U → Bool}

theorem old_value_reads_coefficient (hs : Sym D) (hd : SilentDiag D) (x y : Term U) :
    pair D x (turn D y x) = pair D y x ∧ pair D x x = false := by
  refine ⟨?_, pair_diag hs hd x⟩
  rw [pair_sym hs x (turn D y x), pair_turn, pair_diag hs hd x]
  cases pair D y x <;> rfl

theorem silent_all_terms (x : Term U) (h : ∀ u, pair D (.atom u) x = false) :
    ∀ y : Term U, pair D y x = false := by
  intro y
  induction y with
  | atom u => exact h u
  | other s t is it => rw [pair_left, is, it]; rfl

theorem unmoved_iff_silent (hs : Sym D) (hd : SilentDiag D) (x : Term U) :
    (∀ y : Term U, Same D (turn D y x) x) ↔ (∀ u : U, pair D (.atom u) x = false) := by
  constructor
  · intro h u
    cases e : pair D (.atom u) x
    · rfl
    · exfalso
      have s := (same_iff_all D _ _).mp (h (.atom u)) x
      rw [pair_turn, e, pair_diag hs hd x] at s
      exact Bool.noConfusion s
  · intro h y u
    have z := silent_all_terms x h y
    unfold turn
    rw [z]
    rfl

theorem actor_still_positive (hs : Sym D) (hd : SilentDiag D) (x y : Term U) :
    pair D y (turn D y x) = pair D y x := by
  rw [pair_sym hs y (turn D y x), pair_turn, pair_diag hs hd y, pair_sym hs x y]
  cases pair D y x <;> rfl

end Distinction
#print axioms Distinction.old_value_reads_coefficient
#print axioms Distinction.unmoved_iff_silent
#print axioms Distinction.actor_still_positive
