import Mathlib.Tactic.Linarith
import Mathlib.Data.Finset.Card
import Mathlib.Tactic.Ring

namespace Issue
set_option autoImplicit false

-- Total advantage A on N packets of width L at gap 1/D.
-- A passing packet has 2D * advantage > L.
theorem many {N L D A hits : ℤ}
    (hl : 0 < L) (gap : N * L ≤ D * A)
    (split : 2 * D * A ≤ N * L + 2 * D * hits * L) :
    N ≤ 2 * D * hits := by
  apply le_of_mul_le_mul_right _ hl
  linarith

theorem flags {N D hits rejected : ℤ}
    (rate : N ≤ 2 * D * hits) (bad : 4 * D * rejected ≤ N) :
    N ≤ 4 * D * (hits - rejected) := by linarith

-- An all-tests qualification needs no identification of the blocking item.
theorem only {I K : Type} {ok : I → K → Prop} {winner : I}
    (blocked : ∀ i, i ≠ winner → ∃ k, ¬ ok i k)
    {candidate : I} (passes : ∀ k, ok candidate k) : candidate = winner := by
  by_contra h
  obtain ⟨k,hk⟩ := blocked candidate h
  exact hk (passes k)

-- If deletion hurts by more than delta, the deleted index uniquely led.
theorem deletion {I : Type} (p : I → ℚ) (d : I) (δ cap : ℚ)
    (nonneg : 0 ≤ δ)
    (upper : ∀ i, i ≠ d → p i ≤ cap)
    (law : (∀ i, i ≠ d → p i + δ < p d) → False)
    (j : I) : p j ≤ cap + δ := by
  by_cases h : j = d
  · subst j
    by_contra h'
    apply law
    intro i hi
    linarith [upper i hi]
  · linarith [upper j h]

theorem budget (v : ℕ → ℚ) (δ : ℚ) (step : ∀ i, v i ≤ v (i+1) + δ) (k : ℕ) :
    v 0 ≤ v k + k * δ := by
  induction k with
  | zero => simp
  | succ i ih =>
    rw [Nat.cast_succ]
    linarith [step i]

-- Greedy rounding of one conditional difference, then telescope signed drift.
theorem sign (s t : ℚ) (a : -1 ≤ s) (b : s ≤ 1) (c : -1 ≤ t) (d : t ≤ 1) :
    (-1 ≤ s+t ∧ s+t ≤ 1) ∨ (-1 ≤ s-t ∧ s-t ≤ 1) := by
  rcases le_total s 0 with h|h <;> rcases le_total t 0 with g|g
  · right; constructor <;> linarith
  · left; constructor <;> linarith
  · left; constructor <;> linarith
  · right; constructor <;> linarith

theorem complementary {a b old err : ℚ}
    (avg : a+b = 2*old) (lo : -err ≤ a-b) (hi : a-b ≤ err) :
    (-err/2 ≤ a-old ∧ a-old ≤ err/2) ∧ (-err/2 ≤ b-old ∧ b-old ≤ err/2) := by
  constructor <;> constructor <;> linarith

-- The exact criterion for an action to make progress on a minimal bad family.
theorem progress {W C : Type} [DecidableEq W] (s : Finset W) (forbid : W → Option C)
    (c : C) [DecidableEq C] :
    (s.filter fun w => forbid w ≠ some c).card < s.card ↔ ∃ w ∈ s, forbid w = some c := by
  constructor
  · intro h
    by_contra hh
    have eq : (s.filter fun w => forbid w ≠ some c) = s := by
      apply Finset.filter_true_of_mem
      intro w hw he
      exact hh ⟨w,hw,he⟩
    rw [eq] at h
    exact (lt_irrefl _ h)
  · rintro ⟨w,hw,he⟩
    apply Finset.card_lt_card
    exact ⟨Finset.filter_subset _ _, fun h => (Finset.mem_filter.mp (h hw)).2 he⟩

-- A transcript is a full command and answer list. One common issuer
-- sees no private state, only its public initialization and prior replies.
def replay {S R A : Type} (issue : S → A) (update : S → A → R → S) :
    S → List R → List (A × R)
  | _, [] => []
  | s, r::rs => (issue s,r)::replay issue update (update s (issue s) r) rs

def consistent {S R A : Type} (issue : S → A) (update : S → A → R → S) :
    S → List (A × R) → Prop
  | _, [] => True
  | s, (a,r)::xs => a = issue s ∧ consistent issue update (update s a r) xs

theorem no_extra {S R A : Type} (issue : S → A) (update : S → A → R → S)
    (s : S) (xs : List (A × R)) (h : consistent issue update s xs) :
    replay issue update s (xs.map Prod.snd) = xs := by
  induction xs generalizing s with
  | nil => rfl
  | cons ar xs ih =>
    obtain ⟨a,r⟩ := ar
    obtain ⟨ha,hx⟩ := h
    subst a
    exact congrArg (List.cons (issue s,r)) (ih _ hx)

end Issue

#print axioms Issue.many
#print axioms Issue.flags
#print axioms Issue.only
#print axioms Issue.deletion
#print axioms Issue.budget
#print axioms Issue.sign
#print axioms Issue.complementary
#print axioms Issue.progress
#print axioms Issue.no_extra
