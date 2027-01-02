/-! Sizes 4 and 5 (same README, lines 55 to 63): the four-state rule and the absorbing five-state rule. -/
namespace SmallRules
open Ladder Ladder.Q3
def runG (st : Nat → Q3 → Nat) (s : Nat) : List Q3 → Nat
  | [] => s
  | q :: w => runG st (st s q) w
def changeG (st : Nat → Q3 → Nat) (an : Nat → Q3 → Bool) (s : Nat) (q q' : Q3) : Bool := xor (an s q) (an (st s q) q')
/-- Two states that the trials separate: one observation at each, same questions, different changes. -/
def conflictB (st : Nat → Q3 → Nat) (u v : Nat) : Bool :=
  obs.any fun o => obs.any fun o' =>
    o.2.1 == o'.2.1 && o.2.2.1 == o'.2.2.1 && runG st 0 o.1 == u && runG st 0 o'.1 == v && o.2.2.2 != o'.2.2.2
/-- If a word drives two states to a separated pair, no identification closed under the questions fits the trials. -/
theorem no_merge_of (st : Nat → Q3 → Nat) (s t : Nat) (w : List Q3) (hw : conflictB st (runG st s w) (runG st t w) = true)
    (R : Nat → Nat → Prop) (hR : R s t) (closed : ∀ u v q, R u v → R (st u q) (st v q))
    (consistent : ∀ o ∈ obs, ∀ o' ∈ obs, o.2.1 = o'.2.1 → o.2.2.1 = o'.2.2.1 →
      R (runG st 0 o.1) (runG st 0 o'.1) → o.2.2.2 = o'.2.2.2) : False := by
  have prop : ∀ w u v, R u v → R (runG st u w) (runG st v w) := by
    intro w; induction w with
    | nil => intro u v h; exact h
    | cons q w ih => intro u v h; exact ih _ _ (closed u v q h)
  have r := prop w s t hR
  simp only [conflictB, List.any_eq_true, Bool.and_eq_true, beq_iff_eq, bne_iff_ne, ne_eq] at hw
  obtain ⟨o, ho, o', ho', ⟨⟨⟨⟨e1, e2⟩, e3⟩, e4⟩, e5⟩⟩ := hw
  exact e5 (consistent o ho o' ho' e1 e2 (by rw [e3, e4]; exact r))
def qi : Q3 → Nat | X => 1 | Z => 2 | Y => 3
/-- The four-state rule (absorbing = false) and the absorbing five-state rule (E = 4). -/
def st (absorbing : Bool) (s : Nat) (q : Q3) : Nat :=
  if s = 4 then 4 else if s = 0 then qi q else if s = qi q then (if absorbing then 4 else 0) else 6 - s - qi q
def an (s : Nat) (q : Q3) : Bool := decide (s ≠ 0 ∧ s ≠ 4 ∧ s ≠ qi q)
def words : List (List Q3) :=
  [[]] ++ [X, Z, Y].map (fun q => [q]) ++ ([X, Z, Y].flatMap fun a => [X, Z, Y].map fun b => [a, b])
/-- A pair is refuted when one word drives it to a separated pair, or two words drive one side to a separated pair
    while the other side lands on one state both times (then symmetry and transitivity join them). -/
def refuted (st : Nat → Q3 → Nat) (s t : Nat) : Bool :=
  words.any (fun w => conflictB st (runG st s w) (runG st t w)) ||
  words.any (fun w1 => words.any fun w2 => runG st t w1 == runG st t w2 && conflictB st (runG st s w1) (runG st s w2)) ||
  words.any (fun w1 => words.any fun w2 => runG st s w1 == runG st s w2 && conflictB st (runG st t w1) (runG st t w2))
theorem conflict_false (st : Nat → Q3 → Nat) (R : Nat → Nat → Prop) (u v : Nat) (h : conflictB st u v = true) (r : R u v)
    (consistent : ∀ o ∈ obs, ∀ o' ∈ obs, o.2.1 = o'.2.1 → o.2.2.1 = o'.2.2.1 →
      R (runG st 0 o.1) (runG st 0 o'.1) → o.2.2.2 = o'.2.2.2) : False := by
  simp only [conflictB, List.any_eq_true, Bool.and_eq_true, beq_iff_eq, bne_iff_ne, ne_eq] at h
  obtain ⟨o, ho, o', ho', ⟨⟨⟨⟨e1, e2⟩, e3⟩, e4⟩, e5⟩⟩ := h
  exact e5 (consistent o ho o' ho' e1 e2 (by rw [e3, e4]; exact r))
/-- No identification (an equivalence closed under the questions) of a refuted pair fits the trials. -/
theorem no_merge_refuted (st : Nat → Q3 → Nat) (s t : Nat) (h : refuted st s t = true) (R : Nat → Nat → Prop)
    (symm : ∀ u v, R u v → R v u) (trans : ∀ u v x, R u v → R v x → R u x) (hR : R s t)
    (closed : ∀ u v q, R u v → R (st u q) (st v q))
    (consistent : ∀ o ∈ obs, ∀ o' ∈ obs, o.2.1 = o'.2.1 → o.2.2.1 = o'.2.2.1 →
      R (runG st 0 o.1) (runG st 0 o'.1) → o.2.2.2 = o'.2.2.2) : False := by
  have prop : ∀ w u v, R u v → R (runG st u w) (runG st v w) := by
    intro w; induction w with
    | nil => intro u v h; exact h
    | cons q w ih => intro u v h; exact ih _ _ (closed u v q h)
  simp only [refuted, Bool.or_eq_true, List.any_eq_true, Bool.and_eq_true, beq_iff_eq] at h
  rcases h with (⟨w, _, hw⟩ | ⟨w1, _, w2, _, e, hw⟩) | ⟨w1, _, w2, _, e, hw⟩
  · exact conflict_false st R _ _ hw (prop w s t hR) consistent
  · have r1 := prop w1 s t hR; have r2 := prop w2 s t hR; rw [e] at r1
    exact conflict_false st R _ _ hw (trans _ _ _ r1 (symm _ _ r2)) consistent
  · have r1 := prop w1 s t hR; have r2 := prop w2 s t hR; rw [e] at r1
    exact conflict_false st R _ _ hw (trans _ _ _ (symm _ _ r1) r2) consistent
set_option maxHeartbeats 8000000 in
theorem facts4 :
    (∀ o ∈ obs, changeG (st false) an (runG (st false) 0 o.1) o.2.1 o.2.2.1 = o.2.2.2) ∧
    (∀ s, s < 4 → ∀ q ∈ [X, Z, Y], an s q = an (st false s q) q) ∧
    (∀ s, s < 4 → ∃ w ∈ words, runG (st false) 0 w = s) ∧
    (∀ s, s < 4 → ∀ t, t < 4 → s ≠ t → ∃ w ∈ words, ∃ q ∈ [X, Z, Y], an (runG (st false) s w) q ≠ an (runG (st false) t w) q) ∧
    (∀ s, s < 4 → ∀ t, t < 4 → s ≠ t → refuted (st false) s t = true) := by
  decide
set_option maxHeartbeats 8000000 in
theorem facts5 :
    (∀ o ∈ obs, changeG (st true) an (runG (st true) 0 o.1) o.2.1 o.2.2.1 = o.2.2.2) ∧
    (∀ s, s < 5 → ∀ q ∈ [X, Z, Y], an s q = an (st true s q) q) ∧
    (∀ s, s < 5 → ∃ w ∈ words, runG (st true) 0 w = s) ∧
    (∀ s, s < 5 → ∀ t, t < 5 → s ≠ t → ∃ w ∈ words, ∃ q ∈ [X, Z, Y], an (runG (st true) s w) q ≠ an (runG (st true) t w) q) ∧
    (∀ s, s < 5 → ∀ t, t < 5 → s ≠ t → refuted (st true) s t = true) := by
  decide
/-- Sizes 4 and 5: no identification of two states fits the trials. -/
theorem no_merge_small (absorbing : Bool) (s t : Nat) (hs : s < (if absorbing then 5 else 4))
    (ht : t < (if absorbing then 5 else 4)) (hst : s ≠ t) (R : Nat → Nat → Prop)
    (symm : ∀ u v, R u v → R v u) (trans : ∀ u v x, R u v → R v x → R u x) (hR : R s t)
    (closed : ∀ u v q, R u v → R (st absorbing u q) (st absorbing v q))
    (consistent : ∀ o ∈ obs, ∀ o' ∈ obs, o.2.1 = o'.2.1 → o.2.2.1 = o'.2.2.1 →
      R (runG (st absorbing) 0 o.1) (runG (st absorbing) 0 o'.1) → o.2.2.2 = o'.2.2.2) : False := by
  cases absorbing
  · exact no_merge_refuted _ s t (facts4.2.2.2.2 s (by simpa using hs) t (by simpa using ht) hst) R symm trans hR
      closed consistent
  · exact no_merge_refuted _ s t (facts5.2.2.2.2 s (by simpa using hs) t (by simpa using ht) hst) R symm trans hR
      closed consistent
end SmallRules
