import Silent
import Terms
import Horizon
import Record

/-! A single additional test, "does the question have any other?",
changes return. On the native relation the neutral question reads
zero on every state. Its effects cannot be detected by dropping it. -/
namespace ChangeQuestion.Neutral
open Return Terms Horizon ObeliskV6.Cocycles.Z2xZ2 ObeliskV6.Bridges.RefinementTable
set_option autoImplicit false
local instance (P : G → Prop) [DecidablePred P] : Decidable (∀ x, P x) :=
  decidable_of_iff (∀ a b : Bool, P (a,b)) ⟨fun h ⟨a,b⟩ => h a b,fun h a b => h (a,b)⟩
local instance (P : G → Prop) [DecidablePred P] : Decidable (∃ x, P x) :=
  decidable_of_iff (∃ a b : Bool, P (a,b))
    ⟨fun ⟨a,b,h⟩ => ⟨(a,b),h⟩,fun ⟨⟨a,b⟩,h⟩ => ⟨a,b,h⟩⟩

def selector := Term.branch .current .question .current .question
def pair := model chiB selector
def wider : Machine G G where
  answer := chiB
  step q p := if chiB q p then p else if ∃ r, chiB r q = true then q else p

theorem formulas (q p : G) :
    pair.step q p = (if chiB q p then p else q) ∧
    wider.step q p = (if p = zero then q else p) ∧
    ((∃ r, chiB r q = true) ↔ q ≠ zero) := by
  revert q p
  decide +kernel

theorem laws (q p : G) :
    pair.answer q p = wider.answer q p ∧
    pair.answer q (pair.step q p) = pair.answer q p ∧
    wider.answer q (wider.step q p) = wider.answer q p ∧
    pair.step p (pair.step q p) = p := by
  revert q p
  decide +kernel

theorem pair_returns (p : G) : Returns pair p :=
  Terms.returns chiB (by decide +kernel) (by decide +kernel) selector p

theorem merged :
    pair.step gX zero = pair.step gX gX ∧ wider.step gX zero = wider.step gX gX ∧
    pair.step gX zero = gX := by decide

theorem fixed (p : G) (h : p ≠ zero) (w : List G) : go wider p w = p := by
  induction w with
  | nil => rfl
  | cons q w ih => rw [go,(formulas q p).2.1,ite_eq_right h,ih]

theorem loss (q : G) (ne : q ≠ zero) (w : List G) : go wider zero (q::w) = q := by
  rw [go,(formulas q zero).2.1,ite_eq_left rfl,fixed _ ne]

theorem no_back : ¬ Record.Back wider zero := by
  intro h
  obtain ⟨v,hv⟩ := h [gX]
  have e := hv [zero,gZ] [] zero gZ [] rfl
  change diff wider (go wider zero (gX::v)) zero gZ = diff wider zero zero gZ at e
  rw [loss gX (by decide)] at e
  exact (by decide : diff wider gX zero gZ ≠ diff wider zero zero gZ) e

theorem no_return : ¬ Returns wider zero := by
  intro h
  obtain ⟨v,e⟩ := h [gX]
  exact (by decide : gX ≠ zero) ((loss gX (by decide) v).symm.trans e)

/-- Every experiment confined to active questions produces identical
answers and terminal states for the two update rules. -/
theorem active (w : List G) (h : zero ∉ w) (p : G) :
    transcript pair p w = transcript wider p w ∧ go pair p w = go wider p w := by
  induction w generalizing p with
  | nil => exact ⟨rfl,rfl⟩
  | cons q w ih =>
    simp only [List.mem_cons,not_or] at h
    have eq : pair.step q p = wider.step q p := by
      have a := (formulas q p).2.2.mpr (Ne.symm h.1)
      rw [(formulas q p).1]
      simp only [wider,a,ite_true]
    obtain ⟨trace,state⟩ := ih h.2 (wider.step q p)
    rw [transcript,transcript,go,go,eq,(laws q p).1,trace,state]
    exact ⟨rfl,rfl⟩

theorem active_loss (q : G) (ne : q ≠ zero) (v : List G) (hv : zero ∉ v) :
    go pair zero (q::v) = q :=
  (active (q::v) (by simp [Ne.symm ne,hv]) zero).2.trans (loss q ne v)

/-- The starting state is fixed at zero. A third answer is necessary
and sufficient to expose the fork in the two dynamics. -/
theorem minimal :
    (∀ w : List G, w.length ≤ 2 → transcript pair zero w = transcript wider zero w) ∧
    transcript pair zero [gX,zero,gZ] = [false,false,false] ∧
    transcript wider zero [gX,zero,gZ] = [false,false,true] ∧
    go pair zero [gX,zero] = zero ∧ go wider zero [gX,zero] = gX := by
  refine ⟨?_,by decide,by decide,by decide,by decide⟩
  intro w h
  match w with
  | [] => rfl
  | [_] => rfl
  | [q,r] => revert q r; decide +kernel
  | _::_::_::_ => simp at h

end ChangeQuestion.Neutral
#print axioms ChangeQuestion.Neutral.formulas
#print axioms ChangeQuestion.Neutral.laws
#print axioms ChangeQuestion.Neutral.pair_returns
#print axioms ChangeQuestion.Neutral.merged
#print axioms ChangeQuestion.Neutral.loss
#print axioms ChangeQuestion.Neutral.no_back
#print axioms ChangeQuestion.Neutral.no_return
#print axioms ChangeQuestion.Neutral.active
#print axioms ChangeQuestion.Neutral.active_loss
#print axioms ChangeQuestion.Neutral.minimal
