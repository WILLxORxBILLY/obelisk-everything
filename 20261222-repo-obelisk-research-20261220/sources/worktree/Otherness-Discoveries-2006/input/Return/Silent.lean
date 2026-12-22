import Return
import ObeliskV6.Bridges.RefinementTable

/-!
Two machines on the very same four Obelisk charges. The pairing, its
symmetries and immediate repeatability permit both irreversible loss
and exact return. Every state is observable by adjacent disagreements
using only active questions. There is no additional register.
-/
set_option autoImplicit false
namespace ChangeQuestion.Silent
open Return ObeliskV6.Cocycles.Z2xZ2 ObeliskV6.Bridges.RefinementTable

local instance (P : G → Prop) [DecidablePred P] : Decidable (∀ x, P x) :=
  decidable_of_iff (∀ a b : Bool, P (a,b)) ⟨fun h ⟨a,b⟩ => h a b,fun h a b => h (a,b)⟩
local instance (P : G → Prop) [DecidablePred P] : Decidable (∃ x, P x) :=
  decidable_of_iff (∃ a b : Bool, P (a,b))
    ⟨fun ⟨a,b,h⟩ => ⟨(a,b),h⟩,fun ⟨⟨a,b⟩,h⟩ => ⟨a,b,h⟩⟩

def erase : Machine G G where
  answer := chiB
  step q s := if chiB q s then s else zero

def translate : Machine G G where
  answer := chiB
  step q s := add s q

theorem same_answer (q s : G) :
    erase.answer q s = chiB q s ∧ translate.answer q s = chiB q s := ⟨rfl,rfl⟩

theorem repeatable (q s : G) :
    erase.answer q (erase.step q s) = erase.answer q s ∧
    translate.answer q (translate.step q s) = translate.answer q s := by
  revert q s
  decide +kernel

theorem unique_silent (s : G) : (∀ q, chiB q s = false) ↔ s = zero := by
  revert s
  decide +kernel

theorem separates (s t : G) : (∀ q, chiB q s = chiB q t) ↔ s = t := by
  revert s t
  decide +kernel

def Auto (f : G → G) : Prop :=
  Function.Surjective f ∧ ∀ q s, chiB (f q) (f s) = chiB q s

theorem fixes_zero {f : G → G} (h : Auto f) : f zero = zero := by
  apply (unique_silent _).mp
  intro q
  obtain ⟨r,rfl⟩ := h.1 q
  rw [h.2]
  exact (unique_silent zero).mpr rfl r

private theorem linear (q s t : G) :
    chiB q (add s t) = xor (chiB q s) (chiB q t) := by
  revert q s t
  decide +kernel

theorem preserves_add {f : G → G} (h : Auto f) (s t : G) :
    f (add s t) = add (f s) (f t) := by
  apply (separates _ _).mp
  intro q
  obtain ⟨r,rfl⟩ := h.1 q
  rw [h.2,linear,linear,h.2,h.2]

/-- Both rules commute with every renaming preserving the comparison
table. In particular the erasure rule needs no distinguished label. -/
theorem covariant {f : G → G} (h : Auto f) (q s : G) :
    erase.step (f q) (f s) = f (erase.step q s) ∧
    translate.step (f q) (f s) = f (translate.step q s) := by
  refine ⟨?_,(preserves_add h s q).symm⟩
  simp only [erase, h.2]
  cases chiB q s <;> simp [fixes_zero h]

/-- Distinct active questions give a particularly simple diagnostic.
The adjacent disagreement in the erasing machine detects exactly r. -/
theorem detector (q r s : G) (hq : q ≠ zero) (hr : r ≠ zero) (ne : q ≠ r) :
    diff erase s q r = true ↔ s = r := by
  revert q r s
  decide +kernel

theorem distinguish_both (s t : G) (ne : s ≠ t) :
    ∃ q r : G, q ≠ zero ∧ r ≠ zero ∧ q ≠ r ∧
      diff erase s q r ≠ diff erase t q r ∧ diff translate s q r ≠ diff translate t q r := by
  revert s t
  decide +kernel

theorem distinguish (s t : G) (ne : s ≠ t) :
    ∃ q r : G, q ≠ zero ∧ r ≠ zero ∧ q ≠ r ∧ diff erase s q r ≠ diff erase t q r := by
  obtain ⟨q,r,hq,hr,neq,bad,_⟩ := distinguish_both s t ne
  exact ⟨q,r,hq,hr,neq,bad⟩

