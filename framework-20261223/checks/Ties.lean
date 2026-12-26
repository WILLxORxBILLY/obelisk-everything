/-! # Ties between witnesses (step 68). Lean 4.15.0 core, no Mathlib. See `related/Ties.md`.
A witness is one started other pair. Its meanings are pairs of bits, neither = 00 (F5). A tie is a readable word about exactly two
witnesses (step 66): "meaning x at i, meaning y at j". Words of different witnesses are silent, so the comparison of two ties is the
sum of the comparisons at the witnesses they share. -/
set_option autoImplicit false
set_option linter.unusedVariables false
namespace Ties
abbrev M := Bool × Bool
def B1 (x y : M) : Bool := xor (x.1 && y.2) (x.2 && y.1)
def zero : M := (false, false)

/-- On one witness, silent means same (F5: is, isn't and both are all other to each other). -/
theorem silent_is_same : ∀ x y : M, x ≠ zero → y ≠ zero → B1 x y = false → x = y := by
  rintro ⟨a, b⟩ ⟨c, d⟩; revert a b c d; unfold B1 zero; decide

section Held
variable {I : Type} (Held : I → M → I → M → Prop)
/-- What it means that a set of ties is held together: each tie names two real meanings, a tie can be read from either end, and any
two held ties are silent to each other. Two ties that meet at one witness compare there only; two ties between the same two
witnesses compare at both. -/
structure Together : Prop where
  real : ∀ i x j y, Held i x j y → x ≠ zero ∧ y ≠ zero ∧ i ≠ j
  symm : ∀ i x j y, Held i x j y → Held j y i x
  meet : ∀ i x j y x' k z, Held i x j y → Held i x' k z → j ≠ k → B1 x x' = false
  both : ∀ i x j y x' y', Held i x j y → Held i x' j y' → B1 x x' = B1 y y'
variable {Held}

/-- **1. A hub has one meaning.** If h is tied to two different witnesses a and b, then every held tie at h uses the same
meaning m. So h has a kept item (step 62), and the facts themselves say which one. Any number of witnesses. -/
theorem hub_uses_one_meaning [DecidableEq I] (T : Together Held) (h a b : I) (m x m' y : M) (ab : a ≠ b)
    (ha : Held h m a x) (hb : Held h m' b y) : ∀ c m'' z, Held h m'' c z → m'' = m := by
  have r1 := (T.real _ _ _ _ ha).1
  have r2 := (T.real _ _ _ _ hb).1
  have e : m = m' := silent_is_same m m' r1 r2 (T.meet h m a x m' b y ha hb ab)
  intro c m'' z hc
  have r3 := (T.real _ _ _ _ hc).1
  by_cases hca : c = a
  · have cb : c ≠ b := by rw [hca]; exact ab
    rw [e]; exact silent_is_same m'' m' r3 r2 (T.meet h m'' c z m' b y hc hb cb)
  · exact silent_is_same m'' m r3 r1 (T.meet h m'' c z m a x hc ha hca)

/-- **2. So does everyone tied to a hub.** With h tied to a and b, every held tie at a uses the same meaning, whoever it goes to.
Hence in any group of three or more joined by ties, each witness uses exactly one meaning. -/
theorem group_of_three_shares_one_meaning [DecidableEq I] (T : Together Held) (h a b : I) (m x m' y : M) (ab : a ≠ b)
    (ha : Held h m a x) (hb : Held h m' b y) : ∀ c x' z, Held a x' c z → x' = x := by
  intro c x' z hc
  have rx := (T.real _ _ _ _ ha).2.1
  have rx' := (T.real _ _ _ _ hc).1
  by_cases hch : c = h
  · subst hch
    have e := hub_uses_one_meaning T c a b m x m' y ab ha hb a z x' (T.symm _ _ _ _ hc)
    have k := T.both a x' c z x m hc (T.symm _ _ _ _ ha)
    rw [e] at k
    have z0 : B1 m m = false := by obtain ⟨p, q⟩ := m; cases p <;> cases q <;> rfl
    rw [z0] at k
    exact silent_is_same x' x rx' rx k
  · exact silent_is_same x' x rx' rx (T.meet a x' c z x h m hc (T.symm _ _ _ _ ha) hch)

/-- **3. Sharing more means sharing with one other only.** If a is tied to h by two different meanings, a has no tie to anyone else. -/
theorem sharing_more_excludes_others [DecidableEq I] (T : Together Held) (a h : I) (x x' m m' : M) (hx : x ≠ x')
    (h1 : Held a x h m) (h2 : Held a x' h m') : ∀ c w z, Held a w c z → c = h := by
  intro c w z hc
  by_cases hch : c = h
  · exact hch
  · have r := (T.real _ _ _ _ hc).1
    have e1 := silent_is_same w x r (T.real _ _ _ _ h1).1 (T.meet a w c z x h m hc h1 hch)
    have e2 := silent_is_same w x' r (T.real _ _ _ _ h2).1 (T.meet a w c z x' h m' hc h2 hch)
    exact absurd (e1.symm.trans e2) hx
end Held

/-! ## 4. Acting together takes three. -/
def some1 (x : M) : Bool := x.1 || x.2
/-- A word about exactly two witnesses never acts: it is readable. So two alone cannot act together. -/
theorem two_cannot_act_together : ∀ x y : M, some1 x = true → some1 y = true → xor (some1 x) (some1 y) = false := by
  rintro ⟨a, b⟩ ⟨c, d⟩; revert a b c d; decide
/-- Add a third witness's meaning, and it acts. With the hub's kept meaning, that is "i times the tie". -/
theorem with_a_third_they_can : ∀ x y z : M, some1 x = true → some1 y = true → some1 z = true →
    xor (xor (some1 x) (some1 y)) (some1 z) = true := by
  rintro ⟨a, b⟩ ⟨c, d⟩ ⟨e, f⟩; revert a b c d e f; decide

/-! ## 5. A couple that holds one fact is a disclosed trace with its reader (step 59). -/
def q3 (x y z : M) : Bool := xor (xor (some1 x) (some1 y)) (some1 z)
def add1 (x y : M) : M := (xor x.1 y.1, xor x.2 y.2)
/-- Witness 1, and witnesses 2 and 3 holding "u with u". Among words silent to that fact, adding the fact never changes whether a
word acts. So the fact can be divided out. -/
theorem fact_can_be_divided_out : ∀ a b c d e f : Bool, xor (B1 (c, d) (true, false)) (B1 (e, f) (true, false)) = false →
    q3 (a, b) (add1 (c, d) (true, false)) (add1 (e, f) (true, false)) = q3 (a, b) (c, d) (e, f) := by decide
/-- The couple's reader W = u at witness 2 acts; its other relation r = "v with v" can be read, and W is other to it; the trace
t = (u+v at witness 1) with r acts, has the comparisons of u+v at witness 1, and is other to W. That is step 59's world. -/
theorem couple_is_a_ledger :
    q3 zero (true, false) zero = true ∧ q3 zero (false, true) (false, true) = false ∧
    xor (B1 (true, false) (false, true)) (B1 zero (false, true)) = true ∧
    q3 (true, true) (false, true) (false, true) = true ∧
    (∀ a b : Bool, xor (xor (B1 (true, true) (a, b)) (B1 (false, true) zero)) (B1 (false, true) zero) = B1 (true, true) (a, b)) ∧
    xor (xor (B1 (true, true) zero) (B1 (false, true) (true, false))) (B1 (false, true) zero) = true := by decide
end Ties
#print axioms Ties.silent_is_same
#print axioms Ties.hub_uses_one_meaning
#print axioms Ties.group_of_three_shares_one_meaning
#print axioms Ties.sharing_more_excludes_others
#print axioms Ties.two_cannot_act_together
#print axioms Ties.with_a_third_they_can
#print axioms Ties.fact_can_be_divided_out
#print axioms Ties.couple_is_a_ledger