theorem observable (s t : G) :
    (∀ q r, q ≠ zero → r ≠ zero → q ≠ r → Agrees erase erase s t [q,r]) ↔ s = t := by
  constructor
  · intro good
    by_cases ne : s = t
    · exact ne
    obtain ⟨q,r,hq,hr,neq,bad⟩ := distinguish s t ne
    exact False.elim (bad (good q r hq hr neq [] q r [] rfl))
  · rintro rfl q r _ _ _ u i j v _
    rfl

theorem silent_forever (w : List G) : go erase zero w = zero := by
  induction w with
  | nil => rfl
  | cons q w ih =>
    have fix : erase.step q zero = zero := by revert q; decide +kernel
    rw [go,fix,ih]

theorem self_loss (s : G) (w : List G) : go erase s ([s] ++ w) = zero := by
  have hit : erase.step s s = zero := by revert s; decide +kernel
  change go erase (erase.step s s) w = zero
  rw [hit,silent_forever]

theorem never_returns (s : G) (active : s ≠ zero) : ¬ Returns erase s := by
  intro back
  obtain ⟨w,eq⟩ := back [s]
  exact active (eq.symm.trans (self_loss s w))

theorem only_zero (s : G) : Returns erase s ↔ s = zero := by
  constructor
  · intro back
    obtain ⟨w,eq⟩ := back [s]
    exact eq.symm.trans (self_loss s w)
  · rintro rfl w
    exact ⟨[],silent_forever _⟩

/-- Even restricting the permitted questions to active charges, any
state quantity conserved by every update is constant. -/
theorem invariant {V : Type} (f : G → V)
    (keep : ∀ q, q ≠ zero → ∀ s, f (erase.step q s) = f s) (s : G) :
    f s = f zero := by
  by_cases h : s = zero
  · rw [h]
  exact (keep s h s).symm.trans (congrArg f (self_loss s []))

/-- A single choice of the two diagnostic questions works against
every possible proposed recovery word, including the empty word. -/
theorem no_observable_return (s : G) (active : s ≠ zero) :
    ∃ q r : G, q ≠ zero ∧ r ≠ zero ∧ q ≠ r ∧
      ∀ w, ¬ Agrees erase erase s (go erase s ([s] ++ w)) [q,r] := by
  obtain ⟨q,r,hq,hr,ne,bad⟩ := distinguish s zero active
  refine ⟨q,r,hq,hr,ne,?_⟩
  intro w
  rw [self_loss]
  exact fun good => bad (good [] q r [] rfl)

/-- There is also a single word independent of the initial state. -/
theorem same_word (s : G) :
    go erase s [gX,gZ,gXZ] = zero ∧ go translate s [gX,gZ,gXZ] = s := by
  revert s
  decide +kernel

theorem twice (q s : G) : translate.step q (translate.step q s) = s := by
  revert q s
  decide +kernel

theorem reverse_word (s : G) (w : List G) : go translate s (w ++ w.reverse) = s := by
  induction w generalizing s with
  | nil => rfl
  | cons q w ih =>
    rw [List.reverse_cons, List.cons_append, go, ← List.append_assoc, Return.append, ih]
    exact twice q s

theorem returns (s : G) : Returns translate s :=
  fun w => ⟨w.reverse,reverse_word s w⟩

end ChangeQuestion.Silent

#print axioms ChangeQuestion.Silent.same_answer
#print axioms ChangeQuestion.Silent.repeatable
#print axioms ChangeQuestion.Silent.unique_silent
#print axioms ChangeQuestion.Silent.separates
#print axioms ChangeQuestion.Silent.fixes_zero
#print axioms ChangeQuestion.Silent.preserves_add
#print axioms ChangeQuestion.Silent.covariant
#print axioms ChangeQuestion.Silent.detector
#print axioms ChangeQuestion.Silent.distinguish_both
#print axioms ChangeQuestion.Silent.distinguish
#print axioms ChangeQuestion.Silent.observable
#print axioms ChangeQuestion.Silent.silent_forever
#print axioms ChangeQuestion.Silent.self_loss
#print axioms ChangeQuestion.Silent.never_returns
#print axioms ChangeQuestion.Silent.only_zero
#print axioms ChangeQuestion.Silent.invariant
#print axioms ChangeQuestion.Silent.no_observable_return
#print axioms ChangeQuestion.Silent.same_word
#print axioms ChangeQuestion.Silent.twice
#print axioms ChangeQuestion.Silent.reverse_word
#print axioms ChangeQuestion.Silent.returns
